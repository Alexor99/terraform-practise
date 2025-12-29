const express = require("express");
const app = express();

app.get("/app*", (req, res) => {
  res.send("Hello from Node.js app on ECS dev env!!");
});

app.get("/health*", (req, res) => {

  // Known vars as ARGs from Dockerfile
  const knownVariables = {
    CI_PIPELINE_ID: process.env.CI_PIPELINE_ID || null,
    CI_COMMIT_BRANCH: process.env.CI_COMMIT_BRANCH || null,
    CI_COMMIT_SHORT_SHA: process.env.CI_COMMIT_SHORT_SHA || null,
    ENV_NAME: process.env.ENV_NAME || null
  };

  // Unknown vars, that can be added manually to parameter store
  const ssmVariables = {};
  for (const key in process.env) {
    if (!(key in knownVariables) && key.match(/^(APP_)/)) {
      ssmVariables[key] = process.env[key];
    }
  }

  res.json({
    knownVariables,
    ssmVariables
  });

});

app.listen(process.env.PORT || 80, () => {
  console.log(`App running on port ${process.env.PORT || 80}`);
});