<!DOCTYPE html>
<html>
<head>
   <title>@yield('title') {{$setting->site_name}}</title>
   <meta charset="utf-8">
   <meta name="keywords" content="@yield('meta_keyword') - The Tourism Times">
   <meta name="description" content="@yield('meta_description') -The Tourism Times">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <meta name="theme-color" content="#1cb2d8">

   <link rel="stylesheet" href="{{ asset('themes-assets/css/app.css')}}" />
   <link rel="icon" href="{{ asset('themes-assets/images/logo-mobile.png')}}">
   <!--<script type='text/javascript' src='https://platform-api.sharethis.com/js/sharethis.js#property=5c3d97e8f8e3630010a0e3dd&product=inline-share-buttons' async='async'></script>-->
    <script type='text/javascript' src='https://platform-api.sharethis.com/js/sharethis.js#property=6878d1a3bc8a74001956c4fe&product=sop' async='async'></script>
    
   <script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>
   
   <meta property="og:title" content="@yield('title')">
   <meta property="og:description" content="@yield('news_excerpt')">
   @if (trim($__env->yieldContent('news_thumbnail')))
      <meta property="og:image" content="@yield('news_thumbnail')" />
   @else
      <meta property="og:image" content="{{asset('/themes-assets')}}/images/logo.png" />
   @endif
   <meta property="og:url" content="@yield('meta_keyword')" />
   <meta property="og:description" content="@yield('meta_description') " />
   {{-- <meta property="og:site_name" content="thetourismtimes.com" /> --}}
   <meta property="og:image:width" content="1000" />
      <meta property="og:image:height" content="600" />
   <!--  -->

    <!-- <meta name="twitter:card" content="summary_large_image" />
   <meta name="twitter:site" content="" /> -->
