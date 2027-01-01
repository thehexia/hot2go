---
name: finds-none
runs: 3
max_turns: 25
timeout_seconds: 400
allowed_tools: [Read, Glob, Grep]
---
/extract-rules:extract-rules this file is the whole project. I have no repository here, so do not create any files: reply with the whole rules document. The first line of the block is line 1.

`lib/http.js`

```js
import { setTimeout as sleep } from "node:timers/promises";

export async function getJson(url, { attempts = 3, log = console } = {}) {
  for (let attempt = 1; ; attempt++) {
    try {
      const response = await fetch(url, { headers: { accept: "application/json" } });
      if (response.status >= 500) throw new Error(`HTTP ${response.status}`);
      return await response.json();
    } catch (error) {
      if (attempt >= attempts) throw error;
      log.warn(`attempt ${attempt} failed`, error);
      await sleep(2 ** attempt * 100);
    }
  }
}
```
