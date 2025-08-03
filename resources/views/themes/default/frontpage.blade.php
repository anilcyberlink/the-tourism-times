@extends('themes.default.common.master')
@section('meta_keyword', $setting->meta_key)
@section('meta_description', $setting->meta_description)
@section('content') 
<!-- breaking section start -->
<section class="uk-section-xsmall bg-white">
   <div class="uk-container">
      <div class="uk-flex uk-flex-between uk-flex-bottom uk-hidden@m">
         <div><img src="{{ asset('themes-assets/images/clock.png')}}" alt=""><span class="english-date weather-text uk-margin-small-bottom "></span></div>
         <div class="weather-text"><img src="{{ asset('themes-assets/images/clear-sky.png')}}" alt="weather"> <span class="weather"></span>°C <span class="city-name"></span></div>
      </div>
      <!-- ad -->
      @php
         $position = 1;
      @endphp
      @if( advertisement($position) )
         <div class="uk-margin-bottom uk-text-center uk-advertisement">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}">
               </a>
            @else
               <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}">
            @endif
         </div>
         @endif
         @php $position++ @endphp
      <!--ad  -->
      <div class="uk-grid uk-top">
         <div class="uk-width-2-3@m uk-margin-medium-top">
            <div class="uk-breaking-news">
               <ul class="uk-grid uk-flex-middle" uk-grid>
                   <!---->
                  @foreach($headline_news as $row)
                     @if($loop->first)
                        <li class="uk-width-1-1 uk-news">
                           <!--<a href="{{ url(get_newstype($row->news_type)['uri'] . '/' . splitTimeStamp($row->created_at, $row->uri)) }}">-->
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <figure class="uk-media-350 uk-inline">
                                 <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                 <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ?  asset($row->news_thumbnail)  : 'themes-assets/images/default.png') }}">
                                 <div class="uk-position-top-left uk-overlay">
                                    <span class="uk-category bg-black uk-h5 uk-text-bold">{{get_newstype($row->news_type)->news_type}}</span>
                                 </div>
                              </figure>
                           </a>
                           <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h1">
                              <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                 {{ $row->news_title }}
                              </a>
                           </h1>
                           @if($row->date)
                              <span class="uk-badge uk-text-bold">{{format_date($row->date)}}</span>
                           @endif
                           <div class="uk-margin-remove-bottom uk-margin-remove-top">
                              <div class="breaking-news-dec line-clamp">
                                 <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                              </div>
                           </div>
                           <!--  -->
                        </li>
                     @endif
                  @endforeach
                  <!---->
                  <!---->
                  <li>
                     <div class="uk-grid-small uk-child-width-1-2@l uk-width-1-1@m uk-grid" uk-grid="">
                        @foreach($headline_news as $row)
                           @if($loop->iteration == 2)
                              <div class="uk-text-justify uk-news">
                                 <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                    <figure class="uk-media-200 uk-inline">
                                          <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                          <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ?  asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          <div class="uk-position-top-left uk-overlay">
                                             <span class="uk-category bg-black uk-h5 uk-text-bold">{{get_newstype($row->news_type)->news_type}}</span>
                                          </div>
                                    </figure>
                                 </a>
                                 @if($row->date)
                                    <span class="uk-badge uk-text-bold uk-margin-small-top">{{format_date($row->date)}}</span>
                                 @endif
                                 <h1 class="uk-text-bold uk-margin-remove-top uk-margin-small-bottom uk-h4">
                                    <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                    {{ $row->news_title }}</a>
                                 </h1>
                                 <div class=" uk-margin-remove-bottom uk-margin-remove-top ">
                                    <div class="breaking-news-dec line-clamp">
                                       <p class="line-clamp">{!!$row->news_excerpt!!}</p>
                                    </div>
                                 </div>
                              </div>
                           @endif
                           @if($loop->iteration == 3)
                              <div class="uk-text-justify uk-news">
                              <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                    <figure class="uk-media-200 uk-inline">
                                          <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                          <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          <div class="uk-position-top-left uk-overlay">
                                             <span class="uk-category bg-black uk-h5 uk-text-bold">{{get_newstype($row->news_type)->news_type}}</span>
                                          </div>
                                    </figure>
                                 </a>
                                 @if($row->date)
                                    <span class="uk-badge uk-text-bold uk-margin-small-top">{{format_date($row->date)}}</span>
                                 @endif
                                 <h1 class="uk-text-bold uk-margin-remove-top uk-margin-small-bottom uk-h4 ">
                                    <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                       {{ $row->news_title }}
                                    </a>
                                 </h1>
                                 <div class=" uk-margin-remove-bottom uk-margin-remove-top ">
                                    <div class="breaking-news-dec line-clamp">
                                       <p class="line-clamp">{!!$row->news_excerpt!!}</p>
                                    </div>
                                 </div>
                              </div>
                           @endif
                        @endforeach
                     </div>
                  </li>
                  <!---->
               </ul>
            </div>
         </div>
         <!--Sidebar-->
         <div class="uk-width-1-3@m uk-margin-medium-top">
            <div class="uk-sticky" uk-sticky="offset: 85; bottom: !.uk-top; media: 640;">
               <p class="uk-sidebar-heading">TRENDING STORIES</p>
               <ul class="uk-list uk-list-bg">
                  @foreach($trending_news as $row)
                     <li>
                        <div class="uk-grid uk-grid-small uk-news">
                           <div class="uk-width-1-3">
                              <figure class="uk-media-60 uk-position-relative">
                                 <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                    <!--<img class="uk-image" alt="{{$row->news_title}}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                    <img class="uk-image" alt="{{$row->news_title}}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                 </a>
                              </figure>
                           </div>
                           <div class="uk-width-expand uk-flex uk-flex-middle">
                              <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                 <h1 class="line-clamp uk-margin-remove uk-h6">{{$row->news_title}}</h1>
                              </a>
                           </div>
                        </div>
                     </li>
                  @endforeach
               </ul>
               <hr>
            </div>
         </div>
         <!---->
      </div>
      <!-- ad -->
      @if( advertisement($position) )
         <div class="uk-margin-bottom uk-text-center uk-advertisement">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
               </a>
            @else
               <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
            @endif
         </div>
      @endif
      @php $position++ @endphp
      <!--ad  -->
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!--  section end -->

