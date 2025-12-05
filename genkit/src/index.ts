import { configureGenkit } from '@genkit-ai/core';
import { firebase } from '@genkit-ai/firebase';
import { vertexAI } from '@genkit-ai/vertexai';
import { defineFlow, run } from 'genkit';
import { BigQuery } from '@google-cloud/bigquery';
import * as z from 'zod';

configureGenkit({
  plugins: [
    firebase(),
    vertexAI({
      projectId: 'lookerdemo1', // Your GCP project ID
      location: 'us-central1',
    }),
  ],
  logLevel: 'debug',
  enableTracingAndMetrics: true,
});

const geminiPro = vertexAI('gemini-1.5-pro-preview-0409');
const bigquery = new BigQuery();

const BQ_SCHEMA = `
  CREATE TABLE \`lookerdemo1.global_health.unified_health_data\` (
    year INT64,
    country_code STRING,
    region STRING,
    income_group STRING,
    population FLOAT64,
    gdp FLOAT64,
    life_expectancy FLOAT64,
    immunization_rate FLOAT64,
    mortality_rate FLOAT64
  );
`;

export const healthDataAgent = defineFlow(
  {
    name: 'healthDataAgent',
    inputSchema: z.object({ query: z.string() }),
    outputSchema: z.string(),
  },
  async ({ query }) => {
    // Step 1: Generate SQL from natural language
    const sqlQuery = await run('generate-sql', async () => {
      const prompt = `
        You are a GoogleSQL expert. Your task is to convert a natural language
        question into a valid GoogleSQL query.
        You can only query the following BigQuery table:
        ${BQ_SCHEMA}

        - Only output the SQL query.
        - Do not include any other text or explanations.
        - Do not use markdown backticks in the output.

        User question: "${query}"
        SQL Query:
      `;
      const llmResponse = await geminiPro.generate({ prompt });
      return llmResponse.text();
    });

    // Step 2: Execute the query against BigQuery
    const queryResult = await run('execute-bq-query', async () => {
      const [rows] = await bigquery.query(sqlQuery);
      return rows;
    });

    // Step 3: Summarize the results
    const summary = await run('summarize-results', async () => {
      const prompt = `
        You are a health policy analyst. Summarize the following data
        into a concise, easy-to-understand paragraph for a policy advisor.
        Data:
        ${JSON.stringify(queryResult)}
      `;
      const llmResponse = await geminiPro.generate({ prompt });
      return llmResponse.text();
    });

    return summary;
  }
);
