    <%@ page import="com.sotc.in.astra.cmssecurity.seo.Seo" %>
    <%@ page import="com.sotc.in.astra.cmssecurity.seo.SeoDao" %>

    <%@ page buffer="none" session="false" trimDirectiveWhitespaces="true" %>
    <%@ taglib prefix="cms" uri="http://www.opencms.org/taglib/cms" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
    <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <fmt:setLocale value="${cms.locale}" />
    <c:set var="uri" value="${cms.requestContext.uri}" />

    <!DOCTYPE html>
    <html lang="en">
    <head>
<cms:include file="../common/head.jsp" />
<cms:enable-ade />
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
<meta name="description" content="Your description here">
<meta name="keywords" content="Bootstrap, Owl Carousel, Responsive">
<meta name="author" content="Your Name">
<title>Offers-details</title>
<cms:include file="../common/commonCssAndLibCss.jsp" />
<link rel="stylesheet" type="text/css" href="/css/offers/offers.css?version=0.01">
</head>

<body class="offer_page">

    <cms:include file="../common/gtmBody.jsp" />

    <div id="header">
        <cms:container name="header-section" type="full" maxElements="1" />
    </div>

    <div class="main">

        <!-- ================= Banner Section Start ================= -->
        <div class="banner_section">
            <cms:include file="offer-chailed-jsps/offer-details-banner.jsp" />
        </div>
        <!-- ================= Banner Section End ================= -->



        <!-- ================= Exclusive Holiday Offers Section Start ================= -->
        <section class="hsbc-offer-section py-5">
            <div class="SOTC_Container">
                <div class="row align-items-start">

                    <!-- LEFT SIDE -->
                    <div class="col-lg-8 col-md-7 col-12">
                        <h2 class="fw-bold sub_heading ">
                            Enjoy 35% OFF* on flights, hotels & holiday packages!
                        </h2>

                        <!-- What do you get -->
                        <div class="">
                            <h5 class="heading">What do you get?</h5>
                            <p class="sub_heading">
                                3 &amp; 6 M Additional Savings on EMI on 3-months and 6-months tenure + Instant Discount
                                (as per the details mentioned in the above table) on EMI transactions
                                (on 3, 6, 9 &amp; 12-months’ duration) using HSBC Credit Card EMI.
                            </p>
                        </div>

                        <!-- How do you get it -->
                        <div class="">
                            <h5 class="heading">How do you get it?</h5>
                            <ul class="sub_heading">
                                <li class="">To avail the offer, customer must enter E-Coupon as per the
                                    aforementioned
                                    table in the E-Coupon field.</li>
                                <li class="">Customer needs to pay using EMI options available on HSBC Credit Cards
                                    on
                                    MakeMyTrip.</li>
                                <li class="">The Offer is valid from 15 May – 25 May 2025 (between 0000 hrs to 2359
                                    hrs), both days included.</li>
                                <li class="">Valid for bookings made on MakeMyTrip website, Mobile site, Android
                                    &amp;
                                    iOS App.</li>
                                <li>The offer is valid for 1 booking per card per category throughout the offer period.
                                </li>
                            </ul>
                        </div>

                        <!-- What Else Do You Need to Know -->
                        <div class="">
                            <h5 class="heading">What Else Do You Need to Know?</h5>
                            <ul class="sub_heading">
                                <li class="">Offer is valid only on EMI bookings done using HSBC Credit Cards.</li>
                                <li class="">For Flights, instant discount is on booking amount (excluding
                                    convenience
                                    &amp; ancillaries).</li>
                                <li class="">For Hotels, discount is on hotel basic price (pre-tax).</li>
                                <li class="">For Holidays, discount is on base fare (excluding ancillaries,
                                    insurance,
                                    fees).</li>
                                <li class="">Offer is valid on select hotels only.</li>
                                <li class="">Offer not applicable on part payments or gift cards.</li>
                                <li class="">If multiple bank offers exist simultaneously, no two can be combined.
                                </li>
                                <li class="">Not applicable on HSBC Debit Cards / Internet Banking / Wallets /
                                    PayPal.
                                </li>
                                <li>Not applicable on HSBC Corporate &amp; Commercial cards.</li>
                            </ul>
                        </div>

                        <!-- Terms of the Offer -->
                        <div>
                            <h5 class="heading">Terms of the Offer:</h5>
                            <ul class="sub_heading">
                                <li class="">Offer NOT applicable on NR, Corporate &amp; Commercial cards.</li>
                                <li class="">If cashback not received within 3 months, cardholder may claim it.</li>
                                <li class="">Valid only on eligible BINs shared by banks; mismatch may void
                                    eligibility.
                                </li>
                                <li class="">MakeMyTrip may alter / modify / withdraw the offer any time without
                                    notice.
                                </li>
                                <li class="">Card related claims should be raised to the Bank directly.</li>
                                <li class="">MakeMyTrip is sole authority for interpretation of these terms.</li>
                                <li class="">MakeMyTrip not liable for loss / damage / force majeure events.</li>
                                <li class="">Entire liability under this offer shall not exceed the promotional
                                    discount
                                    amount.</li>
                                <li>Jurisdiction of disputes – courts at New Delhi only.</li>
                            </ul>
                        </div>
                    </div>

                    <!-- RIGHT SIDE: Offer Code Box -->
                    <div class="col-lg-4 col-md-5 col-12">
                        <div class="offer-box shadow-sm">
                            <div class="offer-code-heading">
                                <!-- You can replace this SVG with your PNG -->
                                <img src="/images/offers/Offers.svg" alt="Offer Icon">
                                <h6 class="fw-semibold sub_heading">Offer Code</h6>
                            </div>
                            <p class="text-muted small">
                                Copy below code and apply during checkout to redeem the offer
                            </p>
                            <div class="code-box">
                                <span id="offerCode" class="code-text fw-bold">FLIGHTDOM</span>
                                <button id="copyBtn" class="btn-copy">
                                    <img src="/images/offers/copy-icon.svg"
                                        alt="Clipboard Icon" width="16" height="16">
                                    <span class="btn-text">Copy</span>
                                </button>
                            </div>
                            <small id="copyMsg" class="text-success d-none mt-2">Code copied!</small>
                        </div>
                    </div>

                </div>
            </div>
        </section>
        <!-- ================= Exclusive Holiday Offers Section End ================= -->

        <!-- ================= Exclusive Holiday Offers Carousel Section Start ================= -->
        <div class="Exclusive_Holiday_Offers_Carousel_section">
            <cms:include file="offer-chailed-jsps/Exclusive-Holiday-Offers-carousal.jsp" />
        </div>
        <!-- ================= Exclusive Holiday Offers Carousel Section End ================= -->

        <!-- ================= FAQ Section Start ================= -->
        <div class="banner_section">
            <cms:include file="offer-chailed-jsps/FAQ.jsp" />
        </div>
        <!-- ================= FAQ Section End ================= -->
    </div>

    <div id="footer_section">
        <cms:container name="footer_section" type="full" maxElements="1" />
    </div>

    <cms:include file="../common/commonJsAndLibJs.jsp" />
    <script type="text/javascript" src="/js/offers/offers.js?version=0.01"></script>
    <script type="text/javascript" src="/js/holiday/holiday-home.js?version=1.0"></script>
</body>

</html>