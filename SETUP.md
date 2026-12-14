# Setup

Six steps, about fifteen minutes. You need a paid Claude plan (Pro, Max, Team or Enterprise).

## Claude app (claude.ai or Claude Desktop)

### 1. Download the kit

Download [`dist/review-analysis-kit.zip`](dist/review-analysis-kit.zip) from this repo. Keep it zipped.

### 2. Upload it to Claude

Open **Plugins** in the left sidebar, click **Add**, then **Upload plugin**.

![The Add menu with Upload plugin](assets/setup/01-add-menu.png)

Drop in the zip. The preview should say `review-analysis-kit`. Click **Upload**. That one file installs all seven skills.

![Upload a plugin, with the kit selected](assets/setup/02-upload-plugin.png)

### 3. Find Apify

Apify collects the reviews for you: Trustpilot, Google, Amazon, app stores, Reddit. Still in **Plugins**, switch to **Connectors** and search for `Apify`. Pick the one that says **Connector · By Apify**.

![Searching for the Apify connector](assets/setup/03-find-apify.png)

### 4. Connect it

Click **Connect** and sign in, or create a free Apify account on the way.

![The Apify connector, ready to connect](assets/setup/04-connect-apify.png)

On a Team or Enterprise plan, an admin may have to switch Apify on for your organisation first.

No Apify? That's fine. Copy reviews into the chat or upload them as a file, and the skills work on those.

### 5. Connect Google Drive, Sheets and Docs

The results land in your Google Drive: one folder per run, with Google Sheets for the tables and Google Docs for the write-ups, already formatted. Search **Connectors** for `Google` and connect three of them, all **By Google**: **Google Drive**, **Google Sheets** and **Google Docs**. Use the same Google account for all three.

![The three Google connectors](assets/setup/05-find-google.png)

Drive creates the files. Sheets and Docs do the formatting: dark header row, frozen top row, filters, colour rules, real headings. Without Sheets and Docs you still get the files, only plainer. Without Drive, Claude writes markdown files instead and tells you so.

### 6. Start a chat

Open a new chat and tell Claude who you are and who you compete with:

![Starting the research in a new chat](assets/setup/06-start-chat.png)

```
Use research-director. My brand is [your brand]. My competitors are [competitor 1] and [competitor 2]. Start with their reviews.
```

`research-director` runs the other six skills in order and checks each stage before it moves on. It asks a few intake questions first, then works one stage per message. Answer its questions and say "go on" when a stage is done.

## Claude Code

```
/plugin marketplace add zcv11/review-analysis-kit
/plugin install review-analysis-kit@review-analysis-kit
claude mcp add --transport http apify https://mcp.apify.com
```

Restart Claude Code and run `/mcp` to sign in to Apify. For the Google output, connect Google Drive, Sheets and Docs on claude.ai (step 5) and sign in to Claude Code with the same Claude account: claude.ai connectors show up in Claude Code too. Without them the files land in `review-research/{brand}/` as markdown. Then give it the same prompt as step 6. In Claude Code the first three stages run at the same time.

## What you get back

A Google Drive folder per run, `Review Research - {Brand} - {date}`, with Sheets and Docs: the raw reviews, the customer language dictionary, audience segments, the gap between what customers want and what competitors say, a ranked angle bank and a compiled brief. [README.md](README.md#output) lists every file.

Stuck? [HOW-TO.md](HOW-TO.md) has the longer walkthrough and the fixes for common problems.
