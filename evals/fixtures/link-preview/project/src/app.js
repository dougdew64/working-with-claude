const express = require("express");
const cache = require("./cache");
const { fetchPreview } = require("./preview");

const app = express();

app.get("/preview", async (req, res) => {
  const url = req.query.url;
  if (!url) {
    return res.status(400).json({ error: "url is required" });
  }

  const cached = cache.get(url);
  if (cached) {
    return res.json(cached);
  }

  try {
    const preview = await fetchPreview(url);
    cache.set(url, preview);
    res.json(preview);
  } catch (err) {
    res.status(502).json({ error: "could not fetch " + url });
  }
});

module.exports = app;
