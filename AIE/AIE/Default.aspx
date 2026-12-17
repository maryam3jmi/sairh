<%@ Page Title="Saudi AI Summit in Radiology and Health Innovation" Language="C#" MasterPageFile="~/Public.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AIE.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="<%= ResolveUrl("~/Content/css/hero-glass.css?v=20261220") %>" rel="stylesheet" type="text/css" />
    <link href="<%= ResolveUrl("~/Content/css/phone-demo.css?v=20261220") %>" rel="stylesheet" type="text/css" />
    <script src="<%= ResolveUrl("~/Content/js/hero-glass.js?v=20261220") %>" defer></script>
    <script src="<%= ResolveUrl("~/Content/js/phone-demo.js?v=20261220") %>" defer></script>
    <link href="<%= ResolveUrl("~/Content/css/hub.css?v=20261221") %>" rel="stylesheet" type="text/css" />
    <script src="<%= ResolveUrl("~/Content/js/hub.js?v=20261221") %>" defer></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero: light through fluted glass (Content/css/hero-glass.css, Content/js/hero-glass.js) -->
    <div class="gl-hero" id="glHero" role="region" aria-label="SAIRH 2027 introduction">
        <canvas class="gl-canvas" aria-hidden="true"></canvas>
        <div class="container gl-grid">
            <div class="gl-copy">
                <h1 class="gl-title">Saudi AI Summit <small>in Radiology and Health Innovation</small></h1>
                <ul class="gl-meta">
                    <li><i class="bi bi-calendar3" aria-hidden="true"></i><span>28 – 29 March 2027</span></li>
                    <li><i class="bi bi-geo-alt" aria-hidden="true"></i><span>Grand Hyatt Alkhobar</span></li>
                </ul>
                <div class="gl-cta">
                    <a href="#qr-section" class="gl-app"><i class="bi bi-phone" aria-hidden="true"></i><span><b>Get the app</b><small>Your pass, program and exhibition stamps</small></span></a>
                    <a href="Ceremony" class="gl-link">Program &amp; Tracks</a>
                </div>
            </div>
            <div class="gl-phone pd" id="pd" data-lang="en" data-base="<%= ResolveUrl("~/Content/images/phone/") %>" role="group" aria-label="Try the SAIRH app: tap the bottom bar">
                <div class="pd-stage">
                    <div class="pd-ground" aria-hidden="true"></div>
                    <div class="pd-float">
                        <div class="pd-body">
                            <div class="pd-front">
                                <div class="pd-screen">
                                    <img class="pd-img on" src="<%= ResolveUrl("~/Content/images/phone/en-home.webp") %>" alt="SAIRH app, Home screen" width="585" height="1266" decoding="async" draggable="false" />
                                    <div class="pd-count" aria-hidden="true"><b></b><b></b><b></b></div>
                                    <div class="pd-hits"></div>
                                    <div class="pd-ring" aria-hidden="true"></div>
                                    <div class="pd-note" role="status" aria-live="polite"><img src="<%= ResolveUrl("~/Content/images/phone/app-icon.svg") %>" alt="" /><div><p class="pd-nh"><b>SAIRH</b><span>now</span></p><p class="pd-nt"></p></div></div>
                                </div>
                                <span class="pd-glare" aria-hidden="true"></span>
                            </div>
                        </div>
                    </div>
                </div>
                <p class="pd-cap">Tap the screen. It is a demo.</p>
                <p class="pd-sr" role="status" aria-live="polite"></p>
            </div>
        </div>
        <div class="gl-bar">
            <div class="container gl-strip">
                <ul class="gl-tracks">
                    <li><a href="Ceremony#tracks-overview" data-light="a"><small>Track A</small><b>Artificial Intelligence, Digital Technology Transformation &amp; RadBix</b></a></li>
                    <li><a href="Ceremony#tracks-overview" data-light="b"><small>Track B</small><b>Advanced Clinical Radiology</b></a></li>
                    <li><a href="Ceremony#tracks-overview" data-light="c"><small>Track C</small><b>Education, Quality, Research &amp; Innovation</b></a></li>
                </ul>
                <div class="gl-clock" role="timer" aria-label="Countdown to Summit Opening">
                    <div class="gl-days"><b class="gl-n hero-countdown-num hero-countdown-days">--</b><small>days to opening</small></div>
                    <div class="gl-hms">
                        <div><b class="gl-n hero-countdown-num hero-countdown-hours">--</b><small>Hours</small></div><i aria-hidden="true">:</i>
                        <div><b class="gl-n hero-countdown-num hero-countdown-minutes">--</b><small>Minutes</small></div><i aria-hidden="true">:</i>
                        <div><b class="gl-n hero-countdown-num hero-countdown-seconds">--</b><small>Seconds</small></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="gl-sticky"><a href="#qr-section"><i class="bi bi-phone" aria-hidden="true"></i><b>Get the app</b></a></div>

    <!-- Royal vision (was slide 3 of the old hero slider) -->
    <section class="py-5" id="royal-vision" aria-label="Royal vision">
        <div class="container">
            <div class="royal-quote-wrapper">
                                        <div class="royal-portrait-frame">
                                            <img loading="lazy" decoding="async" src="<%= ResolveUrl("~/Content/images/mbs-portrait.jpg") %>" alt="صاحب السمو الملكي الأمير محمد بن سلمان بن عبدالعزيز آل سعود" class="royal-portrait-img" />
                                        </div>
                                        <div class="royal-content-col">
                                            <div class="royal-quote-box">
                                                <i class="bi bi-quote royal-quote-icon"></i>
                                                <blockquote class="royal-quote-text">
                                                    “I invite you all to work together in a spirit of cooperation to chart the future of Artificial Intelligence in a manner that serves all societies, prioritizes collaboration over competition, and focuses on trusted and responsible applications of AI for the service of humanity.”
                                                </blockquote>
                                            </div>
                                            <div class="royal-attribution">
                                                <h3 class="royal-author-name">
                                                    HRH Crown Prince Mohammed bin Salman
                                                </h3>
                                            </div>
                                        </div>
                                    </div>
        </div>
    </section>

    <!-- Live Summit Session Hub: Content/js/hub.js reads Content/data/agenda.json (built by tools/sync-agenda.mjs) -->
    <section id="dashboard-section" class="hub" aria-labelledby="hubTitle" data-lang="en"
             data-src="<%= ResolveUrl("~/Content/data/agenda.json?v=20261221") %>"
             data-photos="<%= ResolveUrl("~/Content/images/speakers/") %>" data-program="Ceremony">
        <div class="container">
            <div class="hub-head">
                <h2 class="hub-h" id="hubTitle">Live Summit Session Hub</h2>
                <p class="hub-lead">What is on now in each hall, what comes next, and the whole day at a glance. All times are Riyadh time.</p>
            </div>
            <div class="hub-body"></div>
            <p class="hub-fallback" hidden>The live schedule could not load. <a href="Ceremony">Open the full program</a>.</p>
            <noscript><p class="hub-fallback">The live schedule needs JavaScript. <a href="Ceremony">Open the full program</a>.</p><style>.hub .hub-body{min-height:0 !important}</style></noscript>
        </div>
    </section>

    <!-- Strategic Goals & Alignment with Saudi Vision 2030 (Vision 2030 5-Pillar Matrix) -->
    <section aria-label="Saudi Vision 2030 Aims" class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    Aims &amp; Alignment with Saudi Vision 2030
                </h2>
                <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            </div>

            <div class="vision-pillar-grid">
                <!-- Pillar 01 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">PILLAR 01</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-heart-pulse"></i></div>
                    </div>
                    <h3 class="pillar-title">AI-Driven Diagnostic Imaging</h3>
                    <p class="pillar-text">
                        Enhance healthcare innovation through AI-driven diagnostic imaging.
                    </p>
                </div>

                <!-- Pillar 02 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">PILLAR 02</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-gear"></i></div>
                    </div>
                    <h3 class="pillar-title">Workflow Transformation</h3>
                    <p class="pillar-text">
                        Support national digital transformation in radiology workflows.
                    </p>
                </div>

                <!-- Pillar 03 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">PILLAR 03</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-globe"></i></div>
                    </div>
                    <h3 class="pillar-title">Global Collaborations</h3>
                    <p class="pillar-text">
                        Strengthen global collaborations with leading radiology &amp; AI institutions.
                    </p>
                </div>

                <!-- Pillar 04 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">PILLAR 04</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-radioactive"></i></div>
                    </div>
                    <h3 class="pillar-title">Research &amp; AI Development</h3>
                    <p class="pillar-text">
                        Advance research, innovation, and AI development across healthcare.
                    </p>
                </div>

                <!-- Pillar 05 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">PILLAR 05</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-people"></i></div>
                    </div>
                    <h3 class="pillar-title">Future-Ready Workforce</h3>
                    <p class="pillar-text">
                        Build a future-ready workforce of radiologists, technologists, and data scientists.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- QR Code for Participation in the SAIRH -->
    <section id="qr-section" aria-label="QR Code Participation" class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    QR code for participation in the SAIRH
                </h2>
                <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            </div>

            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="qr-pass-container text-center">
                        <div class="qr-box-inner">
                            <svg viewBox="0 0 100 100" fill="#040816">
                                <rect x="5" y="5" width="25" height="25" fill="#040816" />
                                <rect x="9" y="9" width="17" height="17" fill="#ffffff" />
                                <rect x="13" y="13" width="9" height="9" fill="#040816" />
                                <rect x="70" y="5" width="25" height="25" fill="#040816" />
                                <rect x="74" y="9" width="17" height="17" fill="#ffffff" />
                                <rect x="78" y="13" width="9" height="9" fill="#040816" />
                                <rect x="5" y="70" width="25" height="25" fill="#040816" />
                                <rect x="9" y="74" width="17" height="17" fill="#ffffff" />
                                <rect x="13" y="78" width="9" height="9" fill="#040816" />
                                <rect x="35" y="10" width="8" height="8" fill="#040816" />
                                <rect x="48" y="10" width="14" height="8" fill="#040816" />
                                <rect x="35" y="25" width="14" height="8" fill="#040816" />
                                <rect x="10" y="35" width="8" height="14" fill="#040816" />
                                <rect x="25" y="40" width="14" height="14" fill="#040816" />
                                <rect x="45" y="35" width="12" height="12" fill="#040816" />
                                <rect x="65" y="35" width="10" height="8" fill="#040816" />
                                <rect x="82" y="35" width="8" height="14" fill="#040816" />
                                <rect x="35" y="55" width="18" height="8" fill="#040816" />
                                <rect x="60" y="50" width="15" height="15" fill="#040816" />
                                <rect x="80" y="55" width="10" height="10" fill="#040816" />
                                <rect x="35" y="70" width="10" height="20" fill="#040816" />
                                <rect x="52" y="72" width="18" height="10" fill="#040816" />
                                <rect x="75" y="75" width="15" height="15" fill="#040816" />
                            </svg>
                        </div>
                        <h4 class="text-white font-weight-bold mb-2">Scan to Participate &amp; Download SAIRH App</h4>
                        <p class="text-secondary mb-4 mx-auto" style="max-width: 540px; font-size: 1.05rem; line-height: 1.6;">
                            Download the official SAIRH app for instant delegate badge verification, live program schedule notifications, and interactive participation.
                        </p>
                        <div class="d-flex justify-content-center gap-3 flex-wrap">
                            <a href="https://apps.apple.com/us/app/annual-innovation-event/id6475714056" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                                <i class="bi bi-apple mr-1"></i> Apple App Store
                            </a>
                            <a href="https://play.google.com/store/apps/details?id=sa.edu.iau.annualinnovationevent" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                                <i class="bi bi-google-play mr-1"></i> Google Play
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Venue Location Showcase -->
    <section aria-label="Venue Location" class="py-5 mb-4">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    Venue Location
                </h2>
                <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            </div>

            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="venue-showcase-card">
                        <img src="<%= ResolveUrl("~/Content/images/Home-Image/Grand Hyatt Alkhobar logo.svg") %>"
                             class="d-block img-fluid mx-auto mb-4"
                             alt="Grand Hyatt Alkhobar">
                        <h3 class="text-white font-weight-bold mb-2">Grand Hyatt Alkhobar Hotel and Residences</h3>
                        <p class="text-secondary mb-4" style="font-size: 1.1rem;">
                            Al Olaya, Alkhobar, Eastern Province, Kingdom of Saudi Arabia
                        </p>
                        <a href="https://www.hyatt.com/en-US/hotel/saudi-arabia/grand-hyatt-al-khobar/dmmgh" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                            <i class="bi bi-box-arrow-up-right mr-1"></i> Visit Hotel Website
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