<!-- latest news section start -->
<section class="uk-section-small uk-padding-remove-top">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">Latest News</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{route('news.latest')}}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-grid-expand uk-grid-column-small uk-grid-divider uk-grid-small uk-grid" uk-grid="">
          <!---->
         <div class="uk-width-1-2@m">
            <div class="uk-margin">
               <div class="uk-child-width-1-1 uk-grid-small uk-grid-divider uk-grid-match uk-grid uk-grid-stack" uk-grid="">
                  @foreach($latest_news as $row)
                  <!--  -->
                     @if($loop->iteration != 4)
                        <div class="uk-news">
                           <div class=" ">
                              <div class="uk-item uk-panel uk-margin-remove-first-child">
                                 <div class="uk-child-width-expand uk-grid" uk-grid="">
                                    <div class="uk-width-1-3">
                                       <div>
                                          <figure class="uk-media-100 uk-position-relative">
                                             <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                                <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                             </a>
                                          </figure>
                                       </div>
                                    </div>
                                    <div class="uk-margin-remove-first-child padding-left-small">
                                       <small class="text-primary" style="border-left: 2px solid var(--primary);padding-left: 5px;">{{get_newstype($row->news_type)->news_type}}</small>
                                       <h1 class="uk-h5 uk-text-bold uk-margin-remove">
                                          <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                       </h1>
                                       <small class="text-primary">{{format_date($row->date)}}</small>
                                       <div class="line-clamp">
                                          <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                       </div>
                                    </div>
                                 </div>
                              </div>
                           </div>
                        </div>
                     @endif
                  <!--  -->
                  @endforeach
               </div>
            </div>
         </div>
         <!---->
         <!---->
         <div class="uk-width-1-2@m">
            @foreach($latest_news as $row)
               @if($loop->iteration == 4)
                  <div class="uk-news">
                     <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                        <figure class="uk-media-250 uk-inline">
                              <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                              <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                              <div class="uk-position-top-left uk-overlay">
                                 <span class="uk-category bg-black uk-h5 uk-text-bold">{{get_newstype($row->news_type)->news_type}}</span>
                              </div>
                        </figure>
                     </a>
                     <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h4">
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                     </h1>
                     <span class="uk-badge uk-text-bold uk-margin-small-top">{{format_date($row->date)}}</span>
                     <div class="uk-margin-remove-bottom uk-margin-remove-top">
                        <div class="breaking-news-dec line-clamp">
                           <p class="line-clamp">{!!$row->news_excerpt!!}</p>
                        </div>
                     </div>
                     </a>
                  </div>
               @endif
            @endforeach
         </div>
         <!---->
      </div>
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!-- section end -->

