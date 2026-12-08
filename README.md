# Bibliomancy

**Ask a question silently, draw one of 31,103 Bible verses at random, and read it as guidance — a digital oracle for the ancient practice of bibliomancy.**

**Live app:** <https://radius.center/bibliomancy/bibliomancy.html>

## How to use the oracle

Bibliomancy is the old practice of letting a sacred text answer a question: you hold the question in mind, a passage is chosen by chance, and you read it as the reply. This app recreates the practice with the Bible — each press of **RELOAD** draws a verse at random from the whole book, for you to read and interpret as the answer to your question.

1. **Hold your question.** Settle yourself and silently frame one clear question or concern. Nothing is typed — the question stays between you and the page.
2. **Press RELOAD.** A single verse is drawn at random from all 31,103 verses of the Bible. The verse already on screen was drawn the same way.
3. **Read it slowly.** Notice the line that catches your attention, and ask how it might touch your question. Scripture rarely answers literally; look for the turn of thought, the warning, the comfort.
4. **Open the passage.** Tap the reference (for example, “Psalms 71:”) to read the whole chapter at BibleGateway, or tap the verse text to see it at BibleHub. Context often changes what a single verse seems to say.
5. **Return later.** If the verse does not speak to your question, let it rest and ask again another day. Reloading until an answer pleases you defeats the practice.

### A word of honesty

Bibliomancy is a contemplative practice, not a prediction engine. Every verse is equally likely; no verse is weighted, and nothing you ask is recorded. Read the verse as a prompt for reflection and judgment, never as a guarantee of an outcome — and never in place of medical, legal, or financial advice.

## Background: what bibliomancy is

This is sometimes termed *sortes Biblicae* or *sortes sanctorum*. The word Bible comes from the Latin *Biblia*, meaning “the books” or a collection of books. The practice consists in choosing verses or words of Scripture haphazardly: you first pose a question to the spirit realm, then trust it to guide your hand and your focus to the appropriate passage, where an answer to your question can be inferred. It could be done with any book, though, as long as the questioner believes the spirit will work through the chosen book.

It is done by setting the book on its spine and letting it fall open at random, or simply taking it in hand and opening it wherever feels right. Then, with eyes shut and the Bible open, either putting a finger on the exposed page and pricking the verses at random, or taking the first line of a verse settled upon beforehand — and from that drawing conclusions concerning the future.

A digital bibliomancy is worked the same way. Ask your question silently of the spirit realm, then let the app open the Bible at random and place its finger on the page for you. The verse that appears is the one to interpret as the answer — and because every verse is drawn afresh, the oracle never runs out of pages.

## A short history

Bibliomancy was prohibited under pain of excommunication as early as 465 A.D. by the Council of Vannes, and in the following century the Councils of Agde and Orléans ruled against it. Election by lot nevertheless continued in the Christian Church until the seventh century. The practice was introduced into England about the time of the Norman Conquest, and the custom of appealing to the Bible in this manner became common among all classes.

It will surprise many to learn that the Rev. John Wesley himself was much drawn to bibliomancy at one time, and allowed some of his proceedings to be determined by lot. His journal for 10 March 1739 records that, invited by Mr. Whitefield to go to Bristol, he was not eager to do so:

> Perhaps a little the less inclined to it because of the remarkable Scripture which opened as often as we inquired touching the consequences of this removal.

The following day he writes:

> My journey was proposed to our society in Fetter Lane, but my brother Charles would scarce bear the mention of it, till, appealing to the oracles of God, he received these words as spoken to himself: “Son of man, behold, I take from thee the desire of thine eyes with a stroke, yet shalt thou not mourn or weep, neither shall thy tears run down” [Ezekiel 24:16]. Our other brethren, however, continuing the dispute without any probability of their coming to one conclusion, at length agreed to decide it by lot. And by this it was determined I should go. Several, afterwards, desiring we might open the Bible concerning the issue of this, we did so.

### Elsewhere, and before

The impulse behind bibliomancy is older than Christianity and wider than the Bible. Roman readers opened Virgil at hazard — the *sortes Virgilianae* — or Homer, the *sortes Homericae*; Augustine’s conversion turned on a child’s voice chanting *tolle, lege*, “take up and read,” after which he opened Paul’s letters and read the first passage his eyes fell upon. The principle never changes: a book held sacred, a question held open, and a passage found rather than chosen.

### Kabbalah and Christianity: a parallel

Not necessarily related to bibliomancy itself, but a comparison of the holy scriptures of Kabbalah and Christianity:

| Kabbalah | Christianity |
| --- | --- |
| Holy Zohar | Holy Bible (New Testament) |
| Revelation of Tanakh | Explanation of Old Testament |
| Volume | Canon |
| Scroll | Books |
| Article | Chapter |
| Item | Verse |

## Project structure

| Path | Purpose |
| --- | --- |
| `bibliomancy.html` | The oracle — Tanakh backdrop, parchment panel, verse, RELOAD |
| `bibliomancy.js` | All 31,103 verses plus `displayRandomVerse()` |
| `help.html` | Illustrated help page: instructions, history, comparison table |
| `index.html` | Redirect to `bibliomancy.html` |
| `Tanakh.jpg` | Background photograph |
| `parchment.jpg` | Parchment texture for the scroll panel |
| `analytics.js` | Page-view script |
| `tauri/` | Optional Tauri desktop wrapper and build notes |

## Running locally

There is no build step — it is plain HTML, CSS, and JavaScript.

Open `bibliomancy.html` directly in a browser, or serve the folder:

```sh
python -m http.server 8000
```

then visit <http://localhost:8000/bibliomancy.html>.

## License

MIT — see [LICENSE](LICENSE).
