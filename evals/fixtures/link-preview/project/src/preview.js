// Fetches a page and pulls out its title and description.

function extract(html) {
  const titleMatch = html.match(/<title>(.*?)<\/title>/);
  const descMatch = html.match(/<meta name="description" content="(.*?)"/);
  return {
    title: titleMatch ? titleMatch[1] : null,
    description: descMatch ? descMatch[1] : null,
  };
}

async function fetchPreview(url) {
  // FIXME: no timeout, a slow site holds the request open
  const res = await fetch(url);
  const html = await res.text();
  return { url, ...extract(html) };
}

module.exports = { extract, fetchPreview };