<!--climbing section start -->
<section class="uk-section-small uk-padding-remove-top">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
         <div class="">
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(2)->news_type }}</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(2)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-child-width-1-3@m uk-grid-small uk-grid-divider" uk-grid>
          <!---->
         <div>
            <div class="">
               <ul class="uk-list uk-list-divider">
                  @foreach($climbing as $row)
                     @if($loop->iteration == 1)
                        <li class="uk-news">
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <figure class="uk-media-250">
                                <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                              </figure>
                              <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h5">{{$row->news_title}}</h1>
                              @if($row->date)
                                 <span class="uk-badge uk-text-bold">{{format_date($row->date)}}</span>
                              @endif
                              <div class="breaking-news-dec line-clamp">
                                 <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                              </div>
                           </a>
                        </li>
                     @endif
                  @endforeach
               </ul>
            </div>
         </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($climbing as $row)
                  @if($loop->iteration != 1 && $loop->iteration < 5)
                     <!---->
                     <li class="uk-news">
                        <div class="uk-child-width-expand uk-grid" uk-grid="">
                              <div class="uk-width-1-3">
                                 <div>
                                    <figure class="uk-media-80 uk-position-relative">
                                          <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                            <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                            <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          </a>
                                    </figure>
                                 </div>
                              </div>
                              <div class="uk-margin-remove-first-child padding-left-small">
                                 <h1 class="uk-h5 uk-text-bold uk-margin-remove line-clamp">
                                       <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                 </h1>
                                 @if($row->date)
                                    <small class="text-primary">{{format_date($row->date)}}</small>
                                 @endif
                                 <div class="line-clamp">
                                    <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                 </div>
                              </div>
                        </div>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
         <div>
            <div class="">
               <ul class="uk-list uk-list-divider">
                  @foreach($climbing as $row)
                     @if($loop->iteration >= 5)
                        <!---->
                        <li>
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <h1 class="uk-text-bold uk-margin-remove uk-h5">{{$row->news_title}}</h1>
                              @if($row->date)
                                 <span class="uk-badge uk-text-bold">{{format_date($row->date)}}</span>
                              @endif
                              <div class="breaking-news-dec line-clamp">
                                 <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                              </div>
                           </a>
                        </li>
                        <!---->
                     @endif
                  @endforeach
               </ul>
            </div>
         </div>
         <!---->
      </div>
   </div>
</section>
<!--  section end -->

<!-- visual stories section start -->
<section class="uk-section-small  bg-light">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle  uk-margin-bottom ">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove ">{{ get_newstype(8)->news_type }}</h1>
         </div>
         <div class=" uk-text-right  uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(8)->uri) }}" class="uk-h5 uk-text-bold  uk-margin-remove  uk-know-btn uk-text-white ">Know More</span></a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-width-1-1 uk-text-center">
         <div class="uk-video-home" uk-slideshow="animation: slide">
            <div class="uk-video-container">
                <div class="uk-grid-medium uk-grid " uk-grid>
                   <!---->
                  <div class="uk-width-large@m">
                     <div class="uk-margin-remove">
                        <div>
                           <ul class="uk-list uk-list-large uk-list-divider uk-margin-remove">
                              @foreach($videos as $row)  
                                 <!---->
                                 <li uk-slideshow-item="{{$loop->index}}">
                                    <div class="uk-grid uk-grid-small" uk-grid>
                                       <div class="uk-width-auto">
                                          <a href="#" class="uk-position-relative  uk-inline">
                                             <img class=" uk-border-rounded" src="https://i.ytimg.com/vi/{{$row->news_video}}/mqdefault.jpg" style="width: 180px; height:auto;">
                                             <div class="uk-position-cover   uk-border-rounded uk-overlay uk-overlay-primary">
                                                <span class="uk-margin-small-right uk-icon" uk-icon="icon: play; ratio: 1.5"></span>
                                             </div>
                                          </a>
                                       </div>
                                       <div class="uk-video-content uk-width-expand">
                                          <a href="#">
                                             <h4 class="uk-margin-remove uk-margin-small-top uk-h5 uk-text-bold  uk-text-left  line-clamp">{{$row->news_title}}</h4>
                                          </a>
                                          @if($row->date)
                                             <span class="uk-text-left uk-badge uk-display-block uk-margin-small-top">{{format_date($row->date)}}</span>
                                          @endif
                                       </div>
                                    </div>
                                 </li>
                                 <!---->
                              @endforeach
                           </ul>
                        </div>
                     </div>
                  </div>
                  <!---->
                  <!---->
                  <div class="uk-width-expand@m ">
                     <ul class="uk-slideshow-items uk-responsive-height uk-border-rounded" style="height: 420px">
                        @foreach($videos as $row)
                           <li class="uk-clearfix">
                              <div class="uk-video-slides"> <iframe class="no-lazy jch-lazyload uk-border-rounded" width="100%" height="370" data-src="https://www.youtube.com/embed/{{$row->news_video}}" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen uk-video="autoplay: false;" uk-responsive></iframe></div>
                           </li>
                        @endforeach
                     </ul>
                  </div>
                  <!---->
               </div>
            </div>
         </div>
      </div>
   </div>
