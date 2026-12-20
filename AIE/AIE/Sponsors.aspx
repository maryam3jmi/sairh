<%@ Page Title="Summit Partners - SAIRH 2027" Language="C#" MasterPageFile="~/Public.Master" AutoEventWireup="true" CodeBehind="Sponsors.aspx.cs" Inherits="AIE.Sponsors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <section class="py-5 simpler-main-bg" aria-label="Partners Header">
        <div class="container text-center pt-4 pb-2">
            <h1 class="text-white font-weight-bold display-4 mb-3">
                Summit Partners
            </h1>
            <div style="width: 80px; height: 3px; background: linear-gradient(90deg, #38bdf8, #2563eb); margin: 0 auto; border-radius: 2px;"></div>
            
            <p class="text-secondary mx-auto mt-4" style="max-width: 850px; font-size: 1.2rem; line-height: 1.8;">
                The Summit aims to establish strategic alliances with national authorities, innovation hubs, academic institutions, and leading industry partners to ensure scientific excellence, regulatory alignment, and sustainable impact.
            </p>
        </div>
    </section>

    <!-- Partners Blocks -->
    <section class="py-5" aria-label="Partner Ecosystem">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    <div class="partner-block">
                        <h2 class="partner-block-title">National Authorities &amp; Government Partners</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/ruaa.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>RUAA</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/rdia.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Research, Development and Innovation Authority (RDIA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/dga.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Digital Government Authority (DGA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/aramco-digital.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Aramco Digital</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/moh-seha.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Virtual Health Hospital, Ministry of Health</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/nca.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Saudi National Cybersecurity Authority</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/saso.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Saudi Standards, Metrology and Quality Organization (SASO)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/sfda.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Saudi Food and Drug Authority (SFDA)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/nrrc.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Nuclear and Radiological Regulatory Commission (NRRC)</span></li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">National Innovation &amp; Technology Ecosystem</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/dtv.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Dhahran Techno Valley</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/kacst.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>King Abdulaziz City for Science and Technology (KACST)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/alsharqi.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>AlSharqi Chamber</span></li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">Academic &amp; Research Institutions</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/kfupm.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>King Fahd University of Petroleum and Minerals (KFUPM)</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/sdaia.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Saudi Data and AI Authority (SDAIA)</span></li>
                            <li><img class="wide" src="<%= ResolveUrl("~/Content/images/brand/iau-logo.svg") %>" alt="" width="400" height="200" loading="lazy" /><span>Imam Abdulrahman Bin Faisal University</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/quality-of-life.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Quality of Life Program</span></li>
                        </ul>
                        <ul class="sx-also">
                            <li>University Research Centers &amp; Colleges</li>
                            <li>Colleges of Computer Science</li>
                            <li>Colleges of Engineering</li>
                            <li>Colleges of Medical Sciences</li>
                            <li>Colleges of Medicine</li>
                        </ul>
                    </div>

                    <div class="partner-block">
                        <h2 class="partner-block-title">Industry &amp; Medical Technology Partners</h2>
                        <ul class="sx-logos">
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/ge.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>GE HealthCare</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/philips.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Philips Healthcare</span></li>
                            <li><img src="<%= ResolveUrl("~/Content/images/partners/siemens.webp") %>" alt="" width="400" height="200" loading="lazy" /><span>Siemens Healthineers</span></li>
                        </ul>
                        <ul class="sx-also">
                            <li>Medical Device &amp; Imaging Technology Companies</li>
                            <li>AI &amp; Digital Health Solution Providers</li>
                        </ul>
                    </div>

                    <!-- Role of Strategic Alliances -->
                    <div class="alliances-ribbon">
                        <h3 class="text-white font-weight-bold mb-2">Role of Strategic Alliances</h3>
                        <p class="text-secondary mb-4" style="font-size: 1.1rem;">These alliances will support the Summit through:</p>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-radioactive"></i></div>
                            <span>Scientific collaboration and content contribution.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-shield-check"></i></div>
                            <span>Policy and regulatory alignment.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-display"></i></div>
                            <span>Technology showcases and live demonstrations.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-rocket-takeoff"></i></div>
                            <span>Innovation and startup engagement.</span>
                        </div>

                        <div class="alliance-point-item">
                            <div class="alliance-point-icon"><i class="bi bi-award"></i></div>
                            <span>Research partnerships and future initiatives.</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
