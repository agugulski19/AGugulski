events <- list(
  list(year = 1848, title = "Treaty of Guadalupe Hidalgo", desc = "Ends the Mexican-American War; new borders drawn, incorporating large Mexican territories into the US.", era = "early", admin = ""),
  list(year = 1892, title = "Ellis Island Opens", desc = "Major immigration processing center opens in New York Harbor, handling millions of European immigrants.", era = "early", admin = ""),
  list(year = 1924, title = "National Origins Quota Act", desc = "Sets immigration quotas at 2% per nationality based on the 1890 census, heavily favoring Northern Europeans and limiting Asian immigration.", era = "early", admin = ""),
  list(year = 1942, title = "Bracero Program", desc = "WWII labor shortage prompts large-scale recruitment of Mexican workers; workers face poor conditions and low wages.", era = "mid", admin = "FDR / Truman"),
  list(year = 1947, title = "Mendez v. Westminster", desc = "Federal court rules that segregating Mexican-American children in California public schools is unconstitutional.", era = "mid", admin = "Truman"),
  list(year = 1954, title = "Operation Wetback", desc = "Mass deportation program targets undocumented Mexican immigrants; over 1 million people removed.", era = "mid", admin = "Eisenhower"),
  list(year = 1962, title = "UFW Co-Founded", desc = "Dolores Huerta and César Chávez co-found the National Farm Workers Association (later UFW), advocating for farmworker rights.", era = "mid", admin = "Kennedy"),
  list(year = 1965, title = "Immigration & Nationality Act", desc = "Landmark law eliminates the racially-based national origins quota system, prioritizing family reunification and skilled workers. Also year of the Delano Grape Strike.", era = "mid", admin = "LBJ"),
  list(year = 1968, title = "LA School Walkouts (Blowouts)", desc = "Chicano students in East Los Angeles walk out of high schools to protest unequal education, a landmark moment in the Chicano Movement.", era = "mid", admin = "LBJ"),
  list(year = 1986, title = "IRCA — Immigration Reform & Control Act", desc = "Reagan-era law punishes employers who hire undocumented workers, increases border control, and grants amnesty to ~3 million undocumented immigrants.", era = "late", admin = "Reagan (1981–1989)"),
  list(year = 1990, title = "Immigration Act of 1990", desc = "Pro-immigration reform under H.W. Bush increases the number of immigrants allowed, establishes family-based immigration visas, and creates the diversity visa lottery.", era = "late", admin = "H.W. Bush (1989–1993)"),
  list(year = 1994, title = "Operation Gatekeeper", desc = "Clinton administration launches major border enforcement operation in San Diego, pushing migration to more dangerous desert routes.", era = "late", admin = "Clinton (1993–2001)"),
  list(year = 1996, title = "IIRIRA — Illegal Immigration Reform & Immigrant Responsibility Act", desc = "Increases border patrol, adds restrictions, and bars undocumented people from re-entry: 3 years if present 6–12 months unlawfully; 10 years if over 1 year.", era = "late", admin = "Clinton (1993–2001)"),
  list(year = 2001, title = "9/11 & Immigration Freeze", desc = "September 11 attacks put a hold on immigration policy; counterterrorism becomes the central lens for immigration enforcement.", era = "modern", admin = "W. Bush (2001–2009)"),
  list(year = 2002, title = "Department of Homeland Security Created", desc = "DHS absorbs immigration functions into 3 agencies: CBP (border), CIS (citizenship services), and ICE (interior enforcement — can operate anywhere).", era = "modern", admin = "W. Bush (2001–2009)"),
  list(year = 2012, title = "DACA — Deferred Action for Childhood Arrivals", desc = "Obama executive action protects 'Dreamers' (childhood arrivals) from deportation. Obama's presidency also saw record deportations overall.", era = "modern", admin = "Obama (2009–2017)"),
  list(year = 2014, title = "DAPA — Deferred Action for Parents (BLOCKED)", desc = "Would have granted deferred action to undocumented parents of citizens/permanent residents since 2010. Blocked by courts. Also year of a massive migrant surge from the Northern Triangle.", era = "modern", admin = "Obama (2009–2017)"),
  list(year = 2018, title = "Zero Tolerance & Family Separation Policy", desc = "Most restrictive modern policy: all arriving migrants including asylum seekers prosecuted. Families separated at border (lasted ~6 weeks). Trump also attempted to end DACA, build border wall, and end chain migration.", era = "modern", admin = "Trump (2017–2021)")
)