</section>
<!-- section end -->

<!-- Travel & Leisure section start -->
<section class="uk-section-small uk-padding-remove-bottom uk-padding-remove-top">
   <div class="uk-container">
      <!-- ad -->
      @if( advertisement($position) )
         <div class="uk-margin-medium-top uk-text-center uk-advertisement">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
               </a>
            @else
               <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
            @endif
         </div>
      @endif
      @php $position++ @endphp
      <!--ad  -->
      <hr class="uk-margin-medium-top">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-top uk-margin-bottom">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(3)->news_type }}</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(3)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-child-width-1-3@m uk-grid-small uk-grid-divider" uk-grid>
        <!---->
        <div>
            <ul class="uk-list uk-list-divider">
               @foreach($travels as $row)
                  @if($loop->iteration == 1)
                     <li class="uk-news">
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <figure class="uk-media-250">
                                 <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                           </figure>
                           <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h5">{{$row->news_title}}</h1>
                           @if($row->date)
                              <span class="uk-badge uk-text-bold ">{{format_date($row->date)}}</span>
                           @endif
                           <div class="breaking-news-dec line-clamp">
                                 <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                           </div>
                        </a>
                     </li>
                  @endif
               @endforeach
            </ul>
        </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($travels as $row)
                  @if($loop->iteration != 1 && $loop->iteration < 5)
                     <!---->
                     <li class="uk-news">
                        <div class="uk-child-width-expand uk-grid" uk-grid="">
                           <div class="uk-width-1-3">
                              <div>
                                 <figure class="uk-media-80 uk-position-relative">
                                       <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                          <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                            <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                       </a>
                                 </figure>
                              </div>
                           </div>
                           <div class="uk-margin-remove-first-child padding-left-small">
                              <h1 class="uk-h5 uk-text-bold uk-margin-remove line-clamp">
                                    <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                              </h1>
                              @if($row->date)
                                 <small class="text-primary">{{format_date($row->date)}}</small>
                              @endif
                              <div class="line-clamp">
                                 <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                              </div>
                           </div>
                        </div>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($travels as $row)
                  @if($loop->iteration >= 5)
                     <!---->
                     <li>
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <h1 class="uk-text-bold uk-margin-remove uk-h5">{{$row->news_title}}</h1>
                           @if($row->date)
                              <span class="uk-badge uk-text-bold">{{format_date($row->date)}}</span>
                           @endif
                           <div class="breaking-news-dec line-clamp">
                              <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                           </div>
                        </a>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
      </div>
      <!-- ad -->
      @if( advertisement($position) )
         <div class="uk-margin-medium-top uk-text-center uk-advertisement">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
               </a>
            @else
               <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
            @endif
         </div>
      @endif
      @php $position++ @endphp
      <!--ad  -->
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!--  section end -->

