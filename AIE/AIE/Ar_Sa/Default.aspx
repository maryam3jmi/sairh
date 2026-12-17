<%@ Page Title="القمة السعودية للذكاء الاصطناعي في الاشعة والابتكار الصحي" Language="C#" MasterPageFile="~/Ar_Sa/PublicAr.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AIE.Ar_Sa.Default" %>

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
    <div class="gl-hero" id="glHero" role="region" aria-label="مقدمة SAIRH 2027">
        <canvas class="gl-canvas" aria-hidden="true"></canvas>
        <div class="container gl-grid">
            <div class="gl-copy">
                <h1 class="gl-title">القمة السعودية للذكاء الاصطناعي <small>في الأشعة والابتكار الصحي</small></h1>
                <ul class="gl-meta">
                    <li><i class="bi bi-calendar3" aria-hidden="true"></i><span>28 – 29 مارس 2027</span></li>
                    <li><i class="bi bi-geo-alt" aria-hidden="true"></i><span>جراند حياة الخبر</span></li>
                </ul>
                <div class="gl-cta">
                    <a href="#qr-section" class="gl-app"><i class="bi bi-phone" aria-hidden="true"></i><span><b>حمّل التطبيق</b><small>بطاقتك وبرنامجك وأختام المعرض</small></span></a>
                    <a href="Ceremony" class="gl-link">البرنامج والمسارات</a>
                </div>
            </div>
            <div class="gl-phone pd" id="pd" data-lang="ar" data-base="<%= ResolveUrl("~/Content/images/phone/") %>" role="group" aria-label="جرّب التطبيق: المس الشريط السفلي">
                <div class="pd-stage">
                    <div class="pd-ground" aria-hidden="true"></div>
                    <div class="pd-float">
                        <div class="pd-body">
                            <div class="pd-front">
                                <div class="pd-screen">
                                    <img class="pd-img on" src="<%= ResolveUrl("~/Content/images/phone/ar-home.webp") %>" alt="تطبيق SAIRH، شاشة الرئيسية" width="585" height="1266" decoding="async" draggable="false" />
                                    <div class="pd-count" aria-hidden="true"><b></b><b></b><b></b></div>
                                    <div class="pd-hits"></div>
                                    <div class="pd-ring" aria-hidden="true"></div>
                                    <div class="pd-note" role="status" aria-live="polite"><img src="<%= ResolveUrl("~/Content/images/phone/app-icon.svg") %>" alt="" /><div><p class="pd-nh"><b>SAIRH</b><span>الآن</span></p><p class="pd-nt"></p></div></div>
                                </div>
                                <span class="pd-glare" aria-hidden="true"></span>
                            </div>
                        </div>
                    </div>
                </div>
                <p class="pd-cap">المس الشاشة. إنها نسخة تجريبية.</p>
                <p class="pd-sr" role="status" aria-live="polite"></p>
            </div>
        </div>
        <div class="gl-bar">
            <div class="container gl-strip">
                <ul class="gl-tracks">
                    <li><a href="Ceremony#tracks-overview" data-light="a"><small>المسار أ</small><b>الذكاء الاصطناعي، والتحول الرقمي التكنولوجي، وRadBix</b></a></li>
                    <li><a href="Ceremony#tracks-overview" data-light="b"><small>المسار ب</small><b>الأشعة السريرية المتقدمة</b></a></li>
                    <li><a href="Ceremony#tracks-overview" data-light="c"><small>المسار ج</small><b>التعليم والجودة والبحث والابتكار</b></a></li>
                </ul>
                <div class="gl-clock" role="timer" aria-label="العد التنازلي لافتتاح القمة">
                    <div class="gl-days"><b class="gl-n hero-countdown-num hero-countdown-days">--</b><small>يومًا على الافتتاح</small></div>
                    <div class="gl-hms">
                        <div><b class="gl-n hero-countdown-num hero-countdown-hours">--</b><small>ساعات</small></div><i aria-hidden="true">:</i>
                        <div><b class="gl-n hero-countdown-num hero-countdown-minutes">--</b><small>دقائق</small></div><i aria-hidden="true">:</i>
                        <div><b class="gl-n hero-countdown-num hero-countdown-seconds">--</b><small>ثوانٍ</small></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="gl-sticky"><a href="#qr-section"><i class="bi bi-phone" aria-hidden="true"></i><b>حمّل التطبيق</b></a></div>

    <!-- Royal vision (was slide 3 of the old hero slider) -->
    <section class="py-5" id="royal-vision" aria-label="الرؤية الملكية">
        <div class="container">
            <div class="royal-quote-wrapper">
                                        <div class="royal-portrait-frame">
                                            <img loading="lazy" decoding="async" src="<%= ResolveUrl("~/Content/images/mbs-portrait.jpg") %>" alt="صاحب السمو الملكي الأمير محمد بن سلمان بن عبدالعزيز آل سعود" class="royal-portrait-img" />
                                        </div>
                                        <div class="royal-content-col">
                                            <div class="royal-quote-box">
                                                <i class="bi bi-quote royal-quote-icon"></i>
                                                <blockquote class="royal-quote-text royal-quote-text-ar">
                                                    «أدعوكم جميعًا للعمل بروح التعاون لنرسم معًا مستقبل الذكاء الاصطناعي بما يخدم المجتمعات كافة، ويقدم المشاركة على التنافس، ويركز على سبل الاستخدام الموثوق والمسؤول للذكاء الاصطناعي وتطبيقاته، خدمةً للبشرية»
                                                </blockquote>
                                            </div>
                                            <div class="royal-attribution">
                                                <h3 class="royal-author-name">
                                                    صاحب السمو الملكي الأمير محمد بن سلمان بن عبدالعزيز آل سعود <span class="royal-blessing">- حفظه الله -</span>
                                                </h3>
                                                <div class="royal-author-title">
                                                    <i class="bi bi-patch-check-fill ml-1"></i>
                                                    <span>ولي العهد رئيس مجلس الوزراء</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
        </div>
    </section>

    <!-- Live Summit Session Hub: Content/js/hub.js reads Content/data/agenda.json (built by tools/sync-agenda.mjs) -->
    <section id="dashboard-section" class="hub" aria-labelledby="hubTitle" data-lang="ar"
             data-src="<%= ResolveUrl("~/Content/data/agenda.json?v=20261221") %>"
             data-photos="<%= ResolveUrl("~/Content/images/speakers/") %>" data-program="Ceremony">
        <div class="container">
            <div class="hub-head">
                <h2 class="hub-h" id="hubTitle">لوحة المتابعة الحية للمؤتمر</h2>
                <p class="hub-lead">ما يجري الآن في كل قاعة، وما يليه، واليوم كاملًا في نظرة واحدة. جميع الأوقات بتوقيت الرياض.</p>
            </div>
            <div class="hub-body"></div>
            <p class="hub-fallback" hidden>تعذّر تحميل الجدول المباشر. <a href="Ceremony">افتح البرنامج الكامل</a>.</p>
            <noscript><p class="hub-fallback">الجدول المباشر يحتاج إلى JavaScript. <a href="Ceremony">افتح البرنامج الكامل</a>.</p><style>.hub .hub-body{min-height:0 !important}</style></noscript>
        </div>
    </section>

    <!-- الأهداف والمواءمة مع رؤية السعودية 2030 (Vision 2030 5-Pillar Matrix) -->
    <section aria-label="Strategic Goals" class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    الأهداف والمواءمة مع رؤية السعودية 2030
                </h2>
                <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            </div>

            <div class="vision-pillar-grid">
                <!-- الركيزة 01 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">الركيزة 01</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-heart-pulse"></i></div>
                    </div>
                    <h3 class="pillar-title">التصوير التشخيصي بالذكاء الاصطناعي</h3>
                    <p class="pillar-text">
                        تعزيز الابتكار في الرعاية الصحية من خلال التصوير التشخيصي المدعوم بالذكاء الاصطناعي.
                    </p>
                </div>

                <!-- الركيزة 02 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">الركيزة 02</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-gear"></i></div>
                    </div>
                    <h3 class="pillar-title">التحول الرقمي لأقسام الأشعة</h3>
                    <p class="pillar-text">
                        دعم التحول الرقمي الوطني في سير عمل أقسام الأشعة.
                    </p>
                </div>

                <!-- الركيزة 03 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">الركيزة 03</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-globe"></i></div>
                    </div>
                    <h3 class="pillar-title">التعاون العالمي الرائد</h3>
                    <p class="pillar-text">
                        توطيد التعاون العالمي مع المؤسسات الرائدة في مجالي الأشعة والذكاء الاصطناعي.
                    </p>
                </div>

                <!-- الركيزة 04 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">الركيزة 04</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-radioactive"></i></div>
                    </div>
                    <h3 class="pillar-title">البحث والابتكار الصحي</h3>
                    <p class="pillar-text">
                        دفع عجلة البحث والابتكار وتطوير الذكاء الاصطناعي في قطاع الرعاية الصحية.
                    </p>
                </div>

                <!-- الركيزة 05 -->
                <div class="vision-pillar-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="pillar-number">الركيزة 05</span>
                        <div class="pillar-icon-box mb-0"><i class="bi bi-people"></i></div>
                    </div>
                    <h3 class="pillar-title">بناء الكوادر الوطنية</h3>
                    <p class="pillar-text">
                        بناء كوادر مؤهلة ومستعدة للمستقبل تضم أطباء أشعة، وفنيين، وعلماء بيانات.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- رمز الإستجابة السريعة للمشاركة في القمة -->
    <section id="qr-section" aria-label="QR Code" class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    رمز الإستجابة السريعة للمشاركة في القمة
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
                        <h4 class="text-white font-weight-bold mb-2">امسح الرمز للمشاركة وتنزيل تطبيق SAIRH</h4>
                        <p class="text-secondary mb-4 mx-auto" style="max-width: 540px; font-size: 1.05rem; line-height: 1.7;">
                            قم بتنزيل تطبيق الفعالية الرسمي للاطلاع على جدول الجلسات، وتصاريح الحضور، والمشاركة التفاعلية في كافة مسارات القمة.
                        </p>
                        <div class="d-flex justify-content-center gap-3 flex-wrap">
                            <a href="https://apps.apple.com/us/app/annual-innovation-event/id6475714056" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                                <i class="bi bi-apple ml-1"></i> متجر آبل App Store
                            </a>
                            <a href="https://play.google.com/store/apps/details?id=sa.edu.iau.annualinnovationevent" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                                <i class="bi bi-google-play ml-1"></i> متجر جوجل Google Play
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- موقع الفعالية -->
    <section aria-label="موقع الفعالية" class="py-5 mb-4">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="text-white font-weight-bold display-5 mb-3">
                    موقع الفعالية
                </h2>
                <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            </div>

            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="venue-showcase-card">
                        <img src="<%= ResolveUrl("~/Content/images/Home-Image/Grand Hyatt Alkhobar logo.svg") %>"
                             class="d-block img-fluid mx-auto mb-4"
                             alt="جراند حياة الخبر">
                        <h3 class="text-white font-weight-bold mb-2">فندق ومساكن جراند حياة الخبر</h3>
                        <p class="text-secondary mb-4" style="font-size: 1.15rem;">
                            حي العليا، الخبر، المنطقة الشرقية، المملكة العربية السعودية
                        </p>
                        <a href="https://www.hyatt.com/ar-AE/hotel/saudi-arabia/grand-hyatt-al-khobar/dmmgh" target="_blank" class="btn btn-outline-info rounded-pill px-4 py-2">
                            <i class="bi bi-box-arrow-up-right ml-1"></i> زيارة موقع الفندق
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