era_colors <- list(
  early  = list(bg = "#1a1a2e", accent = "#e94560", label = "Early Era"),
  mid    = list(bg = "#16213e", accent = "#f5a623", label = "Civil Rights Era"),
  late   = list(bg = "#0f3460", accent = "#53d8fb", label = "Reform Era"),
  modern = list(bg = "#1a1a2e", accent = "#a8ff78", label = "Modern Era")
)

make_card <- function(ev) {
  colors <- era_colors[[ev$era]]
  accent <- colors$accent
  
  admin_html <- if (nchar(ev$admin) > 0)
    sprintf('<span class="admin-badge" style="border-color:%s;color:%s">%s</span>', accent, accent, ev$admin)
  else ""
  
  sprintf('
    <div class="event-card" data-era="%s">
      <div class="year-bubble" style="background:%s;box-shadow:0 0 18px %s88">%s</div>
      <div class="card-body" style="border-left:3px solid %s">
        <div class="card-header">
          <h3 class="event-title">%s</h3>
          %s
        </div>
        <p class="event-desc">%s</p>
      </div>
    </div>',
    ev$era, accent, accent, ev$year,
    accent,
    ev$title,
    admin_html,
    ev$desc
  )
}

cards_html <- paste(sapply(events, make_card), collapse = "\n")

