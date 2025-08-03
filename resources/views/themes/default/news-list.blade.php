@extends('themes.default.common.master')
@section('title', $news_type->news_type)
@section('meta_keyword', $news_type->meta_keyword)
@section('meta_description', $news_type->meta_description)
@section('content')
<!-- section start -->
   <section class="uk-section-small">
      <div class="uk-container">
         <div class="uk-width-1-1 uk-margin-bottom">
            <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{ $news_type->news_type }}</p>
         </div>
         <!-- ad -->
         @php
            $position = 9;
         @endphp
         @if( advertisement($position) )
            <div class="uk-margin-small-top uk-margin-medium-bottom uk-text-center uk-advertisement">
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
      </div>
      <div class="uk-container">
         <div class="uk-grid">
            <div class="uk-width-2-3@m uk-margin-bottom">
               <div class="uk-breaking-news">
                  @if ($data->count() > 0)
                     <ul class="uk-grid uk-flex-middle" uk-grid>
                        @foreach ($data as $row)
                           @if($loop->first)
                              <li class="uk-width-1-1 uk-news">
                                 <!--<a href="{{ url(get_newstype($row->news_type)['uri'] . '/' . splitTimeStamp($row->created_at, $row->uri)) }}">-->
                                 <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                    <figure class="uk-media-350 uk-inline">
                                       <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_banner ? 'uploads/original/' . $row->news_banner : 'themes-assets/images/default.png') }}">-->
                                       <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_banner ? asset($row->news_banner) : 'themes-assets/images/default.png') }}">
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
                                    <span class="uk-badge uk-text-bold uk-margin-small-top">{{format_date($row->date)}}</span>
                                 @endif
                                 <div class="uk-margin-remove-bottom uk-margin-remove-top">
                                    <div class="breaking-news-dec">
                                       <p class="line-clamp uk-margin-remove">{!!$row->news_excerpt!!}</p>
                                    </div>
                                 </div>
                              </li>
                           @else
                              <li class="uk-width-1-1 uk-news uk-margin-remove">
                                 <div class="uk-item uk-panel uk-margin-remove-first-child uk-news-padding">
                                    <div class="uk-child-width-expand uk-grid" uk-grid>
                                       <div class=" uk-width-1-3 uk-width-1-4@m">
                                          <div>
                                             <figure class="uk-media-100 uk-position-relative">
                                                <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                                <!--<img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                                <img class="uk-image" alt="{{ $row->news_title }}" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail)  : 'themes-assets/images/default.png') }}">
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
                                          <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                       </div>
                                    </div>
                                 </div>
                              </li>
                           @endif
                        @endforeach
                     </ul>
                     {{$data->links('themes.default.common.pagination')}}
                  @else
                     <h4>No news found...</h4>
                  @endif
               </div>
            </div>
            @include('themes.default.common.single-sidebar-right', ['position' => $position])
         </div>
      </div>
   </section>
   <!-- section end -->
@endsection