<div class="uk-width-1-3@m ">
   <div class="uk-sticky" uk-sticky="offset: 85; bottom: !.uk-container; media: 640;" offset: 85; bottom: !.uk-container; media: 640;>
      <p class="uk-sidebar-heading">TRENDING STORIES</p>
      <ul class="uk-list uk-list-bg">
         @foreach($trending_news as $row)
            @if($loop->iteration == 5)
            @else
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
            @endif
         @endforeach
      </ul>
      <hr>
      <!-- ad -->
      @if( advertisement($position) )
         <div class="uk-margin-small-bottom uk-flex uk-flex-center">
            @if(advertisement($position)->client_link)
               <a href="{{advertisement($position)->client_link}}" target="_blank">
                  <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" class="uk-img">
               </a>
            @else
               <img src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" class="uk-img">
            @endif
         </div>
      @endif
      @php $position++ @endphp
      <!--ad  -->
   </div>
</div>