<!-- Aviation section start -->
<section class="uk-section-small">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(4)->news_type }}</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(4)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
      <div class="uk-container">
         <div class="uk-grid uk-grid-small">
             <!---->
            <div class="uk-width-3-4@m">
               <div class="uk-grid-small uk-child-width-1-2@m uk-text-justify" uk-grid>
                  @foreach($aviations as $row)
                     <!---->
                     <div class="uk-text-justify uk-news">
                        <figure class="uk-media-200">
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                           </a>
                        </figure>
                        <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h4">
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              {{$row->news_title}}
                           </a>
                        </h1>
                        @if($row->date)
                           <span class="uk-badge uk-text-bold">{{format_date($row->date)}}</span>
                        @endif
                        <div class="uk-margin-remove-bottom uk-margin-remove-top">
                           <div class="breaking-news-dec line-clamp">
                              <p class="line-clamp">{!!$row->news_excerpt!!}</p>
                           </div>
                        </div>
                     </div>
                     <!---->
                  @endforeach
               </div>
            </div>
            <!---->
            <!---->
            <div class="uk-width-1-4@m uk-flex uk-flex-column uk-flex-middle uk-margin-small-top">
               <!-- ad -->
               @if( advertisement($position) )
                  <div class="uk-margin-small-bottom">
                     @if(advertisement($position)->client_link)
                        <a href="{{advertisement($position)->client_link}}" target="_blank">
                           <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                        </a>
                     @else
                        <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                     @endif
                  </div>
               @endif
               @php $position++ @endphp
               <!--ad  -->
               <!-- ad -->
               @if( advertisement($position) )
                  <div class="uk-margin-small-bottom">
                     @if(advertisement($position)->client_link)
                        <a href="{{advertisement($position)->client_link}}" target="_blank">
                           <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                        </a>
                     @else
                        <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                     @endif
                  </div>
               @endif
               @php $position++ @endphp
               <!--ad  -->
               <!-- ad -->
               @if( advertisement($position) )
                  <div class="uk-margin-small-bottom">
                     @if(advertisement($position)->client_link)
                        <a href="{{advertisement($position)->client_link}}" target="_blank">
                           <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                        </a>
                     @else
                        <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" class="uk-img">
                     @endif
                  </div>
               @endif
               @php $position++ @endphp
               <!--ad  -->
            </div>
            <!---->
         </div>
      </div>
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!-- section end -->

<!-- Environmnet section start -->
<section class="uk-section-small uk-padding-remove-top">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(5)->news_type }}</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(5)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-grid-expand uk-grid-column-small uk-grid-divider uk-grid-small uk-grid" uk-grid="">
          <!---->
         <div class="uk-width-1-2@m">
            <div class="uk-margin">
               <div class="uk-child-width-1-1 uk-grid-small uk-grid-divider uk-grid-match uk-grid uk-grid-stack" uk-grid="">
                  @foreach($environments as $row)
                     <!-- News Item 1 -->
                     @if($loop->iteration != 4)
                        <div class="uk-news">
                           <div class=" ">
                              <div class="uk-item uk-panel uk-margin-remove-first-child">
                                 <div class="uk-child-width-expand uk-grid" uk-grid="">
                                    <div class="uk-width-1-3">
                                       <div>
                                          <figure class="uk-media-100 uk-position-relative">
                                             <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                                <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                             </a>
                                          </figure>
                                       </div>
                                    </div>
                                    <div class="uk-margin-remove-first-child padding-left-small">
                                       <h1 class="uk-h5 uk-text-bold uk-margin-remove">
                                          <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                       </h1>
                                       @if($row->date)
                                          <span class="text-primary">{{format_date($row->date)}}</span>
                                       @endif
                                       <div class="line-clamp">
                                          <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                       </div>
                                    </div>
                                 </div>
                              </div>
                           </div>
                        </div>
                     @endif
                  @endforeach
               </div>
            </div>
         </div>
         <!---->
         <!---->
         <div class="uk-width-1-2@m">
            @foreach($environments as $row)
               @if($loop->iteration == 4)
                  <div class="uk-news">
                     <figure class="uk-media-250 uk-position-relative">
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                           <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                        </a>
                     </figure>
                     <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h4">
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                     </h1>
                     @if($row->date)
                        <span class="uk-badge uk-text-bold uk-margin-remove">{{format_date($row->date)}}</span>
                     @endif
                     <div class="uk-margin-remove-bottom uk-margin-remove-top">
                        <div class="breaking-news-dec line-clamp">
                           <p class="line-clamp">{!!$row->news_excerpt!!}</p>
                        </div>
                     </div>
                  </div>
               @endif
            @endforeach
         </div>
         <!---->
      </div>
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!-- section end -->

