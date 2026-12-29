<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>CupidBoard — The Dating Segment</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin/>
        <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,600;9..144,700&family=Inter:wght@400;500;600;700&family=Space+Mono:wght@400;700&display=swap" rel="stylesheet"/>
        <style>
            :root {
                --ink: #23171d;
                --paper: #fff7f8;
                --card: #fffdfb;
                --soft: #fceef3;
                --rose: #f43f5e;
            }

            body {
                font-family: "Inter", system-ui, -apple-system, sans-serif;
                background-color: var(--paper);
                background-image: radial-gradient(rgba(35, 23, 29, 0.11) 1px, transparent 1px);
                background-size: 20px 20px;
                color: var(--ink);
                overflow-x: hidden;
            }

            .font-serif-zine {
                font-family: "Fraunces", Georgia, serif;
            }

            .font-mono-zine {
                font-family: "Space Mono", ui-monospace, monospace;
            }

            .zine-card {
                background: var(--card);
                border: 2.5px solid var(--ink);
                border-radius: 18px;
                box-shadow: 5px 5px 0 var(--ink);
            }

            .zine-card-soft {
                background: var(--soft);
                border: 2px solid var(--ink);
                border-radius: 14px;
            }

            .zine-btn {
                border: 2px solid var(--ink);
                border-radius: 12px;
                box-shadow: 3px 3px 0 var(--ink);
                transition: transform 0.12s ease, box-shadow 0.12s ease, background-color 0.12s ease;
                cursor: pointer;
            }

            .zine-btn:hover:not(:disabled) {
                transform: translate(-1px, -1px);
                box-shadow: 4px 4px 0 var(--ink);
            }

            .zine-btn:active:not(:disabled) {
                transform: translate(2px, 2px);
                box-shadow: 1px 1px 0 var(--ink);
            }

            .zine-btn:disabled {
                opacity: 0.55;
                cursor: not-allowed;
            }

            .zine-input, .zine-select, .zine-textarea {
                background: #ffffff;
                border: 2px solid var(--ink);
                border-radius: 12px;
                color: var(--ink);
            }

            .zine-input:focus, .zine-select:focus, .zine-textarea:focus {
                outline: 2px solid var(--rose);
                outline-offset: 1px;
            }

            .stamp {
                display: inline-block;
                padding: 0.25rem 0.7rem;
                border: 2.5px solid currentColor;
                border-radius: 10px;
                font-family: "Space Mono", monospace;
                font-weight: 700;
                letter-spacing: 0.08em;
                transform: rotate(-4deg);
            }

            @keyframes floatHeart {
                0% {
                    transform: translateY(24px) scale(0.85) rotate(-6deg);
                    opacity: 0;
                }

                20% {
                    opacity: 0.9;
                }

                80% {
                    opacity: 0.85;
                }

                100% {
                    transform: translateY(-120px) scale(1.15) rotate(10deg);
                    opacity: 0;
                }
            }

            .greeting-float {
                position: absolute;
                pointer-events: none;
                animation: floatHeart var(--dur, 4.2s) ease-in-out infinite;
                animation-delay: var(--delay, 0s);
            }

            @keyframes popInCard {
                0% {
                    opacity: 0;
                    transform: translateY(16px) scale(0.96);
                }

                100% {
                    opacity: 1;
                    transform: translateY(0) scale(1);
                }
            }

            .greeting-card-anim {
                animation: popInCard 0.45s cubic-bezier(0.22, 1, 0.36, 1) both;
            }

            @keyframes matchPop {
                0% {
                    opacity: 0;
                    transform: scale(0.95) translateY(8px);
                }

                65% {
                    transform: scale(1.02) translateY(-2px);
                }

                100% {
                    opacity: 1;
                    transform: scale(1) translateY(0);
                }
            }

            @keyframes matchBurst {
                0% {
                    opacity: 0;
                    transform: translate(0, 0) scale(0.6) rotate(-10deg);
                }

                25% {
                    opacity: 1;
                }

                100% {
                    opacity: 0;
                    transform: translate(var(--tx, 0px), var(--ty, -64px)) scale(1.25) rotate(14deg);
                }
            }

            .match-card-celebrate {
                position: relative;
                overflow: hidden;
                animation: matchPop 0.5s cubic-bezier(0.22, 1, 0.36, 1) both;
                box-shadow: 0 0 0 3px rgba(244, 63, 94, 0.2), 4px 4px 0 var(--ink);
            }

            .match-particle {
                position: absolute;
                pointer-events: none;
                animation: matchBurst var(--dur, 1.35s) ease-out forwards;
                animation-delay: var(--delay, 0s);
            }
        </style>
    </head>
    <body class="min-h-screen flex flex-col">
        <!-- Opening Greeting Overlay -->
        <div id="opening-greeting" class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-[#fff7f8]/95 backdrop-blur-md overflow-hidden transition-opacity duration-300">
            <div id="greeting-effects" aria-hidden="true" class="absolute inset-0 pointer-events-none overflow-hidden"></div>
            <div class="greeting-card-anim relative z-10 zine-card max-w-lg w-full p-6 sm:p-8 text-center space-y-5">
                <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-rose-100 border-2 border-[#23171d] font-mono-zine text-xs font-bold text-rose-700">
                    <span>✨</span>
                    <span>WELCOME TO CUPIDBOARD</span>
                    <span>💘</span>
                </div>
                <div class="space-y-2">
                    <h2 class="font-serif-zine text-3xl sm:text-4xl font-bold leading-tight">
          Find your match.
        </h2>
                    <p class="text-sm sm:text-base text-[#523f49]">
          Drop your card for automatic compatibility matching, pitch on "Would I Date You?", or send a suggestion to the host.
        </p>
                </div>
                <div class="flex flex-col sm:flex-row gap-2.5 justify-center pt-1">
                    <button id="btn-greeting-pool" type="button" class="zine-btn px-5 py-2.5 text-sm font-bold bg-rose-500 text-white">
          💘 Join the Pool
        </button>
                    <button id="btn-greeting-dateyou" type="button" class="zine-btn px-5 py-2.5 text-sm font-bold bg-amber-200 text-[#23171d]">
          💌 Would I Date You?
        </button>
                </div>
                <div class="flex items-center justify-center gap-2">
                    <button id="btn-greeting-audio" type="button" class="zine-btn px-3.5 py-1.5 text-xs font-bold bg-white text-[#23171d]">
          🔊 Sound: On
        </button>
                </div>
                <div class="flex flex-wrap items-center justify-between gap-3 pt-2 border-t-2 border-dashed border-[#23171d]/20 text-xs">
                    <label class="inline-flex items-center gap-2 cursor-pointer font-medium text-[#523f49]">
                        <input id="greeting-skip-checkbox" type="checkbox" class="rounded border-[#23171d]"/>
                        <span>Don't show again on this device</span>
                    </label>
                    <button id="btn-greeting-enter" type="button" class="font-mono-zine font-bold underline text-[#23171d]">
          Skip greeting →
        </button>
                </div>
            </div>
        </div>
        <!-- Top Bar -->
        <header class="sticky top-0 z-30 bg-[#fff7f8]/95 backdrop-blur border-b-2 border-[#23171d]">
            <div class="max-w-6xl mx-auto px-4 py-3 flex flex-wrap items-center justify-between gap-3">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-rose-500 text-white border-2 border-[#23171d] shadow-[3px_3px_0_#23171d] flex items-center justify-center text-xl">
          💘
        </div>
                    <div>
                        <h1 class="font-serif-zine text-xl sm:text-2xl font-bold leading-none">CupidBoard</h1>
                        <p class="font-mono-zine text-[11px] text-[#6c5560]">The Dating Segment • Auto-Match &amp; Host Desk</p>
                    </div>
                </div>
                <nav aria-label="Modes" class="flex items-center gap-1.5 overflow-x-auto max-w-full pb-0.5">
                    <button data-mode="pool" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-rose-500 text-white whitespace-nowrap">
          💘 Join Pool
        </button>
                    <button data-mode="matches" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-[#fffdfb] text-[#23171d] whitespace-nowrap">
          💞 Matches
        </button>
                    <button data-mode="dateyou" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-[#fffdfb] text-[#23171d] whitespace-nowrap">
          💌 Would I Date You?
        </button>
                    <button data-mode="suggestions" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-[#fffdfb] text-[#23171d] whitespace-nowrap">
          💡 Suggestions
        </button>
                    <button data-mode="support" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-[#fffdfb] text-[#23171d] whitespace-nowrap">
          ☕ Support
        </button>
                    <button data-mode="host" class="mode-tab zine-btn px-3 py-2 text-xs sm:text-sm font-bold bg-[#23171d] text-white whitespace-nowrap">
          🔒 Host Tab
        </button>
                </nav>
            </div>
        </header>
        <!-- Main Content -->
        <main class="max-w-6xl w-full mx-auto px-4 py-6 sm:py-8 space-y-6 flex-1">
            <!-- TAB 1: JOIN POOL & AUTOMATIC MATCH -->
            <section id="view-pool" class="mode-view space-y-8">
                <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                    <form id="profile-form" class="lg:col-span-5 zine-card p-5 sm:p-6 space-y-4">
                        <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                            <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Form #01 • Auto-Match</span>
                            <h2 class="font-serif-zine text-2xl font-bold">Drop Your Card</h2>
                        </div>
                        <div>
                            <details id="avatar-collapse" class="zine-card-soft p-3">
                                <summary class="flex items-center justify-between gap-2 cursor-pointer list-none select-none">
                                    <span class="text-xs font-bold uppercase">Sticker Avatar</span>
                                    <span class="inline-flex items-center gap-1.5 font-mono-zine text-xs font-bold px-2.5 py-0.5 rounded-full bg-white border border-[#23171d]">
                                        <span id="avatar-selected-preview">🧸</span>
                                        <span class="text-[10px] text-[#6c5560]">Pick</span>
                                    </span>
                                </summary>
                                <div id="avatar-picker" class="flex flex-wrap gap-2 mt-3 pt-2.5 border-t border-dashed border-[#23171d]/20"></div>
                            </details>
                            <input type="hidden" name="avatar" value="🧸"/>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Display Name / @ *</label>
                                <input type="text" name="handle" required placeholder="@handle or name" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Vibe</label>
                                <select name="vibe" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="Soft Cottagecore">🌿 Soft Cottagecore</option>
                                    <option value="Chaotic Femme">✨ Chaotic Femme</option>
                                    <option value="Golden Retriever">🐶 Golden Retriever</option>
                                    <option value="Indie Bookworm">📚 Indie Bookworm</option>
                                    <option value="Night Owl DJ">🎧 Night Owl DJ</option>
                                </select>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Pool / Orientation *</label>
                                <select id="orientation-select" name="orientation" required class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="WLW">WLW (Women loving women)</option>
                                    <option value="MLM">MLM (Men loving men)</option>
                                    <option value="Open to all">Open to all / Queers</option>
                                    <option value="Other">Other:</option>
                                </select>
                                <input id="orientation-other" type="text" name="orientationOther" placeholder="Type orientation or preference..." class="zine-input w-full px-3 py-2 text-sm mt-2 hidden"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Age Bracket of Choice *</label>
                                <select id="bracket-select" name="ageBracket" required class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="18–23">18–23</option>
                                    <option value="24–30">24–30</option>
                                    <option value="31+">31+</option>
                                    <option value="Any">Any</option>
                                    <option value="Other">Other:</option>
                                </select>
                                <input id="bracket-other" type="text" name="ageBracketOther" placeholder="Type age bracket..." class="zine-input w-full px-3 py-2 text-sm mt-2 hidden"/>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">What’s ur twt @ *</label>
                                <input type="text" name="twt" required placeholder="@twthandle" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Age *</label>
                                <input type="number" name="age" required min="18" max="120" placeholder="21" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Whats ur insta @</label>
                                <input type="text" name="insta" placeholder="@ig_handle" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Job Status</label>
                                <select name="workStatus" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="Working">Working</option>
                                    <option value="Student">Student</option>
                                    <option value="Freelance">Freelance</option>
                                    <option value="Between jobs">Between jobs</option>
                                </select>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Job / Industry</label>
                                <input type="text" name="jobTitle" placeholder="Nurse, Designer..." class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">City / Area</label>
                                <input type="text" name="location" placeholder="Manila, QC..." class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Type</label>
                                <select id="type-select" name="type" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="femmes">femmes</option>
                                    <option value="mascs">mascs</option>
                                    <option value="butches">butches</option>
                                    <option value="stems">stems</option>
                                    <option value="all of the above">all of the above</option>
                                    <option value="Other">Other:</option>
                                </select>
                                <input id="type-other" type="text" name="typeOther" placeholder="Type other..." class="zine-input w-full px-3 py-2 text-sm mt-2 hidden"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Love Language</label>
                                <select id="love-select" name="loveLanguage" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="quality time">quality time</option>
                                    <option value="gift giving">gift giving</option>
                                    <option value="physical touch">physical touch</option>
                                    <option value="words of affirmation">words of affirmation</option>
                                    <option value="Other">Other:</option>
                                </select>
                                <input id="love-other" type="text" name="loveLanguageOther" placeholder="Type other..." class="zine-input w-full px-3 py-2 text-sm mt-2 hidden"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">LDR?</label>
                                <select id="ldr-select" name="ldr" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="yay">yay</option>
                                    <option value="nay">nay</option>
                                    <option value="depends how far away">depends</option>
                                    <option value="Other">Other:</option>
                                </select>
                                <input id="ldr-other" type="text" name="ldrOther" placeholder="Type other..." class="zine-input w-full px-3 py-2 text-sm mt-2 hidden"/>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Describe Yourself</label>
                                <textarea name="selfDesc" rows="2" placeholder="Looks + vibe..." class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Describe Your Type</label>
                                <textarea name="typeDesc" rows="2" placeholder="What draws you in..." class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Your Red Flags</label>
                                <input type="text" name="redFlags" placeholder="Be honest..." class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Red Flags to Avoid</label>
                                <input type="text" name="avoidRedFlags" placeholder="Dealbreakers..." class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Hobbies</label>
                                <input type="text" name="hobbies" placeholder="Baking, thrifting..." class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Who do you stan?</label>
                                <input type="text" name="stans" placeholder="Artists, bands" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Fav movies / shows?</label>
                                <input type="text" name="favMedia" placeholder="Comfort watches" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                        </div>
                        <div>
                            <label class="block text-xs font-bold uppercase mb-1">Ideal First Date</label>
                            <input type="text" name="idealDate" placeholder="Matcha & thrift walk" class="zine-input w-full px-3 py-2 text-sm"/>
                        </div>
                        <div>
                            <label class="block text-xs font-bold uppercase mb-1">Short Bio / Green Flags</label>
                            <textarea name="bio" rows="2" placeholder="What are you looking for?" class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                        </div>
                        <div>
                            <label class="block text-xs font-bold uppercase mb-1">Final things to share? (match info)</label>
                            <textarea name="finalNotes" rows="2" placeholder="Anything else Cupid should know..." class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                        </div>
                        <div class="zine-card-soft p-3 space-y-1" role="note" aria-label="Data privacy notice">
                            <div class="text-xs font-bold uppercase">🛡️ Data Privacy Notice</div>
                            <p class="text-xs text-[#523f49]">By submitting, you consent to CupidBoard collecting and using the information in this form for matchmaking and moderation, in accordance with the Data Privacy Act of 2012 (RA 10173). Your full submission is visible to the host only and is not displayed on public profile cards. Your social handles are kept out of public host information.</p>
                        </div>
                        <button type="submit" class="zine-btn w-full py-2.5 text-sm font-bold bg-rose-500 text-white">
            💘 Submit &amp; Auto-Match
          </button>
                    </form>
                    <div class="lg:col-span-7 space-y-6">
                        <div class="zine-card p-5 sm:p-6 space-y-5">
                            <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Instant Compatibility</span>
                                <h2 class="font-serif-zine text-2xl font-bold">Your Automatic Match</h2>
                            </div>
                            <div id="auto-match-card" class="zine-card-soft p-5 sm:p-6 space-y-3 min-h-[200px] flex flex-col justify-center">
                                <div class="font-mono-zine text-xs uppercase text-rose-600 font-bold">Waiting for entries</div>
                                <h3 class="font-serif-zine text-2xl font-bold">No match yet</h3>
                                <p class="text-sm text-[#523f49]">
                Matches appear once at least 2 entries are in the pool and a candidate clears the 75% compatibility threshold.
              </p>
                            </div>
                            <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                                <button id="btn-find-match" type="button" class="zine-btn px-4 py-2 text-xs font-bold bg-amber-200 text-[#23171d]">
                🔎 Find Best Match from Pool
              </button>
                                <span id="pool-count-hint" class="font-mono-zine text-xs text-[#6c5560]">0 entries in pool</span>
                            </div>
                            <div class="zine-card-soft p-4 space-y-2 border-dashed">
                                <div class="flex flex-wrap items-center justify-between gap-2">
                                    <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Sample Match Preview</span>
                                    <span class="font-mono-zine text-[10px] px-2 py-0.5 rounded-full bg-white border border-[#23171d]">Public View</span>
                                </div>
                                <div class="flex flex-wrap items-center gap-2 text-lg font-serif-zine font-bold">
                                    <span>📚 @user1</span>
                                    <span class="text-rose-500">×</span>
                                    <span>🍓 @user2</span>
                                </div>
                                <p class="text-xs text-[#523f49]">
                Same Indie Bookworm energy • 🗓️ Ideal first date: Matcha date
              </p>
                                <p class="text-[11px] text-[#6c5560]">
                Say hi, share a favorite book or café spot, and keep it light. Scores and progress bars stay hidden on public cards.
              </p>
                            </div>
                        </div>
                        <div class="zine-card p-5 sm:p-6 space-y-3">
                            <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Transparency</span>
                            <h3 class="font-serif-zine text-xl font-bold">How Automatic Matching Works</h3>
                            <ul class="text-xs sm:text-sm text-[#523f49] space-y-1.5 list-disc pl-5">
                                <li>
                                    Requires at least <strong>2 entries</strong> in the pool before declaring a match.
                                </li>
                                <li>
                                    Mutual <strong>Pool / Orientation</strong> and <strong>Age Bracket of Choice</strong> are checked first.
                                </li>
                                <li>
                                    Every eligible pair is scored out of <strong>100 points</strong>: Type (15), Vibe (15), Hobbies (15), Love Language (10), Ideal Dates (10), Relationship Preferences (15), Location (5), Lifestyle / Career (5), and Age Preferences (10).
                                </li>
                                <li>
                                    If no pair clears the <strong>75% threshold</strong>, Cupid shows <strong>No match yet</strong> instead of forcing a mismatch.
                                </li>
                                <li>Progress bars and numeric scores stay hidden from the public match card.</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </section>
            <!-- TAB: ALL & RECENT MATCHES -->
            <section id="view-matches" class="mode-view hidden space-y-6">
                <div class="zine-card p-5 sm:p-6 space-y-3">
                    <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Cupid's Match Archive</span>
                    <h2 class="font-serif-zine text-2xl sm:text-3xl font-bold">All the connections 💞</h2>
                    <p class="text-sm text-[#523f49]">Browse every successful match saved on this device, or catch up on the newest connections.</p>
                    <div class="grid grid-cols-2 gap-3 pt-2">
                        <div class="zine-card-soft p-3">
                            <div class="font-mono-zine text-[10px] uppercase">Total matches</div>
                            <div id="matches-total-count" class="font-serif-zine text-3xl font-bold">0</div>
                        </div>
                        <div class="zine-card-soft p-3">
                            <div class="font-mono-zine text-[10px] uppercase">Recent matches</div>
                            <div id="matches-recent-count" class="font-serif-zine text-3xl font-bold">0</div>
                        </div>
                    </div>
                </div>
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 items-start">
                    <div class="zine-card p-5 space-y-4">
                        <div class="flex items-center justify-between gap-2">
                            <h3 class="font-serif-zine text-xl font-bold">💘 All matched</h3>
                            <span class="font-mono-zine text-xs">FULL ARCHIVE</span>
                        </div>
                        <div id="all-matches-list" class="space-y-3"></div>
                    </div>
                    <div class="zine-card p-5 space-y-4">
                        <div class="flex items-center justify-between gap-2">
                            <h3 class="font-serif-zine text-xl font-bold">✨ Recently matched</h3>
                            <span class="font-mono-zine text-xs">LATEST 10</span>
                        </div>
                        <div id="recent-matches-list" class="space-y-3"></div>
                    </div>
                </div>
                <p class="text-[11px] text-[#6c5560] text-center">Match history is stored in this browser on this device. It is not shared across different devices.</p>
            </section>
            <!-- TAB 3: WOULD I DATE YOU? -->
            <section id="view-dateyou" class="mode-view hidden space-y-6">
                <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                    <div class="lg:col-span-12 space-y-6">
                        <div class="zine-card p-5 sm:p-6 space-y-4">
                            <div class="flex flex-wrap items-center justify-between gap-2 border-b-2 border-dashed border-[#23171d]/25 pb-3">
                                <div>
                                    <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Live Preview</span>
                                    <h3 id="host-preview-handle" class="font-serif-zine text-2xl font-bold">@lsyxdtny</h3>
                                </div>
                                <span id="host-preview-prompt-badge" class="font-mono-zine text-xs px-3 py-1 rounded-full bg-pink-200 border border-[#23171d]">
                What's your pitch?
              </span>
                            </div>
                            <p id="host-preview-bio" class="text-sm text-[#523f49]">Save your host card to customize this form.</p>
                            <div id="host-public-profile" class="zine-card-soft p-3 grid grid-cols-1 sm:grid-cols-2 gap-2 text-xs text-[#523f49]"></div>
                            <p class="text-xs font-mono-zine text-[#6c5560]">
                                Dealbreakers: <span id="host-preview-dealbreakers">None set</span>
                            </p>
                            <form id="pitch-form" class="space-y-3 pt-2">
                                <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                    <input type="text" name="applicant" required placeholder="Your @handle or name" class="zine-input px-3 py-2 text-sm"/>
                                    <select name="verdict" class="zine-select px-3 py-2 text-sm">
                                        <option value="APPROVED">✅ APPROVED</option>
                                        <option value="CHAOTIC YES">🔥 CHAOTIC YES</option>
                                        <option value="FRIENDS ONLY">☕ FRIENDS ONLY</option>
                                        <option value="NICE TRY">🧊 NICE TRY</option>
                                    </select>
                                </div>
                                <textarea name="pitch" rows="2" required placeholder="Write your best 2-sentence pitch..." class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                                <button type="submit" class="zine-btn px-4 py-2.5 text-sm font-bold bg-[#23171d] text-white">
                🎟️ Stamp Verdict
              </button>
                            </form>
                            <div id="verdict-result" class="hidden zine-card-soft p-4 space-y-2">
                                <div class="flex items-center justify-between gap-2">
                                    <span id="verdict-stamp" class="stamp text-sm text-rose-600">APPROVED</span>
                                    <button id="btn-copy-verdict" type="button" class="zine-btn px-3 py-1 text-xs font-bold bg-white">
                  📋 Copy Verdict
                </button>
                                </div>
                                <p id="verdict-reason" class="text-sm font-medium"></p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!-- TAB 4: SUGGESTIONS -->
            <section id="view-suggestions" class="mode-view hidden space-y-6">
                <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                    <form id="suggestion-form" class="lg:col-span-5 zine-card p-5 sm:p-6 space-y-4">
                        <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                            <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Community Ideas</span>
                            <h2 class="font-serif-zine text-2xl font-bold">Send a Suggestion</h2>
                        </div>
                        <div id="suggestion-presets" class="flex flex-wrap gap-1.5">
                            <button type="button" data-preset="Extra Form Details|Add love-language prompts|Include a quick prompt for late-night voice notes vs coffee dates." class="preset-btn zine-btn px-2.5 py-1 text-[11px] font-bold bg-amber-100">
              + Prompt Idea
            </button>
                            <button type="button" data-preset="Match Rules|City-first pairing|Prioritize same-city matches before LDR." class="preset-btn zine-btn px-2.5 py-1 text-[11px] font-bold bg-rose-100">
              + Match Rule
            </button>
                            <button type="button" data-preset="Segment Format|Speed round polls|Add a 1-question poll on the board." class="preset-btn zine-btn px-2.5 py-1 text-[11px] font-bold bg-sky-100">
              + Segment Idea
            </button>
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Your Handle</label>
                                <input type="text" name="author" placeholder="@handle or anon" class="zine-input w-full px-3 py-2 text-sm"/>
                            </div>
                            <div>
                                <label class="block text-xs font-bold uppercase mb-1">Category</label>
                                <select name="category" class="zine-select w-full px-3 py-2 text-sm">
                                    <option value="Extra Form Details">Extra Form Details</option>
                                    <option value="Match Rules">Match Rules</option>
                                    <option value="Segment Format">Segment Format</option>
                                    <option value="UI &amp; Vibes">UI &amp; Vibes</option>
                                </select>
                            </div>
                        </div>
                        <div>
                            <label class="block text-xs font-bold uppercase mb-1">Title *</label>
                            <input type="text" name="title" required placeholder="Short idea headline" class="zine-input w-full px-3 py-2 text-sm"/>
                        </div>
                        <div>
                            <label class="block text-xs font-bold uppercase mb-1">Details *</label>
                            <textarea name="details" rows="3" required placeholder="How should CupidBoard handle this?" class="zine-textarea w-full px-3 py-2 text-sm"></textarea>
                        </div>
                        <button type="submit" class="zine-btn w-full py-2.5 text-sm font-bold bg-rose-500 text-white">
            💡 Submit Suggestion
          </button>
                    </form>
                    <div class="lg:col-span-7 zine-card p-5 sm:p-6 space-y-4">
                        <div class="flex flex-wrap items-center justify-between gap-2 border-b-2 border-dashed border-[#23171d]/25 pb-3">
                            <div>
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Board Feed</span>
                                <h2 class="font-serif-zine text-2xl font-bold">Community Suggestions</h2>
                            </div>
                            <select id="suggestion-filter" class="zine-select px-3 py-1.5 text-xs font-bold">
                                <option value="All">All Categories</option>
                                <option value="Extra Form Details">Extra Form Details</option>
                                <option value="Match Rules">Match Rules</option>
                                <option value="Segment Format">Segment Format</option>
                                <option value="UI &amp; Vibes">UI &amp; Vibes</option>
                            </select>
                        </div>
                        <div id="suggestions-list" class="space-y-3"></div>
                    </div>
                </div>
            </section>
            <!-- TAB 5: SUPPORT -->
            <section id="view-support" class="mode-view hidden space-y-6">
                <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                    <div class="lg:col-span-5 zine-card p-5 sm:p-6 space-y-4">
                        <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                            <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">InstaPay QR</span>
                            <h2 class="font-serif-zine text-2xl font-bold">Scan to Support</h2>
                        </div>
                        <div class="zine-card-soft p-4 flex flex-col items-center space-y-3">
                            <img id="support-qr-img" src="data:image/png;base64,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" alt="InstaPay QR code for Donations" class="w-56 h-56 object-contain rounded-xl bg-white border-2 border-[#23171d] p-2 cursor-pointer"/>
                            <button id="btn-open-qr-modal" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-white">🔍 Fullscreen QR</button>
                            <p class="text-[11px] text-[#6c5560] text-center">Please verify the recipient name in your banking app before confirming your transfer.</p>
                        </div>
                    </div>
                    <div class="lg:col-span-7 space-y-6">
                        <div class="zine-card p-5 sm:p-6 space-y-4">
                            <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Tip Jar</span>
                                <h3 class="font-serif-zine text-2xl font-bold">Buy Cupid a Treat</h3>
                                <p class="text-sm text-[#523f49]">Optional support helps keep CupidBoard online and fund future improvements. Joining and matching remain free.</p>
                            </div>
                            <div class="flex flex-wrap gap-2">
                                <button type="button" data-tier="🍵 Iced Matcha" data-amount="50" class="tip-tier-btn zine-btn px-3.5 py-2 text-xs font-bold bg-amber-100">🍵 Iced Matcha · ₱50</button>
                                <button type="button" data-tier="🥐 Pastry + Latte" data-amount="150" class="tip-tier-btn zine-btn px-3.5 py-2 text-xs font-bold bg-rose-100">🥐 Pastry + Latte · ₱150</button>
                                <button type="button" data-tier="💌 VIP Matchmaker" data-amount="300" class="tip-tier-btn zine-btn px-3.5 py-2 text-xs font-bold bg-pink-200">💌 VIP Matchmaker · ₱300</button>
                            </div>
                            <div class="flex flex-wrap items-center gap-2 pt-1">
                                <button id="btn-toggle-bank-details" type="button" aria-expanded="false" aria-controls="bank-details-panel" class="zine-btn px-4 py-2 text-xs font-bold bg-white text-[#23171d]">🏦 View Bank Details</button>
                                <span class="text-[11px] font-mono-zine text-[#6c5560]">Tap to reveal BPI transfer information</span>
                            </div>
                            <div id="bank-details-panel" class="hidden zine-card-soft p-4 space-y-3 border-2 border-[#23171d]">
                                <div class="flex items-center justify-between gap-2 border-b border-dashed border-[#23171d]/25 pb-2">
                                    <span class="font-mono-zine text-[11px] font-bold uppercase text-rose-600">Direct Bank Transfer</span>
                                    <span class="font-mono-zine text-[10px] px-2 py-0.5 rounded-full bg-white border border-[#23171d]">BPI / InstaPay</span>
                                </div>
                                <div class="grid grid-cols-1 sm:grid-cols-2 gap-2.5 text-xs">
                                    <div class="bg-white border border-[#23171d] rounded-xl p-3">
                                        <div class="font-mono-zine text-[10px] uppercase text-[#6c5560]">Account Name</div>
                                        <div id="support-account-name" class="font-bold text-sm">Donations</div>
                                        <button id="btn-copy-support-name" type="button" class="zine-btn mt-2 px-2 py-1 text-[10px] bg-amber-100">Copy</button>
                                    </div>
                                    <div class="bg-white border border-[#23171d] rounded-xl p-3">
                                        <div class="font-mono-zine text-[10px] uppercase text-[#6c5560]">Account Number</div>
                                        <div id="support-account-number" class="font-mono-zine font-bold text-sm">0809400235</div>
                                        <button id="btn-copy-support-number" type="button" class="zine-btn mt-2 px-2 py-1 text-[10px] bg-rose-100">Copy</button>
                                    </div>
                                </div>
                            </div>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                <div>
                                    <label class="block text-xs font-bold uppercase mb-1" for="support-custom-amount">Custom Amount (₱)</label>
                                    <input id="support-custom-amount" type="number" min="1" placeholder="e.g., 100" class="zine-input w-full px-3 py-2 text-sm"/>
                                </div>
                                <div>
                                    <label class="block text-xs font-bold uppercase mb-1" for="support-ref-tag">Reference / Note Tag</label>
                                    <input id="support-ref-tag" type="text" placeholder="CUPID-MATCH" class="zine-input w-full px-3 py-2 text-sm"/>
                                </div>
                            </div>
                            <div id="tip-note-box" class="zine-card-soft p-3.5 text-xs font-mono-zine text-[#23171d]">Selected: 🥐 Pastry + Latte • Ref: CUPID-MATCH</div>
                            <button id="btn-copy-tip-note" type="button" class="zine-btn px-3.5 py-2 text-xs font-bold bg-white">📋 Copy Reference Note</button>
                        </div>
                        <div class="zine-card p-5 sm:p-6 space-y-4">
                            <h3 class="font-serif-zine text-xl font-bold">Supporter Shoutouts</h3>
                            <p class="text-xs text-[#523f49]">After transferring, you may submit a shoutout for host verification. Your transfer reference and receipt are kept private from the public.</p>
                            <form id="support-shoutout-form" class="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                                <input name="name" required placeholder="Your @handle or name *" class="zine-input px-3 py-2 text-sm"/>
                                <input name="tierLabel" placeholder="Support tier (optional)" class="zine-input px-3 py-2 text-sm"/>
                                <input name="refCode" required minlength="4" placeholder="Transfer ref / last 4 digits *" class="zine-input px-3 py-2 text-sm sm:col-span-2"/>
                                <textarea name="message" rows="2" placeholder="Optional sweet note..." class="zine-input px-3 py-2 text-sm sm:col-span-2"></textarea>
                                <div class="sm:col-span-2">
                                    <label class="block text-xs font-bold mb-1" for="support-receipt">Receipt screenshot (optional)</label>
                                    <input id="support-receipt" type="file" accept="image/*" class="zine-input w-full px-3 py-2 text-xs"/>
                                </div>
                                <div class="sm:col-span-2">
                                    <button id="btn-toggle-supporter-code" type="button" class="font-mono-zine text-xs font-bold underline text-rose-700">🎟️ Have a one-time supporter code?</button>
                                    <input id="supporter-code-input" name="supporterCode" type="text" placeholder="Optional code, e.g. CUPID-AB12" class="zine-input hidden mt-2 w-full px-3 py-2 text-sm font-mono-zine uppercase"/>
                                </div>
                                <label class="sm:col-span-2 flex items-start gap-2 text-xs text-[#523f49]">
                                    <input name="confirm" type="checkbox" required class="mt-0.5"/>
                                    <span>
                                        I confirm that I completed a BPI/InstaPay transfer to <strong>Donations (0809400235)</strong>.
                                    </span>
                                </label>
                                <button type="submit" class="zine-btn px-3 py-2.5 text-xs font-bold bg-rose-500 text-white sm:col-span-2">💖 Submit Shoutout for Review</button>
                            </form>
                            <div id="public-supporter-shoutouts" class="space-y-2 border-t-2 border-dashed border-[#23171d]/20 pt-3">
                                <p class="text-xs text-[#6c5560]">Approved supporter shoutouts will appear here.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!-- TAB 6: HOST TAB -->
            <section id="view-host" class="mode-view hidden space-y-6">
                <div id="host-tab-gate" class="zine-card max-w-md mx-auto p-6 space-y-4">
                    <div class="space-y-1">
                        <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Restricted</span>
                        <h2 class="font-serif-zine text-2xl font-bold">Unlock Host Tab</h2>
                        <p class="text-xs text-[#523f49]">Enter the host passcode to access your pointing engine, pool filters, and moderation tools.</p>
                    </div>
                    <form id="host-tab-unlock-form" class="space-y-3">
                        <input id="host-tab-pass-input" type="password" required placeholder="Enter host passcode" class="zine-input w-full px-3 py-2 text-sm"/>
                        <p id="host-lockout-status" class="hidden text-xs font-bold text-rose-700"></p>
                        <button type="submit" class="zine-btn w-full py-2.5 text-sm font-bold bg-[#23171d] text-white">
            🔓 Unlock Host Tab
          </button>
                    </form>
                </div>
                <div id="host-tab-workspace" class="hidden space-y-6">
                    <div class="zine-card p-5 flex flex-wrap items-center justify-between gap-3">
                        <div class="flex flex-wrap items-center gap-4 text-xs font-mono-zine">
                            <span>
                                Profiles: <strong id="host-tab-count-profiles">0</strong>
                            </span>
                            <span>
                                Pitches: <strong id="host-tab-count-verdicts">0</strong>
                            </span>
                            <span>
                                Suggestions: <strong id="host-tab-count-suggestions">0</strong>
                            </span>
                        </div>
                        <div class="flex flex-wrap gap-2">
                            <button id="btn-host-all-lanes" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-amber-100">
              Show All Entries
            </button>
                            <button id="btn-host-restore-author" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-white">
              📚 Restore @lsyxdtny
            </button>
                            <button id="btn-host-match-all" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-rose-100 text-rose-700">
              💘 Match @lsyxdtny
            </button>
                            <button id="btn-host-clear-verdicts" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-white">
              🧹 Clear Pitches
            </button>
                            <button id="btn-host-lock-tab" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-[#23171d] text-white">
              🔒 Lock
            </button>
                        </div>
                    </div>
                    <div class="zine-card p-5 space-y-3">
                        <div class="flex flex-wrap items-center justify-between gap-2">
                            <div>
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Designated Pointing System</span>
                                <h3 class="font-serif-zine text-xl font-bold">Find My Match (@lsyxdtny)</h3>
                            </div>
                            <button id="btn-host-find-my-match" type="button" class="zine-btn px-3.5 py-2 text-xs font-bold bg-rose-500 text-white">
              💘 Find My Best Match
            </button>
                        </div>
                        <p class="text-xs text-[#523f49]">
            Uses the same 100-point compatibility model as automatic matching: Type (15), Vibe (15), Hobbies (15), Love Language (10), Ideal Dates (10), Relationship Preferences (15), Location (5), Lifestyle / Career (5), and Age Preferences (10). Orientation and age eligibility are checked before scoring.
          </p>
                        <div id="host-my-match-results" class="grid grid-cols-1 md:grid-cols-2 gap-3"></div>
                    </div>
                    <div class="zine-card p-5 space-y-3">
                        <h3 class="font-serif-zine text-xl font-bold">Quick Match Candidates</h3>
                        <div id="host-match-suggestions" class="grid grid-cols-1 md:grid-cols-2 gap-3"></div>
                    </div>
                    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                        <div class="zine-card p-5 space-y-3">
                            <div class="flex flex-wrap items-center justify-between gap-2">
                                <h3 class="font-serif-zine text-xl font-bold">Pool Entries</h3>
                                <select id="host-pool-filter" class="zine-select px-2.5 py-1.5 text-xs font-bold">
                                    <option value="all">All entries</option>
                                    <option value="working_24_30">Ages 24–30 &amp; Working</option>
                                    <option value="age_24_30">Ages 24–30 only</option>
                                    <option value="working_only">Working only</option>
                                </select>
                            </div>
                            <input id="host-profile-search" type="search" placeholder="Search all users and profile answers..." class="zine-input w-full px-3 py-2 text-sm"/>
                            <div class="text-[11px] text-[#6c5560]">Search handles, age, city, orientation, career, hobbies, preferences, and submitted answers.</div>
                            <div id="host-tab-profiles-list" class="space-y-2"></div>
                        </div>
                        <div class="zine-card p-5 space-y-3">
                            <h3 class="font-serif-zine text-xl font-bold">Stamped Pitches</h3>
                            <div id="host-tab-verdicts-list" class="space-y-2"></div>
                        </div>
                        <div class="zine-card p-5 space-y-3">
                            <h3 class="font-serif-zine text-xl font-bold">Community Suggestions</h3>
                            <div id="host-tab-suggestions-list" class="space-y-2"></div>
                        </div>
                    </div>
                    <!-- Restored original Host Tab dashboard -->
                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
                        <section class="zine-card p-5 space-y-3">
                            <h3 class="font-serif-zine text-xl font-bold">Host Card ("Would I Date You?")</h3>
                            <form id="host-admin-card-form" class="space-y-3">
                                <input id="host-admin-handle" name="handle" class="zine-input w-full px-3 py-2 text-sm" placeholder="Lowkey Host"/>
                                <input id="host-admin-prompt" name="prompt" class="zine-input w-full px-3 py-2 text-sm" placeholder="What's your pitch?"/>
                                <textarea id="host-admin-bio" name="bio" rows="2" class="zine-input w-full px-3 py-2 text-sm" placeholder="Anonymous pitch desk — drop your best 2-sentence pitch for the host."></textarea>
                                <input id="host-admin-privacy" name="privacy" class="zine-input w-full px-3 py-2 text-sm" placeholder="Private"/>
                                <button type="submit" class="zine-btn px-4 py-2 text-sm font-bold bg-rose-500 text-white">💾 Save Host Card</button>
                            </form>
                        </section>
                        <section class="zine-card p-5 space-y-3">
                            <h3 class="font-serif-zine text-xl font-bold">Change Host Passcode</h3>
                            <form id="host-change-passcode-form" class="space-y-3">
                                <input id="host-current-passcode" type="password" autocomplete="current-password" required class="zine-input w-full px-3 py-2 text-sm" placeholder="Current passcode"/>
                                <input id="host-new-passcode" type="password" autocomplete="new-password" minlength="4" required class="zine-input w-full px-3 py-2 text-sm" placeholder="New passcode (min 4 chars)"/>
                                <button type="submit" class="zine-btn px-4 py-2 text-sm font-bold bg-[#23171d] text-white">🔑 Update Passcode</button>
                            </form>
                        </section>
                    </div>
                    <section class="zine-card p-5 space-y-3">
                        <div class="flex flex-wrap items-center justify-between gap-3">
                            <div>
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Pool roster</span>
                                <h3 class="font-serif-zine text-xl font-bold">Manage Pool Profiles</h3>
                            </div>
                            <input id="host-roster-search" type="search" class="zine-input px-3 py-2 text-sm" placeholder="Filter by @handle, city, or vibe..."/>
                        </div>
                        <div id="host-roster-list" class="space-y-2"></div>
                    </section>
                    <section class="zine-card p-5 space-y-3">
                        <div class="flex flex-wrap items-center justify-between gap-3">
                            <div>
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Match archive</span>
                                <h3 class="font-serif-zine text-xl font-bold">Manage Matches</h3>
                            </div>
                            <div class="flex items-center gap-2">
                                <input id="host-match-search" type="search" class="zine-input px-3 py-2 text-sm" placeholder="Filter matches by @handle or vibe..."/>
                                <span id="host-match-count" class="rounded-full border border-[#23171d] bg-rose-100 px-3 py-1 text-xs font-mono-zine">0 matches</span>
                            </div>
                        </div>
                        <div id="host-match-archive" class="space-y-2"></div>
                    </section>
                    <section class="zine-card p-5 space-y-3">
                        <h3 class="font-serif-zine text-xl font-bold">Moderate Suggestions</h3>
                        <div id="host-moderate-suggestions" class="space-y-2"></div>
                    </section>
                    <div class="grid grid-cols-1 lg:grid-cols-5 gap-6">
                        <section class="zine-card p-5 space-y-3 lg:col-span-3">
                            <div class="flex flex-wrap items-center justify-between gap-2">
                                <h3 class="font-serif-zine text-xl font-bold">Moderate Supporter Shoutouts</h3>
                                <span id="host-shoutout-count" class="rounded-full border border-[#23171d] bg-rose-100 px-3 py-1 text-xs font-mono-zine">0 total · 0 pending</span>
                            </div>
                            <div id="host-supporter-shoutouts" class="text-sm text-[#6c5560]">No supporter shoutouts submitted yet.</div>
                        </section>
                        <section class="zine-card p-5 space-y-3 lg:col-span-2">
                            <div class="flex items-center justify-between gap-2">
                                <h3 class="font-serif-zine text-xl font-bold">One-Time Supporter Codes</h3>
                                <button id="btn-host-generate-supporter-code" type="button" class="zine-btn px-3 py-2 text-xs font-bold bg-amber-200">🎟️ Generate Code</button>
                            </div>
                            <p class="text-xs text-[#523f49]">
                                Issue short codes like <strong class="font-mono-zine">CUPID-XXXX</strong> so verified supporters can auto-approve their shoutout once.
                            </p>
                            <div id="host-supporter-codes" class="text-sm text-[#6c5560]">No supporter codes generated yet.</div>
                        </section>
                    </div>
                    <section id="view-board" class="zine-card p-4 sm:p-5 space-y-4 border-4 border-dashed border-rose-300">
                        <div class="border-b-2 border-dashed border-[#23171d]/25 pb-3">
                            <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">Host-only tools</span>
                            <h3 class="font-serif-zine text-xl font-bold">🗂️ Pool &amp; Share</h3>
                            <p class="text-xs text-[#523f49]">Private profile cards and sharing controls. This section is available only inside the unlocked Host Tab.</p>
                        </div>
                        <div id="board-tab-gate" class="zine-card max-w-md mx-auto p-6 space-y-4">
                            <div class="space-y-1">
                                <span class="font-mono-zine text-[11px] uppercase font-bold text-rose-600">🔒 Restricted</span>
                                <h2 class="font-serif-zine text-2xl font-bold">Unlock Pool &amp; Share</h2>
                                <p class="text-xs text-[#523f49]">This section is private. Enter the host passcode to view pool profiles and share cards.</p>
                            </div>
                            <form id="board-tab-unlock-form" class="space-y-3">
                                <input id="board-tab-pass-input" type="password" required placeholder="Enter host passcode" class="zine-input w-full px-3 py-2 text-sm"/>
                                <p id="board-lockout-status" class="hidden text-xs font-bold text-rose-700"></p>
                                <button type="submit" class="zine-btn w-full py-2.5 text-sm font-bold bg-[#23171d] text-white">🔓 Unlock Pool &amp; Share</button>
                            </form>
                        </div>
                        <div id="board-tab-workspace" class="hidden space-y-6">
                            <div class="flex justify-end">
                                <button id="btn-board-lock-tab" type="button" class="zine-btn px-3 py-1.5 text-xs font-bold bg-[#23171d] text-white">🔒 Lock Pool &amp; Share</button>
                            </div>
                            <div class="zine-card p-5 sm:p-6 space-y-4">
                                <div class="flex flex-wrap items-center justify-between gap-3">
                                    <div class="flex flex-wrap gap-2">
                                        <input id="board-search" type="search" placeholder="Search handle or bio..." class="zine-input px-3 py-2 text-sm"/>
                                        <select id="board-vibe-filter" class="zine-select px-3 py-2 text-sm">
                                            <option value="All">All Vibes</option>
                                            <option value="Soft Cottagecore">Soft Cottagecore</option>
                                            <option value="Chaotic Femme">Chaotic Femme</option>
                                            <option value="Golden Retriever">Golden Retriever</option>
                                            <option value="Indie Bookworm">Indie Bookworm</option>
                                            <option value="Night Owl DJ">Night Owl DJ</option>
                                        </select>
                                    </div>
                                </div>
                                <div id="board-grid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4"></div>
                            </div>
                        </div>
                    </section>
                </div>
            </section>
        </main>
        <!-- Toast -->
        <div id="toast" class="fixed bottom-5 right-5 z-50 hidden zine-card px-4 py-2.5 text-sm font-bold bg-[#23171d] text-white">
            <span id="toast-icon">💘</span>
            <span id="toast-text" class="ml-1.5"></span>
        </div>
        <script>
            ( () => {
                // Storage keys and constants
                const STORAGE_KEY = "cupidboard_preview_v1";
                // Supabase project connection (publishable/anon key; safe for browser use with RLS).
                const SUPABASE_URL = "https://vrrubvmaduzapxkiihoh.supabase.co";
                const SUPABASE_ANON_KEY = "sb_publishable_VrTb8O3eRIFn9WT4PBcWGQ_CYNt7PtI";
                const SUPABASE_PROFILES_TABLE = "cupidboard_profiles";

                async function supabaseRequest(path, options={}) {
                    const response = await fetch(`${SUPABASE_URL}/rest/v1/${path}`, {
                        ...options,
                        headers: {
                            apikey: SUPABASE_ANON_KEY,
                            Authorization: `Bearer ${SUPABASE_ANON_KEY}`,
                            "Content-Type": "application/json",
                            ...(options.headers || {}),
                        },
                    });
                    const bodyText = await response.text();
                    let body = null;
                    try {
                        body = bodyText ? JSON.parse(bodyText) : null;
                    } catch {
                        body = bodyText;
                    }
                    if (!response.ok) {
                        const message = body && (body.message || body.error_description || body.hint) || `Supabase request failed (${response.status})`;
                        throw new Error(message);
                    }
                    return body;
                }

                async function saveProfileToSupabase(profile) {
                    // Guest users may INSERT only; RLS prevents reading other participants' private answers.
                    await supabaseRequest(SUPABASE_PROFILES_TABLE, {
                        method: "POST",
                        headers: {
                            Prefer: "return=minimal"
                        },
                        body: JSON.stringify({
                            id: profile.id,
                            profile,
                            created_at: profile.submittedAt || new Date().toISOString()
                        }),
                    });
                }

                async function loadProfilesFromSupabase(passcode) {
                    const result = await supabaseRequest("rpc/cupidboard_host_list_profiles", {
                        method: "POST",
                        body: JSON.stringify({
                            p_passcode: passcode
                        }),
                    });
                    if (!Array.isArray(result))
                        throw new Error("Host profile sync returned an unexpected response.");
                    const remote = result.filter( (p) => p && !isHostAuthorProfile(p));
                    const byId = new Map(remote.map( (p) => [p.id, p]));
                    // Migrate profiles saved on this host's browser into the shared table once.
                    for (const localProfile of getPublicProfiles()) {
                        if (!byId.has(localProfile.id)) {
                            try {
                                await saveProfileToSupabase(localProfile);
                            } catch (error) {
                                // A duplicate can occur if another device submitted the same profile ID; keep remote data authoritative.
                                if (!/duplicate|unique/i.test(error.message || ""))
                                    throw error;
                            }
                            byId.set(localProfile.id, localProfile);
                        }
                    }
                    state.profiles = ensureHostAuthorProfile([...byId.values()]);
                    saveState();
                    renderAll();
                    return remote.length;
                }

                async function updateSupabaseHostPasscode(currentPasscode, newPasscode) {
                    await supabaseRequest("rpc/cupidboard_host_change_passcode", {
                        method: "POST",
                        body: JSON.stringify({
                            p_current_passcode: currentPasscode,
                            p_new_passcode: newPasscode
                        }),
                    });
                }
                const DEFAULT_DONATION_QR = "image_386cbc.png";
                const HOST_PASS_SALT = "cupidboard_host_k_salt_v1";
                const HOST_PASS_KEY_CODES = [75, 48, 52, 48, 52, 50, 48, 48, 49];
                const MAX_HOST_ATTEMPTS = 5;
                const LOCKOUT_MS = 60000;
                const MIN_POOL_FOR_MATCH = 2;
                const MIN_MATCH_SCORE = 75;
                const SAMPLE_PROFILE_IDS = new Set(["sample_mika_reads", "sample_claire_bakes"]);
                const AVATARS = ["🧸", "🍒", "🎀", "🦋", "🍓", "🌙", "🪩", "🌷", "⚡", "🌸", "🐈‍⬛", "🐶", "💌", "🥂", "🌻", "🪐", "🕶️", "🎮", "🏀", "🎸"];

                const HOST_AUTHOR_PROFILE = {
                    id: "host_lsyxdtny",
                    isHostAuthor: true,
                    avatar: "📚",
                    handle: "@lsyxdtny",
                    vibe: "Indie Bookworm",
                    orientation: "WLW",
                    ageBracket: "24–30",
                    twt: "@lsyxdtny",
                    age: "25",
                    insta: "lesyeuxdetiny",
                    workStatus: "Working",
                    jobTitle: "Engineer / Project Coordinator",
                    location: "Bataan & Manila, Philippines",
                    type: "femmes",
                    loveLanguage: "quality time",
                    ldr: "yay",
                    selfDesc: "Cool, friendly, and wise. Easy to talk to, hard to rattle, and big on loyalty.",
                    typeDesc: "Good at her job—especially engineers or nurses. I value someone with a stable career, financial independence, and real pride in what they do.",
                    redFlags: "I'm picky",
                    avoidRedFlags: "No future plans, no income, and no accountability. Ambition doesn't have to be loud, just real.",
                    hobbies: "Watching movies and reading",
                    stans: "Jennie, Blackpink, Lena and Miu, also Ling & Orm",
                    favMedia: "Friends and Gossip Girl",
                    celebCrushes: "Jennie Kim and Miu Natsha",
                    resembles: "Jennie",
                    idealDate: "Matcha Date, Shopping Date",
                    bio: "I like girls and their pretty gummy smiles—the kind that light up a whole room. Big fan of good laughs, late-night talks, and effortless chemistry.",
                    finalNotes: "I'm the author of this website and I want to find my match too hahaha",
                };

                const EMPTY_STATE = {
                    profiles: [{
                        ...HOST_AUTHOR_PROFILE
                    }],
                    matches: [],
                    hostCard: {
                        handle: "@lsyxdtny",
                        bio: "I like girls and their pretty gummy smiles—the kind that light up a whole room. Big fan of good laughs, late-night talks, and effortless chemistry.",
                        dealbreakers: "No future plans, no income, and no accountability. Ambition doesn't have to be loud, just real.",
                        prompt: "What's your pitch?",
                        privacy: "Private",
                    },
                    verdicts: [],
                    suggestions: [],
                    latestAutoMatch: null,
                };

                // Application state
                let state = loadState();
                let activeMode = "pool";
                let hostTabUnlocked = false;
                let boardTabUnlocked = false;
                let hostAuthRecord = null;
                let hostFailedAttempts = 0;
                let hostLockoutUntil = 0;
                let showAllHostCandidates = false;
                let lastVerdictText = "";
                let toastTimer = null;

                function cloneEmpty() {
                    return JSON.parse(JSON.stringify(EMPTY_STATE));
                }

                function isHostAuthorProfile(p) {
                    return Boolean(p && (p.id === HOST_AUTHOR_PROFILE.id || p.isHostAuthor));
                }

                function getPublicProfiles() {
                    return state.profiles.filter( (p) => !isHostAuthorProfile(p));
                }

                function ensureHostAuthorProfile(profiles) {
                    const list = Array.isArray(profiles) ? profiles.filter( (p) => p && !SAMPLE_PROFILE_IDS.has(p.id)) : [];
                    const existingIdx = list.findIndex( (p) => isHostAuthorProfile(p));
                    if (existingIdx >= 0) {
                        list[existingIdx] = {
                            ...HOST_AUTHOR_PROFILE,
                            ...list[existingIdx],
                            id: HOST_AUTHOR_PROFILE.id,
                            isHostAuthor: true
                        };
                        return list;
                    }
                    return [{
                        ...HOST_AUTHOR_PROFILE
                    }, ...list];
                }

                // Load persisted application state from localStorage
                function loadState() {
                    try {
                        const raw = localStorage.getItem(STORAGE_KEY);
                        if (!raw)
                            return cloneEmpty();
                        const parsed = JSON.parse(raw);
                        const base = cloneEmpty();
                        const profiles = ensureHostAuthorProfile(parsed.profiles);
                        const latestAutoMatch = parsed.latestAutoMatch && (SAMPLE_PROFILE_IDS.has(parsed.latestAutoMatch.userId) || SAMPLE_PROFILE_IDS.has(parsed.latestAutoMatch.partnerId)) ? null : parsed.latestAutoMatch || null;
                        return {
                            profiles,
                            matches: Array.isArray(parsed.matches) ? parsed.matches : [],
                            hostCard: {
                                ...base.hostCard,
                                ...(parsed.hostCard || {})
                            },
                            verdicts: Array.isArray(parsed.verdicts) ? parsed.verdicts : [],
                            suggestions: Array.isArray(parsed.suggestions) ? parsed.suggestions : [],
                            supporterShoutouts: Array.isArray(parsed.supporterShoutouts) ? parsed.supporterShoutouts : [],
                            supporterCodes: Array.isArray(parsed.supporterCodes) ? parsed.supporterCodes : [],
                            latestAutoMatch,
                        };
                    } catch {
                        return cloneEmpty();
                    }
                }

                function saveState() {
                    try {
                        localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
                        return true;
                    } catch (error) {
                        toast("Could not save: browser storage is full or unavailable. Your form was not cleared.", "⚠️");
                        return false;
                    }
                }

                // Preserve every named field exactly as submitted, including blank optional
                // answers and future form fields, so questions cannot silently be omitted.
                function captureAllFormAnswers(formData) {
                    const answers = {};
                    for (const [name,rawValue] of formData.entries()) {
                        let value = rawValue;
                        if (typeof File !== "undefined" && value instanceof File) {
                            value = value.name ? {
                                fileName: value.name,
                                fileType: value.type || "",
                                fileSize: value.size
                            } : "";
                        } else {
                            value = String(value);
                        }
                        if (Object.prototype.hasOwnProperty.call(answers, name)) {
                            if (!Array.isArray(answers[name]))
                                answers[name] = [answers[name]];
                            answers[name].push(value);
                        } else {
                            answers[name] = value;
                        }
                    }
                    return answers;
                }

                function displayAnswerValue(value) {
                    if (Array.isArray(value))
                        return value.map(displayAnswerValue).join(", ");
                    if (value && typeof value === "object") {
                        if (value.fileName)
                            return `File: ${value.fileName} (${value.fileType || "unknown type"}, ${value.fileSize || 0} bytes)`;
                        return JSON.stringify(value);
                    }
                    return String(value ?? "").trim() || "(blank / not provided)";
                }

                function profileSearchText(profile) {
                    const basic = Object.entries(profile || {}).filter( ([key]) => key !== "id").map( ([,value]) => {
                        if (value && typeof value === "object")
                            return JSON.stringify(value);
                        return String(value ?? "");
                    }
                    ).join(" ");
                    return basic.toLowerCase();
                }

                function escapeHtml(str) {
                    return String(str || "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
                }

                function toast(msg, icon="💘") {
                    const el = document.getElementById("toast");
                    const iconEl = document.getElementById("toast-icon");
                    const textEl = document.getElementById("toast-text");
                    if (!el || !textEl)
                        return;
                    if (iconEl)
                        iconEl.textContent = icon;
                    textEl.textContent = msg;
                    el.classList.remove("hidden");
                    clearTimeout(toastTimer);
                    toastTimer = setTimeout( () => el.classList.add("hidden"), 2400);
                }

                // Clipboard helper compatible with restricted/iframe contexts
                function copyText(text, label="Copied!") {
                    const ta = document.createElement("textarea");
                    ta.value = text;
                    ta.style.position = "fixed";
                    ta.style.opacity = "0";
                    document.body.appendChild(ta);
                    ta.select();
                    try {
                        document.execCommand("copy");
                        toast(label, "📋");
                    } catch {
                        toast("Copy failed", "⚠️");
                    }
                    document.body.removeChild(ta);
                }

                function generateRandomPasscode(length=22) {
                    const alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#$%^&*_-+=";
                    const bytes = new Uint8Array(length);
                    if (window.crypto && typeof window.crypto.getRandomValues === "function") {
                        window.crypto.getRandomValues(bytes);
                    } else {
                        for (let i = 0; i < length; i++)
                            bytes[i] = Math.floor(Math.random() * 256);
                    }
                    let out = "";
                    for (let i = 0; i < length; i++)
                        out += alphabet[bytes[i] % alphabet.length];
                    return out;
                }

                function generateSaltHex(byteLen=16) {
                    const bytes = new Uint8Array(byteLen);
                    if (window.crypto && typeof window.crypto.getRandomValues === "function") {
                        window.crypto.getRandomValues(bytes);
                    } else {
                        for (let i = 0; i < byteLen; i++)
                            bytes[i] = Math.floor(Math.random() * 256);
                    }
                    return Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("");
                }

                // Salted SHA-256 hash with fallback for non-secure contexts
                async function hashPasscodeWithSalt(passcode, salt) {
                    const payload = `${salt}:${passcode}`;
                    if (window.crypto && window.crypto.subtle && typeof TextEncoder !== "undefined") {
                        const enc = new TextEncoder().encode(payload);
                        const digest = await window.crypto.subtle.digest("SHA-256", enc);
                        return Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, "0")).join("");
                    }
                    let h1 = 0x811c9dc5;
                    let h2 = 0x01000193;
                    for (let i = 0; i < payload.length; i++) {
                        const c = payload.charCodeAt(i);
                        h1 ^= c;
                        h1 = Math.imul(h1, 0x01000193);
                        h2 = (h2 + Math.imul(c ^ i, 2654435761)) >>> 0;
                    }
                    return `${(h1 >>> 0).toString(16).padStart(8, "0")}${(h2 >>> 0).toString(16).padStart(8, "0")}`;
                }

                function constantTimeEqual(a, b) {
                    if (typeof a !== "string" || typeof b !== "string" || a.length !== b.length)
                        return false;
                    let diff = 0;
                    for (let i = 0; i < a.length; i++)
                        diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
                    return diff === 0;
                }

                async function ensureHostAuthRecord() {
                    if (hostAuthRecord)
                        return hostAuthRecord;
                    try {
                        const saved = JSON.parse(localStorage.getItem("cupidboard_host_pass_v1") || "null");
                        if (saved && typeof saved.salt === "string" && typeof saved.hash === "string") {
                            hostAuthRecord = saved;
                            return hostAuthRecord;
                        }
                    } catch {}
                    const defaultPasscode = String.fromCharCode(...HOST_PASS_KEY_CODES);
                    const defaultHash = await hashPasscodeWithSalt(defaultPasscode, HOST_PASS_SALT);
                    hostAuthRecord = {
                        salt: HOST_PASS_SALT,
                        hash: defaultHash,
                        iterations: 1
                    };
                    localStorage.setItem("cupidboard_host_pass_v1", JSON.stringify(hostAuthRecord));
                    return hostAuthRecord;
                }

                function updateHostLockoutUi() {
                    const statusEl = document.getElementById("host-lockout-status");
                    const submitBtn = document.querySelector("#host-tab-unlock-form button[type='submit']");
                    const inputEl = document.getElementById("host-tab-pass-input");
                    if (!statusEl || !submitBtn || !inputEl)
                        return;

                    const now = Date.now();
                    if (hostLockoutUntil > now) {
                        const secs = Math.ceil((hostLockoutUntil - now) / 1000);
                        statusEl.textContent = `Too many failed attempts. Try again in ${secs}s.`;
                        statusEl.classList.remove("hidden");
                        submitBtn.disabled = true;
                        inputEl.disabled = true;
                    } else {
                        statusEl.classList.add("hidden");
                        submitBtn.disabled = false;
                        inputEl.disabled = false;
                    }
                }

                // Compatibility engine helpers
                function orientationMatches(a, b) {
                    const oa = (a.orientation || "").toLowerCase().trim();
                    const ob = (b.orientation || "").toLowerCase().trim();
                    if (!oa || !ob)
                        return true;
                    if (oa.includes("open") || ob.includes("open"))
                        return true;
                    return oa === ob;
                }

                function ageInBracket(age, bracket) {
                    if (!bracket || bracket === "Any" || bracket === "Other")
                        return true;
                    const n = Number(age);
                    if (!Number.isFinite(n))
                        return true;
                    if (bracket === "18–23")
                        return n >= 18 && n <= 23;
                    if (bracket === "24–30")
                        return n >= 24 && n <= 30;
                    if (bracket === "31+")
                        return n >= 31;
                    return true;
                }

                function normalizedText(value) {
                    return String(value || "").toLowerCase().trim();
                }

                function keywordSet(profile, fields) {
                    const text = fields.map( (field) => profile[field] || "").join(" ");
                    return new Set(text.toLowerCase().match(/[a-z0-9]{3,}/g) || []);
                }

                function keywordSimilarity(a, b, fieldsA, fieldsB=fieldsA) {
                    const wordsA = keywordSet(a, fieldsA);
                    const wordsB = keywordSet(b, fieldsB);
                    if (!wordsA.size || !wordsB.size)
                        return 0;
                    let overlap = 0;
                    wordsA.forEach( (word) => {
                        if (wordsB.has(word))
                            overlap += 1;
                    }
                    );
                    return overlap / Math.max(1, Math.min(wordsA.size, wordsB.size));
                }

                // One shared scoring engine powers both automatic matches and the Host tab.
                // Eligibility (orientation + both users' age preferences) is a gate, not bonus points.
                function scoreCompatibility(a, b) {
                    const breakdown = [];
                    if (!orientationMatches(a, b) || !orientationMatches(b, a)) {
                        return {
                            points: 0,
                            maxPoints: 100,
                            pct: 0,
                            eligible: false,
                            breakdown: ["Orientation mismatch"]
                        };
                    }
                    if (!ageInBracket(b.age, a.ageBracket) || !ageInBracket(a.age, b.ageBracket)) {
                        return {
                            points: 0,
                            maxPoints: 100,
                            pct: 0,
                            eligible: false,
                            breakdown: ["Outside age preference"]
                        };
                    }

                    let points = 0;
                    const add = (label, value) => {
                        points += value;
                        if (value > 0)
                            breakdown.push(`+${value} ${label}`);
                    }
                    ;
                    const same = (x, y) => !!normalizedText(x) && normalizedText(x) === normalizedText(y);

                    add("Type", same(a.type, b.type) ? 15 : Math.round(15 * keywordSimilarity(a, b, ["typeDesc"], ["typeDesc"])));
                    add("Vibe", same(a.vibe, b.vibe) ? 15 : 0);
                    add("Hobbies", Math.round(15 * keywordSimilarity(a, b, ["hobbies", "stans", "favMedia", "celebCrushes"])));
                    add("Love Language", same(a.loveLanguage, b.loveLanguage) ? 10 : 0);
                    add("Ideal Dates", Math.round(10 * keywordSimilarity(a, b, ["idealDate"])));
                    add("Relationship", same(a.ldr, b.ldr) ? 15 : 0);
                    add("Location", same(a.location, b.location) ? 5 : Math.round(5 * keywordSimilarity(a, b, ["location"])));
                    add("Lifestyle / Career", Math.round(5 * keywordSimilarity(a, b, ["workStatus", "jobTitle"])));
                    // Both profiles have already passed the mutual age-preference gate.
                    add("Age Preferences", 10);

                    const pct = Math.max(0, Math.min(100, Math.round(points)));
                    return {
                        points: pct,
                        maxPoints: 100,
                        pct,
                        eligible: true,
                        breakdown
                    };
                }

                function computeCompatibility(a, b) {
                    return scoreCompatibility(a, b).pct;
                }

                // Host ranking deliberately calls the exact same engine as automatic matching.
                function scoreHostMatch(candidate, host=HOST_AUTHOR_PROFILE) {
                    return scoreCompatibility(host, candidate);
                }

                function getRankedHostMatches() {
                    const hostProfile = state.profiles.find( (p) => isHostAuthorProfile(p)) || HOST_AUTHOR_PROFILE;
                    return getPublicProfiles().map( (p) => ({
                        profile: p,
                        scoring: scoreHostMatch(p, hostProfile)
                    })).filter( (entry) => entry.scoring.eligible).sort( (a, b) => b.scoring.points - a.scoring.points);
                }

                function renderHostMyMatchSection() {
                    const box = document.getElementById("host-my-match-results");
                    if (!box)
                        return;
                    const ranked = getRankedHostMatches();
                    if (!ranked.length) {
                        box.innerHTML = `<p class="text-xs text-[#6c5560] col-span-full">No public pool entries yet. Once people submit cards, they will be ranked here using your pointing system.</p>`;
                        return;
                    }
                    box.innerHTML = ranked.slice(0, 4).map( ({profile: p, scoring}, idx) => `
          <div class="zine-card-soft p-3.5 space-y-2 ${idx === 0 ? "border-rose-500" : ""}">
            <div class="flex items-center justify-between gap-2">
              <div>
                <div class="text-sm font-bold">${idx === 0 ? "👑 " : ""}${escapeHtml(p.avatar)} ${escapeHtml(p.handle)} (${escapeHtml(p.age || "?")})</div>
                <div class="text-xs text-[#523f49]">${escapeHtml(p.vibe || "")} • ${escapeHtml(p.jobTitle || p.workStatus || "")}</div>
              </div>
              <span class="font-mono-zine text-xs font-bold px-2.5 py-1 rounded bg-white border border-[#23171d] text-rose-700">
                ${scoring.points}/${scoring.maxPoints} pts
              </span>
            </div>
            <div class="w-full h-2.5 rounded-full bg-white border border-[#23171d] overflow-hidden">
              <div class="h-full bg-rose-500 transition-all duration-300" style="width: ${scoring.pct}%;"></div>
            </div>
            <div class="text-[11px] font-mono-zine text-[#523f49]">${escapeHtml(scoring.breakdown.join(" • ") || "Base pool entry")}</div>
          </div>
        `).join("");
                }

                function recordSuccessfulMatch(match) {
                    if (!match || match.status !== "matched")
                        return;
                    if (!Array.isArray(state.matches))
                        state.matches = [];
                    const entry = {
                        id: `${match.userId || match.userHandle || "user"}-${match.partnerId || match.partnerHandle || "match"}-${Date.now()}`,
                        userId: match.userId || "",
                        userHandle: match.userHandle || "You",
                        userAvatar: match.userAvatar || "💘",
                        partnerId: match.partnerId || "",
                        partnerHandle: match.partnerHandle || "Match",
                        partnerAvatar: match.partnerAvatar || "💘",
                        reason: match.reason || "High compatibility",
                        partnerDate: match.partnerDate || "",
                        score: Number(match.score) || 0,
                        matchedAt: new Date().toISOString()
                    };
                    state.matches.unshift(entry);
                }

                function renderMatches() {
                    const matches = Array.isArray(state.matches) ? state.matches : [];
                    const recent = matches.slice(0, 10);
                    const totalEl = document.getElementById("matches-total-count");
                    const recentEl = document.getElementById("matches-recent-count");
                    if (totalEl)
                        totalEl.textContent = matches.length;
                    if (recentEl)
                        recentEl.textContent = recent.length;
                    const card = (m) => {
                        const date = m.matchedAt ? new Date(m.matchedAt) : null;
                        const dateLabel = date && !Number.isNaN(date.getTime()) ? date.toLocaleString([], {
                            dateStyle: "medium",
                            timeStyle: "short"
                        }) : "Date unavailable";
                        return `<article class="zine-card-soft p-3 space-y-2">
            <div class="flex flex-wrap items-center gap-2 font-serif-zine text-lg font-bold"><span>${escapeHtml(m.userAvatar || "💘")} ${escapeHtml(m.userHandle || "You")}</span><span class="text-rose-500">×</span><span>${escapeHtml(m.partnerAvatar || "💘")} ${escapeHtml(m.partnerHandle || "Match")}</span></div>
            <p class="text-xs text-[#523f49]">${escapeHtml(m.reason || "High compatibility")}</p>
            ${m.partnerDate ? `<p class="text-xs">🗓️ ${escapeHtml(m.partnerDate)}</p>` : ""}
            <div class="font-mono-zine text-[10px] text-[#6c5560]">${escapeHtml(dateLabel)}</div>
          </article>`;
                    }
                    ;
                    const empty = `<p class="text-sm text-[#6c5560]">No matches saved yet. Successful matches will appear here automatically. 💗</p>`;
                    const allEl = document.getElementById("all-matches-list");
                    const recentListEl = document.getElementById("recent-matches-list");
                    if (allEl)
                        allEl.innerHTML = matches.length ? matches.map(card).join("") : empty;
                    if (recentListEl)
                        recentListEl.innerHTML = recent.length ? recent.map(card).join("") : empty;
                }

                function runAutomaticMatch(profile, {includeHostAuthor=false}={}) {
                    // Join Pool matching always uses public members only; the host is excluded from the pool.
                    // The explicit host-only button may compare the host against public members, never vice versa.
                    const pool = isHostAuthorProfile(profile) ? getPublicProfiles() : getPublicProfiles();
                    const candidates = pool.filter( (p) => p.id !== profile.id);
                    if ((!isHostAuthorProfile(profile) && pool.length < MIN_POOL_FOR_MATCH) || candidates.length === 0) {
                        state.latestAutoMatch = {
                            status: "no_match",
                            userHandle: profile.handle,
                            userAvatar: profile.avatar,
                            reason: "Matches appear once at least 2 entries are in the pool and clear the 75% threshold.",
                        };
                        return;
                    }

                    let best = candidates[0];
                    let bestScore = computeCompatibility(profile, best);
                    for (let i = 1; i < candidates.length; i++) {
                        const s = computeCompatibility(profile, candidates[i]);
                        if (s > bestScore) {
                            bestScore = s;
                            best = candidates[i];
                        }
                    }

                    if (bestScore < MIN_MATCH_SCORE) {
                        state.latestAutoMatch = {
                            status: "no_match",
                            userHandle: profile.handle,
                            userAvatar: profile.avatar,
                            reason: "No strong compatibility match yet with the current pool.",
                        };
                        return;
                    }

                    state.latestAutoMatch = {
                        status: "matched",
                        userId: profile.id,
                        userHandle: profile.handle,
                        userAvatar: profile.avatar,
                        partnerId: best.id,
                        partnerHandle: best.handle,
                        partnerAvatar: best.avatar,
                        partnerVibe: best.vibe,
                        partnerDate: best.idealDate,
                        score: bestScore,
                        reason: profile.vibe === best.vibe ? `Same ${profile.vibe} energy` : `${profile.vibe} + ${best.vibe} balance`,
                    };
                    recordSuccessfulMatch(state.latestAutoMatch);
                }

                function renderAutoMatchCard() {
                    const card = document.getElementById("auto-match-card");
                    const countHint = document.getElementById("pool-count-hint");
                    const publicProfiles = getPublicProfiles();
                    if (countHint) {
                        countHint.textContent = `${publicProfiles.length} ${publicProfiles.length === 1 ? "entry" : "entries"} in pool`;
                    }
                    if (!card)
                        return;
                    const m = state.latestAutoMatch;
                    if (!m || m.status === "no_match") {
                        card.innerHTML = `
            <div class="font-mono-zine text-xs uppercase text-rose-600 font-bold">Waiting for entries</div>
            <h3 class="font-serif-zine text-2xl font-bold">${m ? `${escapeHtml(m.userAvatar || "💘")} ${escapeHtml(m.userHandle || "You")} — no match yet` : "No match yet"}</h3>
            <p class="text-sm text-[#523f49]">${escapeHtml(m?.reason || "Matches appear once at least 2 entries are in the pool and clear the 75% threshold.")}</p>
          `;
                        return;
                    }
                    // Public match card intentionally omits numeric scores and progress bars.
                    card.classList.add("match-card-celebrate");
                    card.innerHTML = `
          <div class="match-fx-layer absolute inset-0 pointer-events-none overflow-hidden" aria-hidden="true"></div>
          <div class="relative z-10 font-mono-zine text-xs uppercase text-rose-600 font-bold">Match Found ✨</div>
          <div class="relative z-10 flex flex-wrap items-center gap-2 text-2xl font-serif-zine font-bold">
            <span>${escapeHtml(m.userAvatar || "💘")} ${escapeHtml(m.userHandle || "You")}</span>
            <span class="text-rose-500">×</span>
            <span>${escapeHtml(m.partnerAvatar || "💘")} ${escapeHtml(m.partnerHandle || "Match")}</span>
          </div>
          <p class="relative z-10 text-sm font-medium text-[#23171d]">${escapeHtml(m.reason || "High compatibility")}</p>
          ${m.partnerDate ? `<p class="relative z-10 text-xs text-[#523f49]">🗓️ First date idea: ${escapeHtml(m.partnerDate)}</p>` : ""}
        `;
                    triggerMatchEffect(card);
                }

                // Play a gentle Web Audio API chime and burst floating hearts inside the match card
                function playMatchChime() {
                    try {
                        const AudioCtx = window.AudioContext || window.webkitAudioContext;
                        if (!AudioCtx)
                            return;
                        const ctx = new AudioCtx();
                        if (ctx.state === "suspended")
                            ctx.resume().catch( () => {}
                            );
                        const notes = [523.25, 659.25, 783.99, 1046.5];
                        const now = ctx.currentTime;
                        notes.forEach( (freq, idx) => {
                            const osc = ctx.createOscillator();
                            const gain = ctx.createGain();
                            osc.type = "triangle";
                            const start = now + idx * 0.08;
                            gain.gain.setValueAtTime(0.0001, start);
                            gain.gain.exponentialRampToValueAtTime(0.07, start + 0.02);
                            gain.gain.exponentialRampToValueAtTime(0.0001, start + 0.45);
                            osc.connect(gain);
                            gain.connect(ctx.destination);
                            osc.start(start);
                            osc.stop(start + 0.48);
                        }
                        );
                        setTimeout( () => ctx.close().catch( () => {}
                        ), 900);
                    } catch {}
                }

                function triggerMatchEffect(card) {
                    const layer = card?.querySelector(".match-fx-layer");
                    if (!layer)
                        return;
                    const glyphs = ["💘", "💖", "✨", "🌸", "🎀"];
                    layer.innerHTML = Array.from({
                        length: 12
                    }, (_, i) => {
                        const left = 12 + ((i * 19) % 76);
                        const top = 55 + ((i * 13) % 32);
                        const tx = ((i % 2 === 0 ? 1 : -1) * (16 + (i % 4) * 14)) + "px";
                        const ty = (-42 - (i % 4) * 18) + "px";
                        const dur = (1.1 + (i % 3) * 0.25).toFixed(2) + "s";
                        const delay = ((i % 4) * 0.08).toFixed(2) + "s";
                        const size = 15 + (i % 3) * 5;
                        return `<span class="match-particle" style="left:${left}%;top:${top}%;font-size:${size}px;--tx:${tx};--ty:${ty};--dur:${dur};--delay:${delay};">${glyphs[i % glyphs.length]}</span>`;
                    }
                    ).join("");
                    playMatchChime();
                }

                function findBestPairInPool() {
                    const publicProfiles = getPublicProfiles();
                    if (publicProfiles.length < MIN_POOL_FOR_MATCH) {
                        state.latestAutoMatch = {
                            status: "no_match",
                            userHandle: publicProfiles[0]?.handle || "You",
                            userAvatar: publicProfiles[0]?.avatar || "💘",
                            reason: "Need at least 2 public entries in the pool to compute a match.",
                        };
                        saveState();
                        renderAutoMatchCard();
                        toast("Add at least 2 pool entries first", "💘");
                        return;
                    }

                    let bestPair = null;
                    let bestScore = -1;
                    for (let i = 0; i < publicProfiles.length; i++) {
                        for (let j = i + 1; j < publicProfiles.length; j++) {
                            const a = publicProfiles[i];
                            const b = publicProfiles[j];
                            const score = computeCompatibility(a, b);
                            if (score > bestScore) {
                                bestScore = score;
                                bestPair = {
                                    a,
                                    b
                                };
                            }
                        }
                    }

                    if (!bestPair || bestScore < MIN_MATCH_SCORE) {
                        state.latestAutoMatch = {
                            status: "no_match",
                            userHandle: publicProfiles[0]?.handle || "You",
                            userAvatar: publicProfiles[0]?.avatar || "💘",
                            reason: "No pair cleared the 75% compatibility threshold yet.",
                        };
                        saveState();
                        renderAutoMatchCard();
                        toast("No strong match yet", "🫧");
                        return;
                    }

                    const {a, b} = bestPair;
                    state.latestAutoMatch = {
                        status: "matched",
                        userId: a.id,
                        userHandle: a.handle,
                        userAvatar: a.avatar,
                        partnerId: b.id,
                        partnerHandle: b.handle,
                        partnerAvatar: b.avatar,
                        partnerVibe: b.vibe,
                        partnerDate: b.idealDate || a.idealDate,
                        score: bestScore,
                        reason: a.vibe === b.vibe ? `Same ${a.vibe} energy` : `${a.vibe} + ${b.vibe} balance`,
                    };
                    recordSuccessfulMatch(state.latestAutoMatch);
                    saveState();
                    renderAutoMatchCard();
                    toast(`Matched ${a.handle} × ${b.handle}!`, "💘");
                }

                function getHostScoreMeter(profile) {
                    const hostProfile = state.profiles.find( (p) => p.id === HOST_AUTHOR_PROFILE.id || p.isHostAuthor) || HOST_AUTHOR_PROFILE;
                    const isHost = profile.id === hostProfile.id;
                    const score = isHost ? 100 : computeCompatibility(hostProfile, profile);
                    const clamped = Math.max(0, Math.min(100, Number(score) || 0));
                    const label = isHost ? "Host Card" : `${clamped} pts`;
                    return `
          <div class="mt-2 space-y-1">
            <div class="flex items-center justify-between text-[11px] font-mono-zine font-bold text-[#523f49]">
              <span>${isHost ? "Reference Profile" : "Match vs @lsyxdtny"}</span>
              <span class="text-rose-700">${escapeHtml(label)}</span>
            </div>
            <div class="w-full h-2.5 rounded-full bg-white border border-[#23171d] overflow-hidden">
              <div class="h-full bg-rose-500 transition-all duration-300" style="width: ${clamped}%;"></div>
            </div>
          </div>
        `;
                }

                function formatProfileSummary(p) {
                    return [`${p.avatar || "💘"} ${p.handle || "Unknown"} (${p.age || "?"})`, `Pool: ${p.orientation || "—"} • Bracket: ${p.ageBracket || "—"} • Vibe: ${p.vibe || "—"}`, `TWT: ${p.twt || "—"} • IG: ${p.insta || "—"} • City: ${p.location || "—"}`, `Status: ${p.workStatus || "—"}${p.jobTitle ? ` (${p.jobTitle})` : ""}`, `Type: ${p.type || "—"} • Love: ${p.loveLanguage || "—"} • LDR: ${p.ldr || "—"}`, p.selfDesc ? `Self: ${p.selfDesc}` : "", p.typeDesc ? `Type Desc: ${p.typeDesc}` : "", p.hobbies ? `Hobbies: ${p.hobbies}` : "", p.stans ? `Stans: ${p.stans}` : "", p.favMedia ? `Media: ${p.favMedia}` : "", p.celebCrushes ? `Celeb Crushes: ${p.celebCrushes}` : "", p.resembles ? `Resembles: ${p.resembles}` : "", p.redFlags ? `Red Flags: ${p.redFlags}` : "", p.avoidRedFlags ? `Avoid: ${p.avoidRedFlags}` : "", p.idealDate ? `First Date: ${p.idealDate}` : "", p.bio ? `Bio: ${p.bio}` : "", p.finalNotes ? `Notes: ${p.finalNotes}` : "", ].filter(Boolean).join("\n");
                }

                function renderAvatarPicker() {
                    const picker = document.getElementById("avatar-picker");
                    const hidden = document.querySelector('#profile-form input[name="avatar"]');
                    const preview = document.getElementById("avatar-selected-preview");
                    const collapse = document.getElementById("avatar-collapse");
                    if (!picker || !hidden)
                        return;
                    const current = hidden.value || AVATARS[0] || "🧸";
                    if (preview)
                        preview.textContent = current;
                    picker.innerHTML = AVATARS.map( (emo) => `
          <button type="button" data-avatar="${emo}" class="avatar-btn w-9 h-9 rounded-lg border-2 border-[#23171d] flex items-center justify-center text-lg ${emo === current ? "bg-rose-200" : "bg-white"}">
            ${emo}
          </button>
        `).join("");
                    picker.querySelectorAll(".avatar-btn").forEach( (btn) => {
                        btn.addEventListener("click", () => {
                            hidden.value = btn.dataset.avatar;
                            if (preview)
                                preview.textContent = btn.dataset.avatar;
                            picker.querySelectorAll(".avatar-btn").forEach( (b) => {
                                b.classList.toggle("bg-rose-200", b === btn);
                                b.classList.toggle("bg-white", b !== btn);
                            }
                            );
                            if (collapse)
                                collapse.open = false;
                        }
                        );
                    }
                    );
                }

                function bindOtherField(selectId, inputId) {
                    const sel = document.getElementById(selectId);
                    const inp = document.getElementById(inputId);
                    if (!sel || !inp)
                        return;
                    const sync = () => {
                        const isOther = sel.value === "Other";
                        inp.classList.toggle("hidden", !isOther);
                        inp.required = isOther;
                    }
                    ;
                    if (!sel.dataset.boundOther) {
                        sel.addEventListener("change", sync);
                        sel.dataset.boundOther = "1";
                    }
                    sync();
                }

                // Opening greeting overlay and Web Audio API ambient pad + heartbeat
                const GREETING_SKIP_KEY = "cupidboard_skip_greeting_v1";
                let greetingAudio = null;

                function createChillOpeningAudio() {
                    const AudioCtx = window.AudioContext || window.webkitAudioContext;
                    if (!AudioCtx)
                        return null;

                    let ctx = null;
                    let masterGain = null;
                    let timerId = null;
                    let step = 0;
                    let playing = false;
                    let muted = false;

                    const chords = [[261.63, 329.63, 392.0, 493.88], [220.0, 261.63, 329.63, 392.0], [174.61, 220.0, 261.63, 349.23], [196.0, 246.94, 293.66, 329.63], ];

                    function triggerHeartbeat(now) {
                        if (!ctx || !masterGain)
                            return;
                        const beats = [0, 0.24, 1.2, 1.44];
                        beats.forEach( (offset, i) => {
                            const osc = ctx.createOscillator();
                            const gain = ctx.createGain();
                            osc.type = "sine";
                            const start = now + offset;
                            const peak = i % 2 === 0 ? 0.08 : 0.05;
                            osc.frequency.setValueAtTime(68, start);
                            osc.frequency.exponentialRampToValueAtTime(42, start + 0.16);
                            gain.gain.setValueAtTime(0.0001, start);
                            gain.gain.exponentialRampToValueAtTime(peak, start + 0.03);
                            gain.gain.exponentialRampToValueAtTime(0.0001, start + 0.22);
                            osc.connect(gain);
                            gain.connect(masterGain);
                            osc.start(start);
                            osc.stop(start + 0.25);
                        }
                        );
                    }

                    function scheduleChord() {
                        if (!playing || !ctx || !masterGain)
                            return;
                        const now = ctx.currentTime;
                        const chord = chords[step % chords.length];
                        step += 1;
                        triggerHeartbeat(now);
                        chord.forEach( (freq, idx) => {
                            const osc = ctx.createOscillator();
                            const filter = ctx.createBiquadFilter();
                            const gain = ctx.createGain();
                            osc.type = idx === 0 ? "sine" : "triangle";
                            osc.frequency.setValueAtTime(freq, now);
                            filter.type = "lowpass";
                            filter.frequency.setValueAtTime(920, now);
                            gain.gain.setValueAtTime(0.0001, now);
                            gain.gain.exponentialRampToValueAtTime(idx === 0 ? 0.055 : 0.025, now + 0.35);
                            gain.gain.exponentialRampToValueAtTime(0.0001, now + 2.55);
                            osc.connect(filter);
                            filter.connect(gain);
                            gain.connect(masterGain);
                            osc.start(now);
                            osc.stop(now + 2.65);
                        }
                        );
                    }

                    function syncButton() {
                        const btn = document.getElementById("btn-greeting-audio");
                        if (!btn)
                            return;
                        btn.textContent = muted ? "🔇 Sound: Off" : "🔊 Sound: On";
                    }

                    function start() {
                        if (muted)
                            return;
                        try {
                            if (!ctx) {
                                ctx = new AudioCtx();
                                masterGain = ctx.createGain();
                                masterGain.gain.value = 0.7;
                                masterGain.connect(ctx.destination);
                            }
                            if (ctx.state === "suspended")
                                ctx.resume().catch( () => {}
                                );
                            if (!playing) {
                                playing = true;
                                scheduleChord();
                                timerId = window.setInterval(scheduleChord, 2400);
                            }
                        } catch {}
                        syncButton();
                    }

                    function stop() {
                        playing = false;
                        if (timerId) {
                            clearInterval(timerId);
                            timerId = null;
                        }
                        if (masterGain && ctx) {
                            try {
                                masterGain.gain.setTargetAtTime(0.0001, ctx.currentTime, 0.08);
                            } catch {}
                        }
                    }

                    function toggleMute() {
                        muted = !muted;
                        if (muted) {
                            stop();
                        } else {
                            if (masterGain && ctx)
                                masterGain.gain.setTargetAtTime(0.7, ctx.currentTime, 0.08);
                            start();
                        }
                        syncButton();
                    }

                    return {
                        start,
                        stop,
                        toggleMute,
                        syncButton
                    };
                }

                function spawnGreetingEffects() {
                    const container = document.getElementById("greeting-effects");
                    if (!container)
                        return;
                    const glyphs = ["💘", "✨", "🍒", "🎀", "💖", "🌸"];
                    container.innerHTML = Array.from({
                        length: 18
                    }, (_, i) => {
                        const left = ((i * 17 + 7) % 94) + 2;
                        const top = ((i * 23 + 12) % 80) + 10;
                        const dur = (3.4 + (i % 5) * 0.65).toFixed(2) + "s";
                        const delay = ((i % 6) * 0.35).toFixed(2) + "s";
                        const size = 18 + (i % 4) * 7;
                        const glyph = glyphs[i % glyphs.length];
                        return `<span class="greeting-float" style="left:${left}%;top:${top}%;font-size:${size}px;--dur:${dur};--delay:${delay};">${glyph}</span>`;
                    }
                    ).join("");
                }

                function closeGreeting(targetMode) {
                    greetingAudio?.stop();
                    const overlay = document.getElementById("opening-greeting");
                    const skipChecked = document.getElementById("greeting-skip-checkbox")?.checked;
                    if (skipChecked) {
                        try {
                            localStorage.setItem(GREETING_SKIP_KEY, "1");
                        } catch {}
                    }
                    if (targetMode)
                        setMode(targetMode);
                    if (!overlay)
                        return;
                    overlay.classList.add("opacity-0");
                    setTimeout( () => overlay.classList.add("hidden"), 280);
                }

                function initOpeningGreeting() {
                    const overlay = document.getElementById("opening-greeting");
                    if (!overlay)
                        return;
                    let skipped = false;
                    try {
                        skipped = localStorage.getItem(GREETING_SKIP_KEY) === "1";
                    } catch {
                        skipped = false;
                    }
                    if (skipped) {
                        overlay.classList.add("hidden");
                        return;
                    }
                    spawnGreetingEffects();
                    greetingAudio = createChillOpeningAudio();
                    greetingAudio?.syncButton();
                    greetingAudio?.start();

                    document.addEventListener("pointerdown", () => {
                        if (!overlay.classList.contains("hidden"))
                            greetingAudio?.start();
                    }
                    , {
                        once: true
                    });

                    document.getElementById("btn-greeting-audio")?.addEventListener("click", () => greetingAudio?.toggleMute());
                    document.getElementById("btn-greeting-pool")?.addEventListener("click", () => closeGreeting("pool"));
                    document.getElementById("btn-greeting-dateyou")?.addEventListener("click", () => closeGreeting("dateyou"));
                    document.getElementById("btn-greeting-enter")?.addEventListener("click", () => closeGreeting());
                }

                // View renderers
                function renderDateYou() {
                    const hc = state.hostCard;
                    const form = document.getElementById("host-form");
                    if (form) {
                        form.elements.handle.value = hc.handle || "";
                        form.elements.bio.value = hc.bio || "";
                        form.elements.dealbreakers.value = hc.dealbreakers || "";
                        form.elements.prompt.value = hc.prompt || "";
                    }
                    const handleEl = document.getElementById("host-preview-handle");
                    const badgeEl = document.getElementById("host-preview-prompt-badge");
                    const bioEl = document.getElementById("host-preview-bio");
                    const dealsEl = document.getElementById("host-preview-dealbreakers");
                    const countBadge = document.getElementById("verdicts-count-badge");
                    if (handleEl)
                        handleEl.textContent = hc.handle || "Untitled Host";
                    if (badgeEl)
                        badgeEl.textContent = hc.prompt || "What's your pitch?";
                    if (bioEl)
                        bioEl.textContent = hc.bio || "Save your host card on the left to customize this form.";
                    if (dealsEl)
                        dealsEl.textContent = hc.dealbreakers || "None set";
                    const publicProfileEl = document.getElementById("host-public-profile");
                    if (publicProfileEl) {
                        const host = state.profiles.find( (p) => isHostAuthorProfile(p)) || HOST_AUTHOR_PROFILE;
                        const publicFields = [["Vibe", host.vibe], ["Pool / Orientation", host.orientation], ["Age", host.age], ["Age preference", host.ageBracket], ["Type", host.type], ["Career", [host.workStatus, host.jobTitle].filter(Boolean).join(" · ")], ["Location", host.location], ["Love language", host.loveLanguage], ["LDR", host.ldr], ["Hobbies", host.hobbies], ["Ideal date", host.idealDate], ["About", host.selfDesc || host.bio]].filter( ([,value]) => value);
                        publicProfileEl.innerHTML = publicFields.map( ([label,value]) => `<div><strong>${escapeHtml(label)}:</strong> ${escapeHtml(value)}</div>`).join("") + `<div class="sm:col-span-2 text-[10px] font-mono-zine text-[#6c5560]">Social media handles are not displayed publicly.</div>`;
                    }
                    if (countBadge)
                        countBadge.textContent = `${state.verdicts.length}`;

                    const list = document.getElementById("verdicts-list");
                    if (!list)
                        return;
                    list.innerHTML = state.verdicts.length ? state.verdicts.map( (v) => `
              <div class="zine-card-soft p-3 flex flex-wrap items-center justify-between gap-2">
                <div>
                  <div class="text-sm font-bold">${escapeHtml(v.applicant)}</div>
                  <div class="text-xs text-[#523f49]">${escapeHtml(v.pitch)}</div>
                </div>
                <div class="flex items-center gap-2">
                  <span class="font-mono-zine text-xs font-bold px-2.5 py-1 rounded bg-white border border-[#23171d]">${escapeHtml(v.verdict)}</span>
                  <button type="button" data-del-verdict="${escapeHtml(v.id)}" class="del-verdict-btn text-xs font-bold text-rose-700 underline cursor-pointer">Delete</button>
                </div>
              </div>
            `).join("") : `<p class="text-xs text-[#6c5560]">No pitches stamped yet.</p>`;

                    list.querySelectorAll(".del-verdict-btn").forEach( (btn) => {
                        btn.addEventListener("click", () => {
                            state.verdicts = state.verdicts.filter( (v) => v.id !== btn.dataset.delVerdict);
                            saveState();
                            renderAll();
                            toast("Pitch removed", "🗑️");
                        }
                        );
                    }
                    );
                }

                function updateExport() {
                    const expEl = document.getElementById("export-textarea");
                    const jsonEl = document.getElementById("json-backup-textarea");
                    if (expEl) {
                        expEl.value = ["💘 CUPIDBOARD INVITE", "Drop your card for automatic compatibility matching.", `Host Prompt: ${state.hostCard.prompt || "What's your pitch?"}`, ].join("\n");
                    }
                    if (jsonEl)
                        jsonEl.value = JSON.stringify(state, null, 2);
                }

                function renderBoard() {
                    const grid = document.getElementById("board-grid");
                    if (!grid)
                        return;
                    const q = (document.getElementById("board-search")?.value || "").toLowerCase().trim();
                    const vibe = document.getElementById("board-vibe-filter")?.value || "All";
                    const filtered = getPublicProfiles().filter( (p) => {
                        const matchVibe = vibe === "All" || p.vibe === vibe;
                        const matchQ = !q || `${p.handle} ${p.bio} ${p.idealDate} ${p.orientation || ""}`.toLowerCase().includes(q);
                        return matchVibe && matchQ;
                    }
                    );
                    grid.innerHTML = filtered.length ? filtered.map( (p) => `
              <div class="zine-card-soft p-4 space-y-2">
                <div class="flex items-center justify-between">
                  <span class="font-bold text-sm">${escapeHtml(p.avatar)} ${escapeHtml(p.handle)}</span>
                  <span class="font-mono-zine text-[11px] bg-white px-2 py-0.5 rounded border border-[#23171d]">${escapeHtml(p.vibe)}</span>
                </div>
                <div class="text-[11px] font-mono-zine text-[#6c5560]">${escapeHtml(p.orientation || "—")} • ${escapeHtml(p.ageBracket || "Any")}</div>
                <p class="text-xs text-[#523f49]">${escapeHtml(p.bio || "No bio yet.")}</p>
                ${p.idealDate ? `<p class="text-xs font-medium">🗓️ ${escapeHtml(p.idealDate)}</p>` : ""}
              </div>
            `).join("") : `<div class="zine-card-soft p-4 text-xs text-[#6c5560] col-span-full">No matching pool entries.</div>`;
                }

                function renderSuggestions() {
                    const list = document.getElementById("suggestions-list");
                    if (!list)
                        return;
                    const cat = document.getElementById("suggestion-filter")?.value || "All";
                    const items = (state.suggestions || []).filter( (s) => cat === "All" || s.category === cat);
                    list.innerHTML = items.length ? items.map( (s) => `
              <div class="zine-card-soft p-3.5 space-y-1.5">
                <div class="flex items-center justify-between gap-2">
                  <span class="font-bold text-sm">${escapeHtml(s.title)}</span>
                  <span class="font-mono-zine text-[11px] px-2 py-0.5 rounded bg-white border border-[#23171d]">${escapeHtml(s.category)}</span>
                </div>
                <p class="text-xs text-[#523f49]">${escapeHtml(s.details)}</p>
                <div class="flex items-center justify-between text-[11px] font-mono-zine text-[#6c5560]">
                  <span>by ${escapeHtml(s.author || "Anonymous")}</span>
                  <button type="button" data-vote-sug="${s.id}" class="vote-sug-btn underline font-bold text-[#23171d] cursor-pointer">
                    ▲ Upvote (${s.votes || 0})
                  </button>
                </div>
              </div>
            `).join("") : `<p class="text-xs text-[#6c5560]">No suggestions yet. Use a preset on the left or submit your own.</p>`;

                    list.querySelectorAll(".vote-sug-btn").forEach( (btn) => {
                        btn.addEventListener("click", () => {
                            const item = state.suggestions.find( (x) => x.id === btn.dataset.voteSug);
                            if (!item)
                                return;
                            item.votes = (item.votes || 0) + 1;
                            saveState();
                            renderSuggestions();
                            renderHostTab();
                        }
                        );
                    }
                    );
                }

                function renderBoardGate() {
                    const gate = document.getElementById("board-tab-gate");
                    const workspace = document.getElementById("board-tab-workspace");
                    if (!gate || !workspace)
                        return;
                    gate.classList.toggle("hidden", boardTabUnlocked);
                    workspace.classList.toggle("hidden", !boardTabUnlocked);
                    const statusEl = document.getElementById("board-lockout-status");
                    const submitBtn = document.querySelector("#board-tab-unlock-form button[type='submit']");
                    const inputEl = document.getElementById("board-tab-pass-input");
                    if (statusEl && submitBtn && inputEl) {
                        const remaining = Math.max(0, Math.ceil((hostLockoutUntil - Date.now()) / 1000));
                        if (remaining > 0) {
                            statusEl.textContent = `Too many failed attempts. Try again in ${remaining}s.`;
                            statusEl.classList.remove("hidden");
                            submitBtn.disabled = true;
                            inputEl.disabled = true;
                        } else {
                            statusEl.classList.add("hidden");
                            submitBtn.disabled = false;
                            inputEl.disabled = false;
                        }
                    }
                }

                function profileMatchStatus(profile) {
                    const matches = Array.isArray(state.matches) ? state.matches : [];
                    const matched = matches.some( (m) => m.userId === profile.id || m.partnerId === profile.id || (m.userHandle && m.userHandle === profile.handle) || (m.partnerHandle && m.partnerHandle === profile.handle));
                    if (matched)
                        return {
                            label: "MATCHED",
                            css: "bg-emerald-100 text-emerald-800"
                        };
                    const otherProfiles = state.profiles.filter( (p) => p.id !== profile.id && !isHostAuthorProfile(p));
                    const eligible = otherProfiles.some( (other) => scoreCompatibility(profile, other).eligible && scoreCompatibility(profile, other).pct >= MIN_MATCH_SCORE);
                    return eligible ? {
                        label: "NO MATCH YET · QUALIFIED CANDIDATE",
                        css: "bg-amber-100 text-amber-800"
                    } : {
                        label: "NO MATCH YET",
                        css: "bg-rose-100 text-rose-800"
                    };
                }

                function renderHostTab() {
                    const gate = document.getElementById("host-tab-gate");
                    const workspace = document.getElementById("host-tab-workspace");
                    if (!gate || !workspace)
                        return;

                    gate.classList.toggle("hidden", hostTabUnlocked);
                    workspace.classList.toggle("hidden", !hostTabUnlocked);
                    if (!hostTabUnlocked) {
                        updateHostLockoutUi();
                        return;
                    }

                    const hostAdminForm = document.getElementById("host-admin-card-form");
                    if (hostAdminForm) {
                        hostAdminForm.elements.handle.value = state.hostCard.handle || "";
                        hostAdminForm.elements.prompt.value = state.hostCard.prompt || "What's your pitch?";
                        hostAdminForm.elements.bio.value = state.hostCard.bio || "";
                        hostAdminForm.elements.privacy.value = state.hostCard.privacy || "Private";
                    }

                    document.getElementById("host-tab-count-profiles").textContent = getPublicProfiles().length;
                    document.getElementById("host-tab-count-verdicts").textContent = state.verdicts.length;
                    document.getElementById("host-tab-count-suggestions").textContent = (state.suggestions || []).length;

                    renderHostMyMatchSection();

                    const suggestionsBox = document.getElementById("host-match-suggestions");
                    const allLanesBtn = document.getElementById("btn-host-all-lanes");
                    if (allLanesBtn) {
                        allLanesBtn.textContent = showAllHostCandidates ? "Filter 24–30 Working" : "Show All Entries";
                    }

                    const candidates = getPublicProfiles().filter( (p) => {
                        if (showAllHostCandidates)
                            return true;
                        const age = Number(p.age);
                        const is24To30 = Number.isFinite(age) && age >= 24 && age <= 30;
                        const isWorking = /work|employ|freelance|job|career|nurse|engineer|dev/i.test(`${p.workStatus || ""} ${p.jobTitle || ""}`);
                        return is24To30 && isWorking;
                    }
                    );

                    if (suggestionsBox) {
                        suggestionsBox.innerHTML = candidates.length ? candidates.map( (p) => `
                <div class="zine-card-soft p-3.5 space-y-2">
                  <div class="flex items-center justify-between gap-2">
                    <div>
                      <div class="text-sm font-bold">${escapeHtml(p.avatar)} ${escapeHtml(p.handle)} (${escapeHtml(p.age || "?")})</div>
                      <div class="text-xs text-[#523f49]">${escapeHtml(p.vibe)} • ${escapeHtml(p.jobTitle || p.workStatus || "")}</div>
                    </div>
                    <button type="button" data-pick-match="${p.id}" class="pick-match-btn zine-btn px-3 py-1 text-xs font-bold bg-rose-500 text-white">
                      Set Match
                    </button>
                  </div>
                  ${getHostScoreMeter(p)}
                </div>
              `).join("") : `<p class="text-xs text-[#6c5560] col-span-full">No candidates in this filter yet.</p>`;

                        suggestionsBox.querySelectorAll(".pick-match-btn").forEach( (btn) => {
                            btn.addEventListener("click", () => {
                                const chosen = state.profiles.find( (p) => p.id === btn.dataset.pickMatch);
                                if (!chosen)
                                    return;
                                const hostProfile = state.profiles.find( (p) => p.id === HOST_AUTHOR_PROFILE.id || p.isHostAuthor) || HOST_AUTHOR_PROFILE;
                                const pairScore = chosen.id === hostProfile.id ? 100 : computeCompatibility(hostProfile, chosen);
                                state.latestAutoMatch = {
                                    status: "matched",
                                    userHandle: state.hostCard.handle || "Host",
                                    userAvatar: "🧸",
                                    partnerHandle: chosen.handle,
                                    partnerAvatar: chosen.avatar,
                                    partnerVibe: chosen.vibe,
                                    partnerDate: chosen.idealDate,
                                    score: pairScore,
                                    reason: "Selected by Host",
                                };
                                saveState();
                                renderAll();
                                toast(`Set ${chosen.handle} as host match`);
                            }
                            );
                        }
                        );
                    }

                    const filterMode = document.getElementById("host-pool-filter")?.value || "all";
                    const hostQuery = (document.getElementById("host-profile-search")?.value || "").toLowerCase().trim();
                    const filteredProfiles = getPublicProfiles().filter( (p) => {
                        const searchable = profileSearchText(p);
                        if (hostQuery && !searchable.includes(hostQuery))
                            return false;
                        const ageNum = Number(p.age);
                        const is24To30 = Number.isFinite(ageNum) && ageNum >= 24 && ageNum <= 30;
                        const isWorking = /work|employ|freelance|job|career|nurse|engineer|dev/i.test(`${p.workStatus || ""} ${p.jobTitle || ""}`);
                        if (filterMode === "working_24_30")
                            return is24To30 && isWorking;
                        if (filterMode === "age_24_30")
                            return is24To30;
                        if (filterMode === "working_only")
                            return isWorking;
                        return true;
                    }
                    );

                    const profilesEl = document.getElementById("host-tab-profiles-list");
                    if (profilesEl) {
                        profilesEl.innerHTML = filteredProfiles.length ? filteredProfiles.map( (p) => `
                <div class="zine-card-soft p-3 space-y-1.5">
                  <div class="flex items-center justify-between gap-2">
                    <div class="text-sm font-bold">${escapeHtml(p.avatar)} ${escapeHtml(p.handle)}</div>
                    <div class="flex items-center gap-2">
                      <button type="button" data-match-id="${p.id}" class="host-match-btn text-[11px] font-bold text-rose-700 underline cursor-pointer">Find Match</button>
                      <button type="button" data-copy-id="${p.id}" class="host-copy-btn text-[11px] font-bold text-[#23171d] underline cursor-pointer">Copy</button>
                    </div>
                  </div>
                  <div class="inline-block rounded-full px-2 py-1 text-[10px] font-bold ${profileMatchStatus(p).css}">${profileMatchStatus(p).label}</div>
                  <div class="text-xs font-mono-zine text-rose-600">TWT: ${escapeHtml(p.twt || "—")} • IG: ${escapeHtml(p.insta || "—")} • Age: ${escapeHtml(p.age || "—")}</div>
                  <div class="text-xs text-[#523f49]">${escapeHtml(p.vibe || "")} • ${escapeHtml(p.location || "")} • ${escapeHtml(p.workStatus || "")}${p.jobTitle ? ` (${escapeHtml(p.jobTitle)})` : ""}</div>
                  <div class="text-xs font-medium text-[#23171d]">Pool: ${escapeHtml(p.orientation || "—")} • Bracket: ${escapeHtml(p.ageBracket || "Any")}</div>
                  <div class="text-xs text-[#523f49]">Type: ${escapeHtml(p.type || "—")} • Love: ${escapeHtml(p.loveLanguage || "—")} • LDR: ${escapeHtml(p.ldr || "—")}</div>
                  ${p.selfDesc ? `<div class="text-xs text-[#523f49]">Self: ${escapeHtml(p.selfDesc)}</div>` : ""}
                  ${p.typeDesc ? `<div class="text-xs text-[#523f49]">Type Desc: ${escapeHtml(p.typeDesc)}</div>` : ""}
                  ${p.hobbies ? `<div class="text-xs text-[#523f49]">Hobbies: ${escapeHtml(p.hobbies)}</div>` : ""}
                  ${p.stans ? `<div class="text-xs text-[#523f49]">Stans: ${escapeHtml(p.stans)}</div>` : ""}
                  ${p.favMedia ? `<div class="text-xs text-[#523f49]">Media: ${escapeHtml(p.favMedia)}</div>` : ""}
                  ${p.celebCrushes ? `<div class="text-xs text-[#523f49]">Celeb Crushes: ${escapeHtml(p.celebCrushes)}</div>` : ""}
                  ${p.resembles ? `<div class="text-xs text-[#523f49]">Resembles: ${escapeHtml(p.resembles)}</div>` : ""}
                  ${p.redFlags ? `<div class="text-xs text-[#523f49]">Red Flags: ${escapeHtml(p.redFlags)}</div>` : ""}
                  ${p.avoidRedFlags ? `<div class="text-xs text-[#523f49]">Avoid: ${escapeHtml(p.avoidRedFlags)}</div>` : ""}
                  ${p.idealDate ? `<div class="text-xs text-[#523f49]">First Date: ${escapeHtml(p.idealDate)}</div>` : ""}
                  ${p.bio ? `<div class="text-xs text-[#523f49]">Bio: ${escapeHtml(p.bio)}</div>` : ""}
                  ${p.finalNotes ? `<div class="text-xs text-[#523f49]">Notes: ${escapeHtml(p.finalNotes)}</div>` : ""}
                  ${p.ageBracket ? `<div class="text-xs text-[#523f49]">Age preference: ${escapeHtml(p.ageBracket)}</div>` : ""}
                  ${p.orientation ? `<div class="text-xs text-[#523f49]">Orientation / pool: ${escapeHtml(p.orientation)}</div>` : ""}
                  <details class="mt-2 border-t border-dashed border-[#23171d]/20 pt-2">
                    <summary class="cursor-pointer text-xs font-bold">View every submitted answer</summary>
                    <div class="text-[10px] text-[#6c5560] mt-1">Complete original form submission • ${escapeHtml(p.submittedAt || "Submission date unavailable")}</div>
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-1.5 mt-2">
                      ${Object.entries(p.submittedAnswers || {}).map( ([key,value]) => `<div class="text-[11px] text-[#523f49] break-words"><strong>${escapeHtml(key.replace(/([A-Z])/g, " $1").replace(/^./, c => c.toUpperCase()))}:</strong> ${escapeHtml(displayAnswerValue(value))}</div>`).join("")}
                      ${!p.submittedAnswers ? Object.entries(p).filter( ([key,value]) => !["id", "isHostAuthor", "submittedAt", "submittedAnswers"].includes(key) && value !== undefined && value !== null).map( ([key,value]) => `<div class="text-[11px] text-[#523f49] break-words"><strong>${escapeHtml(key.replace(/([A-Z])/g, " $1").replace(/^./, c => c.toUpperCase()))}:</strong> ${escapeHtml(displayAnswerValue(value))}</div>`).join("") : ""}
                    </div>
                  </details>
                  ${getHostScoreMeter(p)}
                </div>
              `).join("") : `<p class="text-xs text-[#6c5560]">No pool entries.</p>`;

                        profilesEl.querySelectorAll(".host-copy-btn").forEach( (btn) => {
                            btn.addEventListener("click", () => {
                                const entry = state.profiles.find( (x) => x.id === btn.dataset.copyId);
                                if (entry)
                                    copyText(formatProfileSummary(entry), "Entry details copied!");
                            }
                            );
                        }
                        );

                        profilesEl.querySelectorAll(".host-match-btn").forEach( (btn) => {
                            btn.addEventListener("click", () => {
                                const entry = state.profiles.find( (x) => x.id === btn.dataset.matchId);
                                if (!entry)
                                    return;
                                runAutomaticMatch(entry, {
                                    includeHostAuthor: isHostAuthorProfile(entry)
                                });
                                saveState();
                                setMode("pool");
                                toast(`Checked match for ${entry.handle}`, "💘");
                            }
                            );
                        }
                        );
                    }

                    const rosterEl = document.getElementById("host-roster-list");
                    const rosterQuery = (document.getElementById("host-roster-search")?.value || "").toLowerCase().trim();
                    const rosterProfiles = getPublicProfiles().filter( (p) => !rosterQuery || profileSearchText(p).includes(rosterQuery));
                    if (rosterEl) {
                        rosterEl.innerHTML = rosterProfiles.length ? rosterProfiles.map( (p) => `<div class="zine-card-soft p-3 flex flex-wrap items-center justify-between gap-2"><div><strong>${escapeHtml(p.avatar || "🧸")} ${escapeHtml(p.handle || "Unnamed")}</strong><span class="ml-2 text-xs text-[#6c5560]">(Age ${escapeHtml(p.age || "—")})</span></div><div class="flex items-center gap-2"><span class="rounded-full border border-[#23171d] bg-white px-2 py-1 text-[10px] font-mono-zine">${escapeHtml(p.vibe || "No vibe")}</span><button type="button" data-roster-delete="${escapeHtml(p.id)}" class="zine-btn px-2.5 py-1 text-[10px] font-bold bg-rose-100">Delete</button></div></div>`).join("") : `<p class="text-sm text-[#6c5560]">No pool profiles match this filter.</p>`;
                        rosterEl.querySelectorAll("[data-roster-delete]").forEach( (btn) => btn.addEventListener("click", () => {
                            const id = btn.dataset.rosterDelete;
                            const profile = getPublicProfiles().find(x => x.id === id);
                            if (!profile || !confirm(`Delete ${profile.handle || "this profile"} from the pool?`))
                                return;
                            state.profiles = state.profiles.filter(x => x.id !== id);
                            state.matches = (state.matches || []).filter(m => m.userId !== id && m.partnerId !== id);
                            saveState();
                            renderAll();
                            toast("Pool profile deleted", "🗑️");
                        }
                        ));
                    }

                    const archiveEl = document.getElementById("host-match-archive");
                    const matchQuery = (document.getElementById("host-match-search")?.value || "").toLowerCase().trim();
                    const filteredMatches = (state.matches || []).filter(m => !matchQuery || `${m.userHandle || ""} ${m.partnerHandle || ""} ${m.reason || ""}`.toLowerCase().includes(matchQuery));
                    const matchCount = document.getElementById("host-match-count");
                    if (matchCount)
                        matchCount.textContent = `${filteredMatches.length} matches`;
                    if (archiveEl)
                        archiveEl.innerHTML = filteredMatches.length ? filteredMatches.map(m => `<div class="zine-card-soft p-3 flex flex-wrap items-center justify-between gap-2"><div><strong>${escapeHtml(m.userAvatar || "💘")} ${escapeHtml(m.userHandle || "User")} × ${escapeHtml(m.partnerAvatar || "💘")} ${escapeHtml(m.partnerHandle || "Match")}</strong><div class="text-xs text-[#6c5560]">${escapeHtml(m.reason || "Compatibility match")}</div></div><button type="button" data-match-delete="${escapeHtml(m.id || "")}" class="zine-btn px-2.5 py-1 text-[10px] font-bold bg-rose-100">Delete</button></div>`).join("") : `<p class="text-sm text-[#6c5560]">No recorded matches match this filter.</p>`;
                    archiveEl?.querySelectorAll("[data-match-delete]").forEach( (btn, idx) => btn.addEventListener("click", () => {
                        const match = filteredMatches[idx];
                        state.matches = (state.matches || []).filter(x => x !== match);
                        saveState();
                        renderAll();
                        toast("Match removed", "🗑️");
                    }
                    ));

                    const moderateEl = document.getElementById("host-moderate-suggestions");
                    if (moderateEl)
                        moderateEl.innerHTML = (state.suggestions || []).length ? state.suggestions.map(s => `<div class="zine-card-soft p-3 flex flex-wrap items-start justify-between gap-2"><div><strong>${escapeHtml(s.title || s.category || "Suggestion")}</strong><p class="text-xs text-[#523f49]">${escapeHtml(s.details || "")}</p><span class="text-[10px] text-[#6c5560]">By ${escapeHtml(s.author || "Anonymous")}</span></div><button type="button" data-suggestion-delete="${escapeHtml(s.id)}" class="zine-btn px-2.5 py-1 text-[10px] font-bold bg-rose-100">Dismiss</button></div>`).join("") : `<p class="text-sm text-[#6c5560]">No suggestions to moderate.</p>`;
                    moderateEl?.querySelectorAll("[data-suggestion-delete]").forEach(btn => btn.addEventListener("click", () => {
                        state.suggestions = (state.suggestions || []).filter(s => s.id !== btn.dataset.suggestionDelete);
                        saveState();
                        renderAll();
                    }
                    ));

                    const shoutouts = Array.isArray(state.supporterShoutouts) ? state.supporterShoutouts : [];
                    const shoutoutCount = document.getElementById("host-shoutout-count");
                    if (shoutoutCount)
                        shoutoutCount.textContent = `${shoutouts.length} total · ${shoutouts.filter(x => x.status !== "approved").length} pending`;
                    const shoutoutEl = document.getElementById("host-supporter-shoutouts");
                    if (shoutoutEl)
                        shoutoutEl.innerHTML = shoutouts.length ? shoutouts.map(x => `<div class="zine-card-soft p-3 space-y-2"><div class="flex flex-wrap items-center justify-between gap-2"><strong>${escapeHtml(x.name || "Supporter")} · ${escapeHtml(x.tierLabel || "Support")}</strong><span class="text-xs font-bold">${escapeHtml(x.status || "pending")}</span></div><p class="text-xs">Ref: ${escapeHtml(x.refCode || "—")}</p>${x.message ? `<p class="text-xs">${escapeHtml(x.message)}</p>` : ""}${x.receiptDataUrl ? `<a class="text-xs underline" href="${x.receiptDataUrl}" target="_blank" rel="noopener">View receipt</a>` : `<span class="text-xs text-[#6c5560]">No receipt attached</span>`}<div class="flex gap-2"><button type="button" data-shoutout-approve="${escapeHtml(x.id)}" class="zine-btn px-2 py-1 text-[10px] bg-emerald-100">Approve</button><button type="button" data-shoutout-delete="${escapeHtml(x.id)}" class="zine-btn px-2 py-1 text-[10px] bg-rose-100">Delete</button></div></div>`).join("") : "No supporter shoutouts submitted yet.";
                    shoutoutEl?.querySelectorAll("[data-shoutout-approve]").forEach(btn => btn.addEventListener("click", () => {
                        const item = shoutouts.find(x => x.id === btn.dataset.shoutoutApprove);
                        if (item)
                            item.status = "approved";
                        saveState();
                        renderHostTab();
                        renderPublicSupporterShoutouts();
                    }
                    ));
                    shoutoutEl?.querySelectorAll("[data-shoutout-delete]").forEach(btn => btn.addEventListener("click", () => {
                        state.supporterShoutouts = shoutouts.filter(x => x.id !== btn.dataset.shoutoutDelete);
                        saveState();
                        renderHostTab();
                        renderPublicSupporterShoutouts();
                    }
                    ));
                    const codes = Array.isArray(state.supporterCodes) ? state.supporterCodes : [];
                    const codesEl = document.getElementById("host-supporter-codes");
                    if (codesEl)
                        codesEl.innerHTML = codes.length ? codes.map(c => `<div class="zine-card-soft p-2 flex justify-between gap-2"><code>${escapeHtml(c.code || c)}</code><span class="text-xs">${escapeHtml(c.used ? "Used" : "Available")}</span></div>`).join("") : "No supporter codes generated yet.";

                    const verdictsEl = document.getElementById("host-tab-verdicts-list");
                    if (verdictsEl) {
                        verdictsEl.innerHTML = state.verdicts.length ? state.verdicts.map( (v) => `
                <div class="zine-card-soft p-3 space-y-1">
                  <div class="flex items-center justify-between gap-2">
                    <span class="text-sm font-bold">${escapeHtml(v.applicant)}</span>
                    <span class="font-mono-zine text-xs font-bold text-rose-700">${escapeHtml(v.verdict)}</span>
                  </div>
                  <p class="text-xs text-[#523f49]">${escapeHtml(v.pitch)}</p>
                </div>
              `).join("") : `<p class="text-xs text-[#6c5560]">No pitches stamped yet.</p>`;
                    }

                    const suggestionsListEl = document.getElementById("host-tab-suggestions-list");
                    if (suggestionsListEl) {
                        suggestionsListEl.innerHTML = (state.suggestions || []).length ? state.suggestions.map( (s) => `
                <div class="zine-card-soft p-3 space-y-1">
                  <div class="flex items-center justify-between gap-2">
                    <span class="text-sm font-bold">${escapeHtml(s.title)}</span>
                    <span class="font-mono-zine text-[11px]">▲ ${s.votes || 0}</span>
                  </div>
                  <p class="text-xs text-[#523f49]">${escapeHtml(s.details)}</p>
                  <div class="text-[11px] font-mono-zine text-[#6c5560]">${escapeHtml(s.category)} • by ${escapeHtml(s.author || "Anonymous")}</div>
                </div>
              `).join("") : `<p class="text-xs text-[#6c5560]">No suggestions yet.</p>`;
                    }
                }

                function setMode(mode) {
                    activeMode = mode;
                    document.querySelectorAll(".mode-view").forEach( (sec) => {
                        sec.classList.toggle("hidden", sec.id !== `view-${mode}`);
                    }
                    );
                    document.querySelectorAll(".mode-tab").forEach( (btn) => {
                        const active = btn.dataset.mode === mode;
                        const isHost = btn.dataset.mode === "host";
                        btn.classList.toggle("bg-rose-500", active);
                        btn.classList.toggle("text-white", active || isHost);
                        btn.classList.toggle("bg-[#23171d]", !active && isHost);
                        btn.classList.toggle("bg-[#fffdfb]", !active && !isHost);
                        btn.classList.toggle("text-[#23171d]", !active && !isHost);
                    }
                    );
                    renderAll();
                }

                function renderAll() {
                    renderAutoMatchCard();
                    renderDateYou();
                    renderBoard();
                    renderBoardGate();
                    renderMatches();
                    renderSuggestions();
                    updateExport();
                    renderHostTab();
                }

                // Event listeners
                document.querySelectorAll(".mode-tab").forEach( (btn) => {
                    btn.addEventListener("click", () => setMode(btn.dataset.mode));
                }
                );

                document.getElementById("board-tab-unlock-form")?.addEventListener("submit", async (e) => {
                    e.preventDefault();
                    if (hostLockoutUntil > Date.now()) {
                        renderBoardGate();
                        return;
                    }
                    const input = document.getElementById("board-tab-pass-input");
                    const record = hostAuthRecord || (await ensureHostAuthRecord());
                    const candidateHash = await hashPasscodeWithSalt(input.value, record.salt);
                    if (constantTimeEqual(candidateHash, record.hash)) {
                        hostFailedAttempts = 0;
                        hostLockoutUntil = 0;
                        try {
                            await loadProfilesFromSupabase(input.value);
                            boardTabUnlocked = true;
                            input.value = "";
                            renderBoardGate();
                            renderAll();
                            toast("Pool & Share unlocked • shared profiles loaded", "🔓");
                        } catch (error) {
                            toast(`Could not load shared profiles: ${error.message}`, "⚠️");
                        }
                    } else {
                        hostFailedAttempts += 1;
                        input.value = "";
                        if (hostFailedAttempts >= MAX_HOST_ATTEMPTS) {
                            hostLockoutUntil = Date.now() + LOCKOUT_MS;
                            hostFailedAttempts = 0;
                            toast("Locked for 60s after too many tries", "⛔");
                        } else {
                            toast(`Wrong passcode (${MAX_HOST_ATTEMPTS - hostFailedAttempts} left)`, "⛔");
                        }
                        renderBoardGate();
                    }
                }
                );

                document.getElementById("btn-board-lock-tab")?.addEventListener("click", () => {
                    boardTabUnlocked = false;
                    renderBoardGate();
                    toast("Pool & Share locked", "🔒");
                }
                );

                document.getElementById("profile-form")?.addEventListener("submit", async (e) => {
                    e.preventDefault();
                    const fd = new FormData(e.target);
                    const submittedAnswers = captureAllFormAnswers(fd);
                    const rawBracket = fd.get("ageBracket");
                    const rawOrientation = fd.get("orientation");
                    const rawType = fd.get("type");
                    const rawLove = fd.get("loveLanguage");
                    const rawLdr = fd.get("ldr");
                    const profile = {
                        id: "p_" + Date.now() + "_" + Math.random().toString(36).slice(2, 6),
                        avatar: fd.get("avatar") || "🧸",
                        handle: (fd.get("handle") || "").trim(),
                        vibe: fd.get("vibe"),
                        orientation: rawOrientation === "Other" ? (fd.get("orientationOther") || "").trim() : rawOrientation,
                        twt: (fd.get("twt") || "").trim(),
                        age: (fd.get("age") || "").trim(),
                        insta: (fd.get("insta") || "").trim(),
                        workStatus: (fd.get("workStatus") || "").trim(),
                        jobTitle: (fd.get("jobTitle") || "").trim(),
                        ageBracket: rawBracket === "Other" ? (fd.get("ageBracketOther") || "").trim() : rawBracket,
                        type: rawType === "Other" ? (fd.get("typeOther") || "").trim() : rawType,
                        loveLanguage: rawLove === "Other" ? (fd.get("loveLanguageOther") || "").trim() : rawLove,
                        ldr: rawLdr === "Other" ? (fd.get("ldrOther") || "").trim() : rawLdr,
                        location: (fd.get("location") || "").trim(),
                        selfDesc: (fd.get("selfDesc") || "").trim(),
                        typeDesc: (fd.get("typeDesc") || "").trim(),
                        hobbies: (fd.get("hobbies") || "").trim(),
                        stans: (fd.get("stans") || "").trim(),
                        favMedia: (fd.get("favMedia") || "").trim(),
                        idealDate: (fd.get("idealDate") || "").trim(),
                        redFlags: (fd.get("redFlags") || "").trim(),
                        avoidRedFlags: (fd.get("avoidRedFlags") || "").trim(),
                        bio: (fd.get("bio") || "").trim(),
                        finalNotes: (fd.get("finalNotes") || "").trim(),
                        // Immutable snapshot of every named field in the submitted form.
                        submittedAnswers,
                        submittedAt: new Date().toISOString(),
                        formVersion: 1,
                    };
                    const submitButton = e.target.querySelector("button[type='submit']");
                    if (submitButton) {
                        submitButton.disabled = true;
                        submitButton.textContent = "Saving securely to CupidBoard…";
                    }
                    try {
                        await saveProfileToSupabase(profile);
                    } catch (error) {
                        if (submitButton) {
                            submitButton.disabled = false;
                            submitButton.innerHTML = "💘 Submit &amp; Auto-Match";
                        }
                        toast(`Submission was not synced. Please try again. ${error.message}`, "⚠️");
                        return;
                    }
                    if (submitButton) {
                        submitButton.disabled = false;
                        submitButton.innerHTML = "💘 Submit &amp; Auto-Match";
                    }
                    const previousState = JSON.stringify(state);
                    state.profiles.unshift(profile);
                    runAutomaticMatch(profile, {
                        includeHostAuthor: false
                    });
                    if (!saveState()) {
                        state = JSON.parse(previousState);
                        renderAll();
                        return;
                    }
                    e.target.reset();
                    const preview = document.getElementById("avatar-selected-preview");
                    if (preview)
                        preview.textContent = "🧸";
                    const collapse = document.getElementById("avatar-collapse");
                    if (collapse)
                        collapse.open = false;
                    bindOtherField("orientation-select", "orientation-other");
                    bindOtherField("bracket-select", "bracket-other");
                    bindOtherField("type-select", "type-other");
                    bindOtherField("love-select", "love-other");
                    bindOtherField("ldr-select", "ldr-other");
                    renderAll();
                    toast(state.latestAutoMatch?.status === "matched" ? "Matched automatically!" : "Saved to pool", "💘");
                }
                );

                document.getElementById("host-admin-card-form")?.addEventListener("submit", (e) => {
                    e.preventDefault();
                    const fd = new FormData(e.target);
                    state.hostCard = {
                        ...state.hostCard,
                        handle: String(fd.get("handle") || "").trim(),
                        prompt: String(fd.get("prompt") || "What's your pitch?").trim(),
                        bio: String(fd.get("bio") || "").trim(),
                        privacy: String(fd.get("privacy") || "Private").trim()
                    };
                    saveState();
                    renderAll();
                    toast("Host card saved", "💾");
                }
                );

                document.getElementById("host-change-passcode-form")?.addEventListener("submit", async (e) => {
                    e.preventDefault();
                    const current = document.getElementById("host-current-passcode");
                    const next = document.getElementById("host-new-passcode");
                    const record = await ensureHostAuthRecord();
                    const currentHash = await hashPasscodeWithSalt(current.value, record.salt);
                    if (!constantTimeEqual(currentHash, record.hash)) {
                        toast("Current passcode is incorrect", "⛔");
                        current.value = "";
                        return;
                    }
                    if (next.value.length < 4) {
                        toast("New passcode must be at least 4 characters", "⚠️");
                        return;
                    }
                    try {
                        await updateSupabaseHostPasscode(current.value, next.value);
                    } catch (error) {
                        toast(`Supabase passcode update failed: ${error.message}`, "⚠️");
                        return;
                    }
                    const salt = generateSaltHex();
                    hostAuthRecord = {
                        salt,
                        hash: await hashPasscodeWithSalt(next.value, salt),
                        iterations: 1
                    };
                    localStorage.setItem("cupidboard_host_pass_v1", JSON.stringify(hostAuthRecord));
                    current.value = "";
                    next.value = "";
                    toast("Host passcode updated in Supabase", "🔑");
                }
                );

                document.getElementById("btn-host-generate-supporter-code")?.addEventListener("click", () => {
                    state.supporterCodes = Array.isArray(state.supporterCodes) ? state.supporterCodes : [];
                    const code = "CUPID-" + Math.random().toString(36).slice(2, 6).toUpperCase();
                    state.supporterCodes.unshift({
                        code,
                        used: false
                    });
                    saveState();
                    renderHostTab();
                    toast(`Generated ${code}`, "🎟️");
                }
                );
                document.getElementById("host-roster-search")?.addEventListener("input", renderHostTab);
                document.getElementById("host-match-search")?.addEventListener("input", renderHostTab);

                document.getElementById("host-form")?.addEventListener("submit", (e) => {
                    e.preventDefault();
                    const fd = new FormData(e.target);
                    state.hostCard = {
                        handle: (fd.get("handle") || "").trim(),
                        bio: (fd.get("bio") || "").trim(),
                        dealbreakers: (fd.get("dealbreakers") || "").trim(),
                        prompt: (fd.get("prompt") || "").trim() || "What's your pitch?",
                    };
                    saveState();
                    renderAll();
                    toast("Host card saved!", "💾");
                }
                );

                document.getElementById("pitch-form")?.addEventListener("submit", (e) => {
                    e.preventDefault();
                    const fd = new FormData(e.target);
                    const applicant = (fd.get("applicant") || "").trim();
                    const verdict = fd.get("verdict");
                    const pitch = (fd.get("pitch") || "").trim();
                    state.verdicts.unshift({
                        id: "v_" + Date.now(),
                        applicant,
                        verdict,
                        pitch
                    });
                    saveState();
                    e.target.reset();
                    renderAll();
                    lastVerdictText = `${verdict} — ${applicant}: "${pitch}"`;
                    document.getElementById("verdict-stamp").textContent = verdict;
                    document.getElementById("verdict-reason").textContent = `${applicant}: "${pitch}"`;
                    document.getElementById("verdict-result").classList.remove("hidden");
                    toast("Verdict stamped!", "🎟️");
                }
                );

                document.getElementById("suggestion-form")?.addEventListener("submit", (e) => {
                    e.preventDefault();
                    const fd = new FormData(e.target);
                    const entry = {
                        id: "s_" + Date.now() + "_" + Math.random().toString(36).slice(2, 6),
                        author: (fd.get("author") || "").trim() || "Anonymous",
                        category: fd.get("category") || "Extra Form Details",
                        title: (fd.get("title") || "").trim(),
                        details: (fd.get("details") || "").trim(),
                        votes: 0,
                    };
                    if (!entry.title || !entry.details)
                        return;
                    state.suggestions.unshift(entry);
                    saveState();
                    e.target.reset();
                    renderAll();
                    toast("Suggestion sent to Host Tab!", "💡");
                }
                );

                document.querySelectorAll("#suggestion-presets .preset-btn").forEach( (btn) => {
                    btn.addEventListener("click", () => {
                        const form = document.getElementById("suggestion-form");
                        if (!form)
                            return;
                        const [category,title,details] = (btn.dataset.preset || "").split("|");
                        if (category)
                            form.elements.category.value = category;
                        if (title)
                            form.elements.title.value = title;
                        if (details)
                            form.elements.details.value = details;
                        form.elements.title.focus();
                        toast("Suggestion preset loaded", "✨");
                    }
                    );
                }
                );

                document.getElementById("btn-find-match")?.addEventListener("click", findBestPairInPool);
                document.getElementById("suggestion-filter")?.addEventListener("change", renderSuggestions);
                document.getElementById("board-search")?.addEventListener("input", renderBoard);
                document.getElementById("board-vibe-filter")?.addEventListener("change", renderBoard);
                document.getElementById("host-pool-filter")?.addEventListener("change", renderHostTab);
                document.getElementById("host-profile-search")?.addEventListener("input", renderHostTab);
                document.getElementById("btn-host-all-lanes")?.addEventListener("click", () => {
                    showAllHostCandidates = !showAllHostCandidates;
                    renderHostTab();
                }
                );

                document.getElementById("btn-host-find-my-match")?.addEventListener("click", () => {
                    const ranked = getRankedHostMatches();
                    if (!ranked.length) {
                        toast("No public entries to match yet", "💘");
                        return;
                    }
                    const top = ranked[0];
                    state.latestAutoMatch = {
                        status: "matched",
                        userId: HOST_AUTHOR_PROFILE.id,
                        userHandle: HOST_AUTHOR_PROFILE.handle,
                        userAvatar: HOST_AUTHOR_PROFILE.avatar,
                        partnerId: top.profile.id,
                        partnerHandle: top.profile.handle,
                        partnerAvatar: top.profile.avatar,
                        partnerVibe: top.profile.vibe,
                        partnerDate: top.profile.idealDate,
                        score: top.scoring.pct,
                        reason: `Host Pointing System: ${top.scoring.points}/${top.scoring.maxPoints} pts`,
                    };
                    recordSuccessfulMatch(state.latestAutoMatch);
                    saveState();
                    renderAll();
                    toast(`Top match for @lsyxdtny: ${top.profile.handle} (${top.scoring.points} pts)`, "👑");
                }
                );
                document.getElementById("btn-copy-summary")?.addEventListener("click", () => {
                    copyText(document.getElementById("export-textarea").value, "Summary copied!");
                }
                );
                document.getElementById("btn-export-json")?.addEventListener("click", () => {
                    updateExport();
                    copyText(document.getElementById("json-backup-textarea").value, "JSON copied!");
                }
                );
                document.getElementById("btn-import-json")?.addEventListener("click", () => {
                    try {
                        const parsed = JSON.parse(document.getElementById("json-backup-textarea").value);
                        const base = cloneEmpty();
                        state = {
                            profiles: ensureHostAuthorProfile(parsed.profiles),
                            matches: Array.isArray(parsed.matches) ? parsed.matches : [],
                            hostCard: {
                                ...base.hostCard,
                                ...(parsed.hostCard || {})
                            },
                            verdicts: Array.isArray(parsed.verdicts) ? parsed.verdicts : [],
                            suggestions: Array.isArray(parsed.suggestions) ? parsed.suggestions : [],
                            latestAutoMatch: parsed.latestAutoMatch || null,
                        };
                        hostTabUnlocked = false;
                        saveState();
                        renderAll();
                        toast("Imported JSON!", "⬆️");
                    } catch {
                        toast("Invalid JSON", "⚠️");
                    }
                }
                );

                document.getElementById("btn-host-restore-author")?.addEventListener("click", () => {
                    state.profiles = ensureHostAuthorProfile(state.profiles);
                    state.hostCard = {
                        ...EMPTY_STATE.hostCard
                    };
                    saveState();
                    renderAll();
                    toast("Host / Author card restored!", "📚");
                }
                );

                document.getElementById("btn-host-match-all")?.addEventListener("click", () => {
                    const hostProfile = state.profiles.find( (p) => isHostAuthorProfile(p)) || HOST_AUTHOR_PROFILE;
                    runAutomaticMatch(hostProfile, {
                        includeHostAuthor: true
                    });
                    saveState();
                    setMode("host");
                    toast(state.latestAutoMatch?.status === "matched" ? "Matched @lsyxdtny!" : "Checked @lsyxdtny against pool", "💘");
                }
                );

                document.getElementById("btn-clear-all")?.addEventListener("click", () => {
                    state = cloneEmpty();
                    lastVerdictText = "";
                    document.getElementById("verdict-result")?.classList.add("hidden");
                    saveState();
                    renderAll();
                    toast("Reset local data", "🗑️");
                }
                );

                document.getElementById("btn-copy-host-passcode")?.addEventListener("click", () => {
                    const code = document.getElementById("host-generated-passcode")?.textContent || "";
                    if (code)
                        copyText(code, "Passcode copied!");
                }
                );

                document.getElementById("btn-host-rotate-key")?.addEventListener("click", () => {
                    rotateHostPasscode();
                }
                );

                document.getElementById("host-tab-unlock-form")?.addEventListener("submit", async (e) => {
                    e.preventDefault();
                    if (hostLockoutUntil > Date.now()) {
                        updateHostLockoutUi();
                        return;
                    }
                    const inp = document.getElementById("host-tab-pass-input");
                    const record = hostAuthRecord || (await ensureHostAuthRecord());
                    const candidateHash = await hashPasscodeWithSalt(inp.value, record.salt);

                    if (constantTimeEqual(candidateHash, record.hash)) {
                        hostFailedAttempts = 0;
                        hostLockoutUntil = 0;
                        try {
                            const synced = await loadProfilesFromSupabase(inp.value);
                            hostTabUnlocked = true;
                            inp.value = "";
                            updateHostLockoutUi();
                            renderAll();
                            toast(`Host tab unlocked • ${synced} shared profiles loaded`, "🔓");
                        } catch (error) {
                            toast(`Could not unlock shared profiles: ${error.message}`, "⚠️");
                        }
                    } else {
                        hostFailedAttempts += 1;
                        inp.value = "";
                        if (hostFailedAttempts >= MAX_HOST_ATTEMPTS) {
                            hostLockoutUntil = Date.now() + LOCKOUT_MS;
                            hostFailedAttempts = 0;
                            updateHostLockoutUi();
                            toast("Locked for 60s after too many tries", "⛔");
                        } else {
                            toast(`Wrong passcode (${MAX_HOST_ATTEMPTS - hostFailedAttempts} left)`, "⛔");
                        }
                    }
                }
                );

                document.getElementById("btn-host-lock-tab")?.addEventListener("click", () => {
                    hostTabUnlocked = false;
                    renderHostTab();
                    toast("Host tab locked", "🔒");
                }
                );

                document.getElementById("btn-host-clear-verdicts")?.addEventListener("click", () => {
                    state.verdicts = [];
                    saveState();
                    renderAll();
                    toast("Pitches cleared", "🧹");
                }
                );

                let selectedSupportTier = "🥐 Pastry + Latte";
                function buildSupportReferenceNote() {
                    const amount = document.getElementById("support-custom-amount")?.value.trim();
                    const ref = (document.getElementById("support-ref-tag")?.value.trim() || "CUPID-MATCH").toUpperCase();
                    return `Selected: ${amount ? `₱${amount} Custom` : selectedSupportTier} • Ref: ${ref}`;
                }
                function renderPublicSupporterShoutouts() {
                    const el = document.getElementById("public-supporter-shoutouts");
                    if (!el)
                        return;
                    const approved = (state.supporterShoutouts || []).filter(x => x.status === "approved");
                    el.innerHTML = approved.length ? `<h4 class="font-serif-zine font-bold">Approved Supporters 💗</h4>` + approved.map(x => `<div class="zine-card-soft p-3"><strong>${escapeHtml(x.name || "Supporter")}</strong><span class="text-xs text-[#6c5560]"> · ${escapeHtml(x.tierLabel || "Supporter")}</span>${x.message ? `<p class="text-xs mt-1">${escapeHtml(x.message)}</p>` : ""}</div>`).join("") : `<p class="text-xs text-[#6c5560]">Approved supporter shoutouts will appear here.</p>`;
                }
                document.querySelectorAll(".tip-tier-btn").forEach(btn => btn.addEventListener("click", () => {
                    selectedSupportTier = btn.dataset.tier || "🥐 Pastry + Latte";
                    const amount = document.getElementById("support-custom-amount");
                    if (amount)
                        amount.value = btn.dataset.amount || "";
                    const tier = document.querySelector('#support-shoutout-form [name="tierLabel"]');
                    if (tier && !tier.value)
                        tier.value = selectedSupportTier;
                    const note = document.getElementById("tip-note-box");
                    if (note)
                        note.textContent = buildSupportReferenceNote();
                }
                ));
                ["support-custom-amount", "support-ref-tag"].forEach(id => document.getElementById(id)?.addEventListener("input", () => {
                    const el = document.getElementById("tip-note-box");
                    if (el)
                        el.textContent = buildSupportReferenceNote();
                }
                ));
                document.getElementById("btn-copy-tip-note")?.addEventListener("click", () => copyText(buildSupportReferenceNote(), "Reference note copied!"));
                document.getElementById("btn-toggle-bank-details")?.addEventListener("click", () => {
                    const panel = document.getElementById("bank-details-panel");
                    const btn = document.getElementById("btn-toggle-bank-details");
                    const hidden = panel?.classList.toggle("hidden");
                    btn?.setAttribute("aria-expanded", String(!hidden));
                    if (btn)
                        btn.textContent = hidden ? "🏦 View Bank Details" : "🏦 Hide Bank Details";
                }
                );
                document.getElementById("btn-copy-support-name")?.addEventListener("click", () => copyText("Donations", "Account name copied!"));
                document.getElementById("btn-copy-support-number")?.addEventListener("click", () => copyText("0809400235", "Account number copied!"));
                document.getElementById("btn-toggle-supporter-code")?.addEventListener("click", () => document.getElementById("supporter-code-input")?.classList.toggle("hidden"));
                document.getElementById("btn-open-qr-modal")?.addEventListener("click", () => {
                    const src = document.getElementById("support-qr-img")?.src;
                    if (!src)
                        return;
                    const win = window.open("", "_blank");
                    if (win) {
                        win.document.write(`<title>CupidBoard InstaPay QR</title><img src="${src}" style="display:block;max-width:95vw;max-height:95vh;margin:2vh auto">`);
                        win.document.close();
                    }
                }
                );
                document.getElementById("support-shoutout-form")?.addEventListener("submit", async (e) => {
                    e.preventDefault();
                    const form = e.currentTarget;
                    const fd = new FormData(form);
                    const refCode = String(fd.get("refCode") || "").trim().toUpperCase();
                    if (refCode.length < 4) {
                        toast("Please enter a transfer reference with at least 4 characters.", "⚠️");
                        return;
                    }
                    let receiptDataUrl = "";
                    const file = document.getElementById("support-receipt")?.files?.[0];
                    if (file) {
                        if (!file.type.startsWith("image/")) {
                            toast("Please attach an image receipt.", "⚠️");
                            return;
                        }
                        if (file.size > 1200000) {
                            toast("Receipt image must be 1.2 MB or smaller.", "⚠️");
                            return;
                        }
                        receiptDataUrl = await new Promise(resolve => {
                            const reader = new FileReader();
                            reader.onload = () => resolve(String(reader.result || ""));
                            reader.onerror = () => resolve("");
                            reader.readAsDataURL(file);
                        }
                        );
                    }
                    const rawCode = String(fd.get("supporterCode") || "").trim().toUpperCase();
                    let status = "pending";
                    let redeemedCode = "";
                    if (rawCode) {
                        const found = (state.supporterCodes || []).find(c => String(c.code || c).toUpperCase() === rawCode && !c.used);
                        if (found) {
                            found.used = true;
                            redeemedCode = found.code || found;
                            status = "approved";
                        } else
                            toast("That code is invalid or already used. Your shoutout will be reviewed.", "⚠️");
                    }
                    state.supporterShoutouts = Array.isArray(state.supporterShoutouts) ? state.supporterShoutouts : [];
                    state.supporterShoutouts.unshift({
                        id: "support_" + Date.now(),
                        name: String(fd.get("name") || "Supporter").trim(),
                        tierLabel: String(fd.get("tierLabel") || selectedSupportTier).trim(),
                        refCode,
                        message: String(fd.get("message") || "").trim(),
                        receiptDataUrl,
                        redeemedCode,
                        status,
                        createdAt: new Date().toISOString()
                    });
                    saveState();
                    form.reset();
                    const codeInput = document.getElementById("supporter-code-input");
                    codeInput?.classList.add("hidden");
                    renderPublicSupporterShoutouts();
                    renderHostTab();
                    toast(status === "approved" ? "Code accepted — your shoutout is approved!" : "Shoutout submitted for host verification.", "💗");
                }
                );

                function initDonationQr() {
                    const img = document.getElementById("donation-qr-image");
                    const caption = document.getElementById("donation-qr-caption");
                    if (img)
                        img.src = DEFAULT_DONATION_QR;
                    if (caption)
                        caption.textContent = "InstaPay QR";
                }

                setInterval( () => {
                    if (!hostTabUnlocked)
                        updateHostLockoutUi();
                }
                , 1000);

                // Boot sequence
                state.profiles = ensureHostAuthorProfile(state.profiles);
                if (state.latestAutoMatch && (SAMPLE_PROFILE_IDS.has(state.latestAutoMatch.userId) || SAMPLE_PROFILE_IDS.has(state.latestAutoMatch.partnerId))) {
                    state.latestAutoMatch = null;
                }
                saveState();
                renderAvatarPicker();
                initDonationQr();
                renderPublicSupporterShoutouts();
                bindOtherField("orientation-select", "orientation-other");
                bindOtherField("bracket-select", "bracket-other");
                bindOtherField("type-select", "type-other");
                bindOtherField("love-select", "love-other");
                bindOtherField("ldr-select", "ldr-other");
                setMode("pool");
                initOpeningGreeting();
                ensureHostAuthRecord().then( () => updateHostLockoutUi());
            }
            )();
        </script>
    </body>
</html>
<form id="suggestion-form">
  <textarea id="suggestion-input" maxlength="2000" placeholder="Share a suggestion..."></textarea>
  <button id="suggestion-submit" type="submit">Send</button>
  <p id="suggestion-status" role="status" aria-live="polite"></p>
</form>

<script type="module">
  import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

  const SUPABASE_URL = 'https://cupidboard.github.io/findyourmatch/'; // e.g. https://<project-ref>.supabase.co
  const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_XrgIU0nXKjnVsn2rDUDCYw_DZ1-xQx3';

  const supabase = createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);

  const form = document.getElementById('suggestion-form');
  const input = document.getElementById('suggestion-input');
  const button = document.getElementById('suggestion-submit');
  const status = document.getElementById('suggestion-status');

  form.addEventListener('submit', async (event) => {
    event.preventDefault();
    const message = input.value.trim();

    if (!message) {
      status.textContent = 'Please enter a suggestion first.';
      return;
    }

    button.disabled = true;
    status.textContent = 'Sending...';

    const { error } = await supabase
      .from('suggestions')
      .insert({ message });

    button.disabled = false;

    if (error) {
      status.textContent = `Could not send: ${error.message}`;
      return;
    }

    input.value = '';
    status.textContent = 'Thanks—your suggestion was sent.';
  });
</script>
<form id="suggestion-form">
  <label for="suggestion-message">Anonymous suggestion</label>
  <textarea
    id="suggestion-message"
    name="message"
    maxlength="1000"
    placeholder="Share a note or idea..."
    required
  ></textarea>
  <button id="suggestion-submit" type="submit">Send suggestion</button>
  <p id="suggestion-status" role="status" aria-live="polite"></p>
</form>
<script>
  const SUPABASE_SUGGESTIONS_URL =
    'https://vrrubvmaduzapxkiihoh.supabase.co/rest/v1/suggestions';
  const SUPABASE_PUBLISHABLE_KEY =
    'sb_publishable_XrgIU0nXKjnVsn2rDUDCYw_DZ1-xQx3';

  const form = document.getElementById('suggestion-form');
  const textarea = document.getElementById('suggestion-message');
  const button = document.getElementById('suggestion-submit');
  const statusEl = document.getElementById('suggestion-status');

  form?.addEventListener('submit', async (event) => {
    event.preventDefault();

    const message = textarea.value.trim();
    if (message.length < 1 || message.length > 1000) {
      statusEl.textContent = 'Please enter between 1 and 1000 characters.';
      return;
    }

    button.disabled = true;
    statusEl.textContent = 'Sending...';

    try {
      const response = await fetch(SUPABASE_SUGGESTIONS_URL, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          apikey: SUPABASE_PUBLISHABLE_KEY,
          Authorization: `Bearer ${SUPABASE_PUBLISHABLE_KEY}`,
          Prefer: 'return=minimal',
        },
        body: JSON.stringify({ message }),
      });

      if (response.status === 201) {
        form.reset();
        statusEl.textContent = 'Thanks! Your suggestion was sent.';
      } else {
        const details = await response.text();
        console.error('Supabase insert failed:', response.status, details);
        statusEl.textContent = 'Could not send right now. Please try again.';
      }
    } catch (err) {
      console.error('Network error submitting suggestion:', err);
      statusEl.textContent = 'Network error. Please check your connection.';
    } finally {
      button.disabled = false;
    }
  });
</script>
