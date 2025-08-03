@extends('themes.default.common.master')
@section('content')
<!-- section start -->
   <section class="uk-section-small">
      <div class="uk-container">
         <div class="uk-margin-medium-top uk-margin-medium-bottom uk-text-center uk-advertisement">
            <img data-src="{{ asset('themes-assets/images/news/ad.jpg')}}" alt="" width="1800" uk-img>
         </div>
      </div>
      <div class="uk-container">
         <div class="uk-width-1-1 uk-margin-bottom">
            <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{$tag_title ?? $content_search}}</p>
         </div>
         @if($data->count() > 0 )
            <p>Sorted by most relevant, search for "{{ucfirst($content_search)}}"</p>
         @endif
            <div class="uk-margin-bottom">
               <div class="uk-breaking-news">
                  @if($data->count() > 0 )
                     <ul class="uk-grid uk-flex-middle" uk-grid>
                        @foreach($data as $row)
                           <li class="uk-width-1-1 uk-news uk-margin-remove">
                              <div class="uk-item uk-panel uk-margin-remove-first-child uk-news-padding">
                                 <div class="uk-child-width-expand uk-grid" uk-grid>
                                    <div class=" uk-width-1-3 uk-width-1-5@m">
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
                                       <small class="text-primary">{{$row->date}}</small>
                                       <p class="uk-content uk-panel uk-margin-remove line-clamp">{!!$row->news_excerpt!!}</p>
                                    </div>
                                 </div>
                              </div>
                           </li>
                        @endforeach
                     </ul>
                     {{$data->appends(['content_search' => $content_search])->links('themes.default.common.pagination')}}
                  @else
                     <p>No result found...</p>
                  @endif
               </div>
            </div>
      </div>
   </section>
<!-- section end -->
@endsection