<!-- T3 Special section start -->
<section class="uk-section-small uk-padding-remove-bottom uk-padding-remove-top">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(6)->news_type }}</h1>
         </div>
         <div class="uk-text-right uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(6)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-child-width-1-3@m uk-grid-small uk-grid-divider" uk-grid>
          <!---->
         <div class="uk-news">
               <ul class="uk-list uk-list-divider">
                  @foreach($t_specials as $row)
                     @if($loop->iteration == 1)
                        <li>
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <figure class="uk-media-250">
                                 <!--<img class="uk-image"  alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                    <img class="uk-image"  alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                              </figure>
                              <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h5">{{$row->news_title}}</h1>
                              <span class="uk-badge uk-text-bold uk-margin-remove">{{format_date($row->date)}}</span>
                              <div class="breaking-news-dec line-clamp">
                                 <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                              </div>
                           </a>
                        </li>
                     @endif
                  @endforeach
               </ul>
         </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($t_specials as $row)
                  @if($loop->iteration != 1 && $loop->iteration < 5)
                     <!---->
                     <li class="uk-news">
                        <div class="uk-child-width-expand uk-grid" uk-grid="">
                              <div class="uk-width-1-3">
                                 <div>
                                    <figure class="uk-media-80 uk-position-relative">
                                          <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                             <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                            <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          </a>
                                    </figure>
                                 </div>
                              </div>
                              <div class="uk-margin-remove-first-child padding-left-small">
                                 <h1 class="uk-h5 uk-text-bold uk-margin-remove line-clamp">
                                       <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                 </h1>
                                 <small class="text-primary">{{format_date($row->date)}}</small>
                                 <div class="uk-content uk-panel uk-margin-remove line-clamp">
                                    <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                 </div>
                              </div>
                        </div>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($t_specials as $row)
                  @if( $loop->iteration >= 5)
                     <!---->
                     <li>
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <h1 class="uk-text-bold uk-h5 uk-margin-small-bottom">{{$row->news_title}}</h1>
                           <span class="uk-badge uk-text-bold uk-margin-remove">{{format_date($row->date)}}</span>
                           <div class="breaking-news-dec">
                              <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                           </div>
                        </a>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
      </div>
      <!-- ad -->
      @if( advertisement($position) )
         <div class="uk-margin-medium-top uk-text-center uk-advertisement">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
               </a>
            @else
               <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
            @endif
         </div>
      @endif
      @php $position++ @endphp
      <!--ad  -->
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!--  section end -->

<!--Science & Innovation section start -->
@if($sciences && $sciences->count() > 0)
   <section class="uk-section-small">
      <div class="uk-container">
         <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
            <div>
               <h1 class="uk-h3 uk-text-bold uk-margin-remove">{{ get_newstype(9)->news_type }}</h1>
            </div>
            <div class="uk-text-right uk-margin-small-right">
               <a href="{{ route('news.newstype',get_newstype(9)->uri) }}" class="uk-h5 uk-text-bold uk-margin-remove uk-know-btn uk-text-white">Know More</a>
            </div>
         </div>
      </div>
      <div class="uk-container" uk-height-match=".interview-height">
         <div class="uk-child-width-1-2@m uk-grid">
            <div class="uk-margin-top">
               @foreach($sciences as $row)
                  @if($loop->iteration == 1)
                     <div class="uk-news">
                        <div class="uk-inline-clip uk-border-rounded uk-toggle">
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <figure class="uk-media-300 uk-dark-overlay interview-height">
                                 <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                              </figure>
                           </a>
                           <div class="uk-position-bottom-left">
                              <div class="uk-panel uk-padding">
                                 <h1 class="uk-h4 uk-text-bold uk-margin-small-top uk-margin-remove-bottom">
                                    <a class="uk-margin-remove uk-text-white" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                 </h1>
                              </div>
                           </div>
                        </div>
                     </div>
                  @endif
               @endforeach
            </div>
            <div class="uk-margin-top">
               <div class="uk-child-width-1-1 uk-grid-small uk-grid-divider uk-grid-match uk-grid uk-grid-stack interview-height" uk-grid>
                  @foreach($sciences as $row)
                     @if($loop->iteration != 1)
                        <!-- News Item 1 -->
                        <div class="uk-news">
                           <div class=" ">
                              <div class="uk-item uk-panel uk-margin-remove-first-child">
                                 <div class="uk-child-width-expand uk-grid" uk-grid>
                                    <div class="uk-width-1-3">
                                       <figure class="uk-media-100 uk-position-relative">
                                          <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                             <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                            <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          </a>
                                       </figure>
                                    </div>
                                    <div class="uk-margin-remove-first-child padding-left-small">
                                       <h1 class="uk-h5 uk-text-bold uk-margin-remove">
                                          <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                       </h1>
                                       @if($row->date)
                                            <small class="text-primary">{{format_date($row->date)}}</small>
                                       @endif
                                       <p class="uk-content uk-panel uk-margin-remove-top uk-margin-small-bottom line-clamp">{!!$row->news_excerpt!!}</p>
                                       <!--<a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}" class="uk-text-primary">View Interview</a>-->
                                    </div>
                                 </div>
                              </div>
                           </div>
                        </div>
                        <!----------------->
                     @endif
                  @endforeach
               </div>
            </div>
         </div>
         <hr class="uk-margin-medium-top">
      </div>
   </section>