</head>
<body>
   @include('themes.default.common.ajax_response')
   <header id="header" class="bg-white">
      <!-- start offcanvas menu -->
      <div id="offcanvas-reveal" uk-offcanvas=" overlay: true;">
         <div class="uk-offcanvas-bar uk-offcanvas-bar-white uk-padding-remove  uk-box-shadow-medium ">
            <div class="uk-margin-remove uk-position-relative uk-dark">
               <button class="uk-offcanvas-close uk-close-small " type="button" uk-close></button>
               <a class="uk-navbar-item uk-background-white uk-padding-small" href="{{url('/')}}" style="border-bottom:1px solid #bababa;">

                  <img src="{{ asset('themes-assets/images/logo.png')}}" alt="Logo" class="uk-logo-light" width="125">
               </a>
            </div>
            <nav>
               @if($mobile_menu->count() > 0)
                  <ul class="uk-navsidebar  uk-nav-parent-icon uk-nav-left" uk-nav="multiple: false">
                     <li><a href="{{url('/')}}">HOME</a></li>
                     <!--<li>-->
                     <!--   <a href="{{route('news.latest')}}">Latest News</a>-->
                     <!--</li>-->
                     @foreach($mobile_menu as $row)
                        <li>
                           <a href="{{ route('news.newstype',$row->uri) }}">{{ $row->news_type }}</a>
                        </li>
                     @endforeach
                  </ul>
               @endif
            </nav>
            <!-- social icon -->
            <div class="  uk-margin-small-top uk-hidden@m">
               <div class="uk-padding-small uk-text-center">
                  <a href="{{$setting->facebook_link}}" class="uk-icon-button uk-margin-small-right uk-text-white" uk-icon="icon: facebook; ratio: 0.9;" style="background: var(--primary)!important"></a>
                  <a href="{{$setting->twitter_link}}" class="uk-icon-button uk-margin-small-right uk-text-white" uk-icon="icon: twitter; ratio: 0.8;" style="background: var(--primary)!important"></a>
                  <a href="{{$setting->youtube_link}}" class="uk-icon-button uk-margin-small-right  uk-text-white" uk-icon="icon: youtube; ratio: 0.8;" style="background: var(--primary)!important"></a>
                  <a href="{{$setting->google_link}}" class="uk-icon-button  uk-text-white" uk-icon="icon: google; ratio: 0.8;" style="background: var(--primary)!important"></a>
               </div>
            </div>
            <!-- end social icon -->
         </div>
      </div>
      <!-- end offcanvas menu -->
      <!-- mobile top menu -->
      <div class="uk-header-mobile uk-hidden@m uk-box-shadow-small bg-primary ">
         <div class="uk-border-bottom" uk-sticky="" show-on-up="" animation="uk-animation-slide-top" cls-active="uk-navbar-sticky" sel-target=".uk-navbar-container" class="uk-sticky">
            <div class="uk-navbar-container">
               <nav uk-navbar="" class="uk-navbar" style="height:80px; border-bottom:1px solid #b3b3b3 !important;">
                  <div class="uk-navbar-left">
                     <a class="uk-navbar-toggle" uk-toggle="target: #offcanvas-reveal">
                        <div uk-navbar-toggle-icon="" class="uk-icon uk-navbar-toggle-icon"></div>
                     </a>
                  </div>

                  <div class="uk-navbar-center">
                     <a href="{{url('/')}}" class="uk-navbar-item uk-logo ">
                        <img src="{{ asset('themes-assets/images/logo.png')}}" alt="Logo" class="uk-logo-light" width="125">
                     </a>
                  </div>
                  <div class="uk-navbar-right">
                     <a class="uk-search-toggle uk-text-primary uk-margin-right" href="#modal-center" uk-toggle uk-search-icon></a>

                     <div id="modal-center" class="uk-flex-top" uk-modal>
                        <div class="uk-modal-dialog uk-modal-body uk-margin-auto-vertical">

                           <button class="uk-modal-close-default" type="button" uk-close></button>

                           <form class="uk-search uk-search-navbar">
                              <span uk-search-icon></span>
                              <input class="uk-search-input" type="search" placeholder="Search" aria-label="Search" id="search">
                           </form>
                        </div>
                     </div>
                  </div>
               </nav>
            </div>
         </div>
      </div>
      <!-- end mobile top menu -->
      <!-- top logo section -->
      <div class="header-top   uk-visible@m uk-header-overlay">
         <div class=" bg-primary ">
            <div class="uk-container uk-flex uk-flex-between uk-flex-middle uk-text-white">
               <div class="uk-h5 uk-margin-remove uk-text-white">THE TOURISM TIMES</div>
               <div class="uk-text-right uk-padding-small" style="padding:9px;">

                  <a href="{{$setting->facebook_link}}" class="uk-icon-button uk-icon-nav  uk-margin-small-right bg-white uk-text-primary" uk-icon="icon: facebook; ratio: 0.9;"></a>
                  <a href="{{$setting->twitter_link}}" class="uk-icon-button uk-icon-nav uk-margin-small-right bg-white uk-text-primary" uk-icon="icon: twitter; ratio: 0.8;"></a>
                  <a href="{{$setting->youtube_link}}" class="uk-icon-button uk-icon-nav uk-margin-small-right bg-white uk-text-primary" uk-icon="icon: youtube; ratio: 0.8;"></a>
                  <a href="{{$setting->google_link}}" class="uk-icon-button  uk-icon-nav bg-white uk-text-primary" uk-icon="icon: google; ratio: 0.8;"></a>
               </div>
            </div>
         </div>
         <div class="uk-container uk-text-center uk-margin-top">
            <div class="uk-flex uk-flex-between uk-flex-bottom">
                <div><img src="{{ asset('themes-assets/images/clock.png')}}" alt=""><span class="english-date weather-text uk-margin-small-bottom "></span></div>
                <div>
                    <a href="{{url('/')}}">
                        <img src="{{ asset('themes-assets/images/logo.png')}}" alt="" style="height:150px;">
                    </a>
                </div>
                <div class="weather-text"><img src="{{ asset('themes-assets/images/clear-sky.png')}}" alt="weather"> <span class="weather"></span>°C <span class="city-name"></span></div>
            </div>
         </div>
      </div>
      <!-- end top logo section -->
      <!-- start main menu -->
      <div class="uk-h-sticky uk-visible@m" style="z-index: 1000 !important;" uk-sticky="top: 200; animation:uk-animation-fade uk-animation-slow uk-transform-origin-bottom-center">
         <div class="uk-navbar-container uk-inner-navigation navbar-container uk-position-relative ">
            <div class="uk-container">
               <nav class="" uk-navbar>
                  <div class="uk-navbar-left">
                     @if($navigations->count() > 0)
                        <ul class="uk-navbar-nav uk-position-relative">
                           <li>
                              <a href="{{url('/')}}" class="{{\Route::currentRouteName() == 'home' ? 'uk-active' : ''}}">Home</a>
                           </li>
                           <!--<li>-->
                           <!--   <a href="{{route('news.latest')}}" class="{{\Route::currentRouteName() == 'news.latest' ? 'uk-active' : ''}}">Latest News</a>-->
                           <!--</li>-->
                           @foreach($navigations as $row)
                              @if($loop->iteration < 7)
                                 <li>
                                    <a href="{{ route('news.newstype',$row->uri) }}" class="{{Request::segment(2) == $row->uri ? 'uk-active' : ''}}">{{ $row->news_type }}</a>
                                 </li>
                              @endif
                           @endforeach
                           @if($navigations->count() >= 7)
                              <li>
                                 <a href="#">More<span class="" uk-icon="icon: chevron-down; ratio: .75;"></span></a>
                                 <div class="uk-navbar-dropdown">
                                    <ul class="uk-nav uk-navbar-dropdown-nav">
                                       @foreach($navigations as $row)
                                          @if($loop->iteration >= 7)
                                             <li>
                                                <a href="{{ route('news.newstype',$row->uri) }}" class="{{Request::segment(2) == $row->uri ? 'uk-active' : ''}}">{{ $row->news_type }}</a>
                                             </li>
                                          @endif
                                       @endforeach
                                    </ul>
                                 </div>
                              </li>
                           @endif
                        </ul>
                     @endif
                  </div>
                  <div class="uk-navbar-right uk-margin-remove-right">
                     <form action="{{route('page.content_search')}}" method="get" class="uk-search uk-search-default">
                        <input class="uk-search-input " id="search1" name="content_search" type="search" placeholder="Search...." aria-label="Search">
                        <span class="uk-search-icon-flip " uk-search-icon></span>
                     </form>
                  </div>
               </nav>
            </div>
         </div>
         <!-- end main menu -->
   </header>
   <!-- /header -->

   <main>