html_content <- sprintf('<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>U.S. Immigration Policy Timeline</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=IBM+Plex+Mono:wght@400;500&family=IBM+Plex+Sans:wght@300;400;500&display=swap" rel="stylesheet">
  <style>
    :root {
      --bg: #0d0d1a;
      --surface: #12122a;
      --text: #e8e8f0;
      --muted: #7b7b9a;
      --line: #2a2a4a;
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: "IBM Plex Sans", sans-serif;
      min-height: 100vh;
      overflow-x: hidden;
    }

    /* Starfield background */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background-image:
        radial-gradient(1px 1px at 10%% 20%%, #ffffff22 0%%, transparent 100%%),
        radial-gradient(1px 1px at 30%% 60%%, #ffffff18 0%%, transparent 100%%),
        radial-gradient(1px 1px at 70%% 10%%, #ffffff20 0%%, transparent 100%%),
        radial-gradient(1px 1px at 85%% 75%%, #ffffff15 0%%, transparent 100%%),
        radial-gradient(1px 1px at 50%% 90%%, #ffffff1a 0%%, transparent 100%%);
      pointer-events: none;
      z-index: 0;
    }

    header {
      text-align: center;
      padding: 5rem 2rem 3rem;
      position: relative;
      z-index: 1;
    }

    header .eyebrow {
      font-family: "IBM Plex Mono", monospace;
      font-size: 0.75rem;
      letter-spacing: 0.3em;
      text-transform: uppercase;
      color: var(--muted);
      margin-bottom: 1rem;
    }

    header h1 {
      font-family: "Playfair Display", serif;
      font-size: clamp(2.2rem, 5vw, 4rem);
      font-weight: 900;
      line-height: 1.1;
      background: linear-gradient(135deg, #e94560, #f5a623, #53d8fb, #a8ff78);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    header p.subtitle {
      margin-top: 1rem;
      color: var(--muted);
      font-size: 0.95rem;
      font-weight: 300;
      max-width: 500px;
      margin-left: auto;
      margin-right: auto;
      line-height: 1.6;
    }

    /* Era filter buttons */
    .era-filters {
      display: flex;
      justify-content: center;
      gap: 0.75rem;
      flex-wrap: wrap;
      padding: 0 2rem 2.5rem;
      position: relative;
      z-index: 1;
    }

    .era-btn {
      font-family: "IBM Plex Mono", monospace;
      font-size: 0.7rem;
      letter-spacing: 0.15em;
      text-transform: uppercase;
      padding: 0.4rem 1rem;
      border-radius: 2px;
      border: 1px solid var(--line);
      background: transparent;
      color: var(--muted);
      cursor: pointer;
      transition: all 0.2s;
    }

    .era-btn:hover, .era-btn.active {
      color: var(--text);
      border-color: currentColor;
    }

    .era-btn[data-era="all"].active   { color: #ffffff; border-color: #ffffff; }
    .era-btn[data-era="early"].active  { color: #e94560; border-color: #e94560; }
    .era-btn[data-era="mid"].active    { color: #f5a623; border-color: #f5a623; }
    .era-btn[data-era="late"].active   { color: #53d8fb; border-color: #53d8fb; }
    .era-btn[data-era="modern"].active { color: #a8ff78; border-color: #a8ff78; }

    /* Timeline container */
    .timeline {
      position: relative;
      max-width: 820px;
      margin: 0 auto;
      padding: 0 2rem 6rem;
      z-index: 1;
    }

    /* Vertical line */
    .timeline::before {
      content: "";
      position: absolute;
      left: calc(2rem + 28px);
      top: 0;
      bottom: 0;
      width: 1px;
      background: linear-gradient(to bottom, transparent, var(--line) 5%%, var(--line) 95%%, transparent);
    }

    /* Individual event card */
    .event-card {
      display: flex;
      gap: 1.5rem;
      margin-bottom: 2.5rem;
      align-items: flex-start;
      animation: fadeUp 0.5s ease both;
      transition: opacity 0.3s, transform 0.3s;
    }

    .event-card.hidden {
      display: none;
    }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(16px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .year-bubble {
      flex-shrink: 0;
      width: 56px;
      height: 56px;
      border-radius: 4px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: "IBM Plex Mono", monospace;
      font-size: 0.65rem;
      font-weight: 500;
      color: #0d0d1a;
      line-height: 1.2;
      text-align: center;
      position: relative;
      z-index: 1;
    }

    .card-body {
      flex: 1;
      background: var(--surface);
      padding: 1.2rem 1.4rem;
      border-radius: 0 4px 4px 0;
      border-top: none;
      border-right: none;
      border-bottom: none;
      transition: transform 0.2s;
    }

    .event-card:hover .card-body {
      transform: translateX(4px);
    }

    .card-header {
      display: flex;
      flex-wrap: wrap;
      align-items: baseline;
      gap: 0.6rem;
      margin-bottom: 0.5rem;
    }

    .event-title {
      font-family: "Playfair Display", serif;
      font-size: 1.05rem;
      font-weight: 700;
      color: var(--text);
      line-height: 1.3;
    }

    .admin-badge {
      font-family: "IBM Plex Mono", monospace;
      font-size: 0.62rem;
      letter-spacing: 0.05em;
      padding: 0.15rem 0.5rem;
      border-radius: 2px;
      border: 1px solid;
      white-space: nowrap;
      flex-shrink: 0;
    }

    .event-desc {
      font-size: 0.88rem;
      color: #a0a0c0;
      line-height: 1.65;
      font-weight: 300;
    }

    /* Responsive */
    @media (max-width: 500px) {
      .timeline::before { left: calc(2rem + 22px); }
      .year-bubble { width: 44px; height: 44px; font-size: 0.58rem; }
      .event-title { font-size: 0.95rem; }
    }
  </style>
</head>
<body>

<header>
  <p class="eyebrow">Historical Reference</p>
  <h1>U.S. Immigration<br>Policy Timeline</h1>
  <p class="subtitle">From the Treaty of Guadalupe Hidalgo to the modern era — key laws, court cases, and political turning points.</p>
</header>

<div class="era-filters">
  <button class="era-btn active" data-era="all">All Events</button>
  <button class="era-btn" data-era="early">Early Era</button>
  <button class="era-btn" data-era="mid">Civil Rights Era</button>
  <button class="era-btn" data-era="late">Reform Era</button>
  <button class="era-btn" data-era="modern">Modern Era</button>
</div>

<div class="timeline" id="timeline">
%s
</div>

<script>
  const buttons = document.querySelectorAll(".era-btn");
  const cards   = document.querySelectorAll(".event-card");

  buttons.forEach(btn => {
    btn.addEventListener("click", () => {
      buttons.forEach(b => b.classList.remove("active"));
      btn.classList.add("active");
      const era = btn.dataset.era;
      cards.forEach(card => {
        if (era === "all" || card.dataset.era === era) {
          card.classList.remove("hidden");
        } else {
          card.classList.add("hidden");
        }
      });
    });
  });
</script>

</body>
</html>', cards_html)

out_path <- "/Users/aniagugulski/Downloads/immigration_timeline.html"
writeLines(html_content, out_path)
cat("✅ Written to:", out_path, "\n")