@endif
<!--  section end -->
<!-- Global section start -->
<section class="uk-section-small uk-padding-remove-top">
   <div class="uk-container">
      <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle  uk-margin-bottom ">
         <div>
            <h1 class="uk-h3 uk-text-bold uk-margin-remove ">{{ get_newstype(10)->news_type }}</h1>
         </div>
         <div class=" uk-text-right  uk-margin-small-right">
            <a href="{{ route('news.newstype',get_newstype(10)->uri) }}" class="uk-h5 uk-text-bold  uk-margin-remove  uk-know-btn uk-text-white ">Know More</span></a>
         </div>
      </div>
   </div>
   <div class="uk-container">
      <div class="uk-child-width-1-3@m uk-grid-small uk-grid-divider" uk-grid>
         <!---->
         <div class="uk-news">
            <ul class="uk-list uk-list-divider">
               @foreach($globals as $row)
                  @if($loop->iteration == 1)
                     <li>
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <figure class="uk-media-250">
                              <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                           </figure>
                           <h1 class="uk-text-bold  uk-margin-remove-bottom uk-margin-small-top uk-h5 ">{{$row->news_title}}</h1>
                           <span class="uk-badge uk-text-bold uk-margin-remove-bottom">{{format_date($row->date)}}</span>
                           <div class="breaking-news-dec">
                              <p class=" line-clamp uk-margin-remove ">{!!$row->news_excerpt!!}</p>
                           </div>
                        </a>
                     </li>
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($globals as $row)
                  @if($loop->iteration != 1 && $loop->iteration < 5)
                     <!---->
                     <li class="uk-news">
                        <div class="uk-child-width-expand uk-grid" uk-grid="">
                              <div class="uk-width-1-3">
                                 <div>
                                    <figure class="uk-media-80 uk-position-relative">
                                          <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                             <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                            <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                                          </a>
                                    </figure>
                                 </div>
                              </div>
                              <div class="uk-margin-remove-first-child padding-left-small">
                                 <h1 class="uk-h5 uk-text-bold uk-margin-remove line-clamp">
                                    <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                 </h1>
                                 <small class="text-primary">{{format_date($row->date)}}</small>
                                 <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                              </div>
                        </div>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
         <!---->
         <div>
            <ul class="uk-list uk-list-divider">
               @foreach($globals as $row)
                  @if($loop->iteration >= 5)
                     <!---->
                     <li>
                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                           <h1 class="uk-text-bold uk-margin-remove-bottom uk-h5 ">{{$row->news_title}}
                           </h1>
                           <span class="uk-badge uk-text-bold uk-margin-remove">{{format_date($row->date)}}</span>
                           <div class="breaking-news-dec">
                              <p class=" line-clamp uk-margin-remove ">{!!$row->news_excerpt!!}</p>
                           </div>
                        </a>
                     </li>
                     <!---->
                  @endif
               @endforeach
            </ul>
         </div>
         <!---->
      </div>
      <hr class="uk-margin-medium-top">
   </div>
</section>
<!--  section end -->
@endsection