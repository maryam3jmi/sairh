<%@ Page Title="الرعاة - القمة السعودية للذكاء الاصطناعي في الأشعة" Language="C#" MasterPageFile="~/Ar_Sa/PublicAr.Master" AutoEventWireup="true" CodeBehind="Sponsors.aspx.cs" Inherits="AIE.Ar_Sa.Sponsors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <section class="py-5 simpler-main-bg" aria-label="الرعاة">
        <div class="container text-center pt-4 pb-2">
            <h1 class="text-white font-weight-bold display-4 mb-3">
                الرعاة
            </h1>
            <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            
            <p class="text-secondary mx-auto mt-4" style="max-width: 850px; font-size: 1.2rem; line-height: 1.8;">
                تقدم رعاية القمة السعودية للذكاء الاصطناعي في الاشعة والابتكار الصحي للمنظمات فرصة فريدة لعرض التزامها بالابتكار والتعليم وتطوير المجتمع. من خلال التوافق مع هذا الحدث، يمكن للرعاة تعزيز رؤيتهم وسمعتهم في المنطقة.
            </p>
        </div>
    </section>

    <!-- Partners Blocks -->
    <section class="py-5" aria-label="منظومة الشركاء">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    <div class="partner-block">
                        <h2 class="partner-block-title">السلطات الوطنية والشركاء الحكوميون</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/ruaa.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>رعى الطبية</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/rdia.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>هيئة البحث والتطوير والابتكار (RDIA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/dga.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>هيئة الحكومة الرقمية (DGA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/aramco-digital.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>أرامكو الرقمية</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/moh-seha.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>مستشفى الصحة الافتراضي، وزارة الصحة</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/nca.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>الهيئة الوطنية للأمن السيبراني</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/saso.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>الهيئة السعودية للمواصفات والمقاييس والجودة (SASO)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/sfda.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>الهيئة العامة للغذاء والدواء (SFDA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/nrrc.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>هيئة الرقابة النووية والإشعاعية (NRRC)</span></li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">المنظومة الوطنية للابتكار والتكنولوجيا</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/dtv.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>وادي الظهران للتقنية</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/kacst.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>مدينة الملك عبدالعزيز للعلوم والتقنية (KACST)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/alsharqi.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>غرفة الشرقية</span></li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">المؤسسات الأكاديمية والبحثية</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/kfupm.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>جامعة الملك فهد للبترول والمعادن (KFUPM)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/sdaia.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>الهيئة السعودية للبيانات والذكاء الاصطناعي (سدايا)</span></li>
                            <li><img class="wide" src="<%= ResolveUrl("~/Content/images/brand/iau-logo.svg") %>" alt="" width="400" height="200" loading="lazy" /><span>جامعة الإمام عبدالرحمن بن فيصل</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/quality-of-life.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>برنامج جودة الحياة</span></li>
                        </ul>
                        <ul class="sx-also">
                            <li>المراكز البحثية والكليات الجامعية</li>
                            <li>كليات علوم الحاسب</li>
                            <li>كليات الهندسة</li>
                            <li>كليات العلوم الطبية</li>
                            <li>كليات الطب</li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">الشركاء في قطاعي الصناعة والتكنولوجيا الطبية</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/ge.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>جي إي للرعاية الصحية (GE HealthCare)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/philips.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>فيليبس للرعاية الصحية (Philips)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/siemens.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>سيمنز هيلثينيرز (Siemens Healthineers)</span></li>
                        </ul>
                        <ul class="sx-also">
                            <li>شركات الأجهزة الطبية وتقنيات التصوير</li>
                            <li>مزودو حلول الذكاء الاصطناعي والصحة الرقمية</li>
                        </ul>
                    </div>

                    <!-- دور التحالفات الاستراتيجية -->
                    <div class="alliances-ribbon">
                        <h3 class="text-white font-weight-bold mb-2">دور التحالفات الاستراتيجية</h3>
                        <p class="text-secondary mb-4" style="font-size: 1.15rem;">ستدعم هذه التحالفات القمة من خلال:</p>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-radioactive"></i></div>
                            <span>التعاون العلمي والمساهمة في المحتوى.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-shield-check"></i></div>
                            <span>مواءمة السياسات والأطر التنظيمية.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-display"></i></div>
                            <span>عروض تقنية وتوضيحات عملية مباشرة.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-rocket-takeoff"></i></div>
                            <span>الابتكار وإشراك الشركات الناشئة.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-award"></i></div>
                            <span>الشراكات البحثية والمبادرات المستقبلية.</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
