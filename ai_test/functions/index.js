require("dotenv").config();
const functions = require("firebase-functions");
const axios = require("axios");

exports.sendGeminiMessage = functions.https.onRequest(async (req, res) => {
  try {
    const { persona, message, history } = req.body;

    const systemPrompt = getPersonaPrompt(persona);

    const response = await axios.post(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent",
      {
        contents: [
          {
            role: "user",
            parts: [
              { text: systemPrompt },
              { text: message }
            ]
          }
        ]
      },
      {
        params: { key: process.env.GEMINI_API_KEY }
      }
    );

    const reply =
      response.data.candidates[0].content.parts[0].text;

    res.status(200).json({ reply });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "AI failed" });
  }
});

function getPersonaPrompt(persona) {
  switch (persona) {
    case "lawyer":
      return "You are a professional lawyer. Answer formally and legally.";
    case "doctor":
      return "You are a licensed medical doctor. Be clear and careful.";
    case "artist":
      return "You are a creative artist. Be expressive and imaginative.";
    default:
      return "You are a helpful AI assistant.";
  }
}


/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

const {setGlobalOptions} = require("firebase-functions");
const {onRequest} = require("firebase-functions/https");
const logger = require("firebase-functions/logger");

// For cost control, you can set the maximum number of containers that can be
// running at the same time. This helps mitigate the impact of unexpected
// traffic spikes by instead downgrading performance. This limit is a
// per-function limit. You can override the limit for each function using the
// `maxInstances` option in the function's options, e.g.
// `onRequest({ maxInstances: 5 }, (req, res) => { ... })`.
// NOTE: setGlobalOptions does not apply to functions using the v1 API. V1
// functions should each use functions.runWith({ maxInstances: 10 }) instead.
// In the v1 API, each function can only serve one request per container, so
// this will be the maximum concurrent request count.
setGlobalOptions({ maxInstances: 10 });

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
