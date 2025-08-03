@extends('themes.default.common.master')
@section('title', $data->news_title)
@section('news_excerpt', $data->news_excerpt)
@section('news_thumbnail', asset($data->news_thumbnail))
@section('seo_title', $data->seo_title)
@section('meta_keyword', $data->meta_keyword)
@section('meta_description', $data->meta_description)
@section('content')
<!-- section start -->
<section class="uk-section-small bg-white">
    <div class="uk-container">
      <!-- ad -->
      @php
         $position = 18;
      @endphp
      @if( advertisement($position) )
         <div class="uk-margin-medium-top uk-margin-medium-bottom uk-text-center uk-advertisement">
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
      <div class="uk-grid" uk-grid>
         <!-- left list -->
         <div class="uk-width-2-3@m">
            <!-- title -->
            <div class="uk-width-1-1 uk-margin-bottom">
                <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{ $type_title }}</p>
            </div>
            <div class="uk-margin-bottom">
               <h1 class="uk-h1 uk-text-bold uk-margin-remove">{{$data->news_title}}</h1>
            </div>
            <!-- end -->
            
            
            @if(Request::segment(2) !== 'photo-gallery')
                @if($data->news_banner)
                   <figure class="uk-feature-image uk-margin-bottom" uk-lightbox>
                      <!--<a href="{{ asset($data->news_banner ? 'uploads/original/' . $data->news_banner : 'themes-assets/images/default.png') }}" data-caption="{{$data->banner_caption}}">-->
                      <!--   <img src="{{ asset($data->news_banner ? 'uploads/original/' . $data->news_banner : 'themes-assets/images/default.png') }}" alt={{$data->news_title}}"">-->
                      <!--</a>-->
                      <a href="{{ asset($data->news_banner ? asset($data->news_banner) : 'themes-assets/images/default.png') }}" data-caption="{{$data->banner_caption}}">
                         <img src="{{ asset($data->news_banner ? asset($data->news_banner) : 'themes-assets/images/default.png') }}" alt={{$data->news_title}}"">
                      </a>
                      <figcaption>{{$data->banner_caption}}</figcaption>
                   </figure>
                @else
                   <figure class="uk-feature-image uk-margin-bottom" uk-lightbox>
                      <!--<a href="{{ asset($data->news_thumbnail ? 'uploads/original/' . $data->news_thumbnail : 'themes-assets/images/default.png') }}" data-caption="{{$data->thumbnail_caption}}">-->
                      <!--   <img src="{{ asset($data->news_thumbnail ? 'uploads/original/' . $data->news_thumbnail : 'themes-assets/images/default.png') }}" alt={{$data->news_title}}"">-->
                      <!--</a>-->
                      <a href="{{ asset($data->news_thumbnail ? asset($data->news_thumbnail) : 'themes-assets/images/default.png') }}" data-caption="{{$data->thumbnail_caption}}">
                         <img src="{{ asset($data->news_thumbnail ? asset($data->news_thumbnail) : 'themes-assets/images/default.png') }}" alt={{$data->news_title}}"">
                      </a>
                      <figcaption>{{$data->thumbnail_caption}}</figcaption>
                   </figure>
                @endif
                <div class="uk-border-bottom uk-border-top uk-margin-bottom uk-padding-small uk-padding-remove-left">
                   <div class="uk-child-width-expand@s uk-flex-middle uk-grid-collapse" uk-grid>
                      <div>
                         <span>By 
                            @if($data->author)
                                {{ucfirst($data->author)}}
                            @else
                                {{postbyuser($data->content_writer) == true ? postbyuser($data->content_writer)->name : '  '}}
                            @endif
                         </span>
                         <br>
                         <span> Published at : {{format_date_with_time($data->date)}} </span>
                      </div>
                      <div>
                         <!-- ShareThis BEGIN -->
                         <div class="sharethis-inline-share-buttons"></div>
                         <!-- ShareThis END -->
                      </div>
                   </div>
                </div>
                <h1 class="uk-h4 uk-text-bold uk-margin-bottom uk-margin-remove-top">{{ $data->sub_title }}</h1>
    
                <div class="uk-grid-small" uk-grid>
                   <div class="uk-width-expand@m">
                      <div class="uk-single-text">
                         {!!$data->news_content!!}
                      </div>
                   </div>
                </div>
            @endif
            
            
            <!--gallery section start-->
            @if(Request::segment(2) == 'photo-gallery')
                <div>
                    <!--<p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">Gallery Title</p>-->
                    <div class=" uk-grid-small uk-child-width-1-1 uk-child-width-1-2@m" uk-grid>
                        @foreach($data->multiimages as $row)
                            <div class="uk-news uk-margin-top">
                                <div class="uk-news-box bg-white">
                                    <figure class="uk-media-200 uk-feature-image uk-margin-bottom uk-inline" uk-lightbox>
                                        <a href="{{ $row->file_name ? asset($row->file_name) : 'https://demo5.ukesh.com/storage/photos/1/DSC01399.JPG'  }}" data-caption="{{$row->title}}">
                                            <img src="{{asset($row->file_name)}}" alt="{{$row->title}}">
                                        </a>
                                    </figure>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
            @endif
            <!--gallery section end-->
            
            
            @if( advertisement($position) )
               <div class="uk-margin-medium-top uk-margin-medium-bottom uk-text-center uk-advertisement">
                  @if(advertisement($position)->client_link)
                     <a href="{{advertisement($position)->client_link}}" target="_blank">
                        <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
                     </a>
                  @else
                     <img data-src="{{ asset( env('PUBLIC_PATH') . '/uploads/advertisement/' . advertisement($position)->add_image ) }}" alt="" width="1800" uk-img>
                  @endif
                  @php $position++ @endphp
               </div>
            @endif
            @if($data->tags->count() > 0)
               <div class="uk-margin-top uk-margin-bottom " uk-margin>
                  <span> Tags: </span>
                  @foreach ($data->tags as $row)
                     @if($row->status == 1)
                        <a href="{{route('filter.tags', $row->title)}}" class="uk-margin-small-right uk-tags">#{{deformat_tags($row->title)}}</a>
                     @endif
                  @endforeach
               </div>
            @endif
            <hr>
            
            
            <!-- comment -->
            <div class="uk-comment">
               <div class="uk-category-title uk-flex uk-flex-between uk-flex-middle uk-margin-bottom">
                  <div class="uk-width-1-1">
                     <h1 class="uk-h4 uk-text-bold uk-margin-remove">Comment</h1>
                  </div>
                  @if(get_news_active_comments($data->id)->count() > 0)
                     <div style="padding: 5px;width: 150px;">
                        <select name="comment-status" id="sortComments" class="uk-select uk-border-rounded">
                           <option value="{{$data->id}}-latest" selected>Latest</option>
                           <option value="{{$data->id}}-oldest">Oldest</option>
                        </select>
                     </div>
                  @endif
               </div>
               <div class="uk-margin-top uk-margin-bottom" id="commentList">
                  @component('components.comment_list')
                     @slot('comments',get_news_active_comments($data->id))
                  @endcomponent
               </div>
               <form id="commentForm">
                  <input type="hidden" name="news_id" value="{{$data->id}}">
                  <div class="uk-margin">
                     <label class="uk-form-label uk-text-bold" for="contact">Comment Here</label>
                     <div class="uk-flex uk-gap uk-margin-small-bottom">
                        <input type="text" class="uk-input uk-border-rounded uk-margin-small-right" name="first_name" placeholder="First Name" required>
                        <input type="text" class="uk-input uk-border-rounded" name="last_name" placeholder="Last Name" required>
                     </div>
                     <div class="uk-form-controls">
                        <textarea name="comment" placeholder="Write a comment" class="uk-textarea uk-border-rounded" rows="5" required></textarea>
                     </div>
                     <button type="submit" class="uk-button uk-button-primary uk-margin-top commentBtn">Submit Now</button>
                  </div>
               </form>
            </div>
            <!-- end -->
            
         </div>
         <!-- left list end -->
         <!-- sidebar -->
         @include('themes.default.common.single-sidebar-right',['position' => $position])
         @php $position++ @endphp
         <!-- sidebar end -->
      </div>
    </div>
   @if($related_news->count() > 1)
      <div class="uk-container uk-margin-top">
         <!-- related -->
         <div class="uk-related">
            <div class="uk-margin-bottom">
               <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">Related News </p>
            </div>
            <!--  -->
            <!--  -->
            <div class="uk-child-width-1-4@s uk-grid-small" uk-grid="">
               @foreach($related_news as $row)
                  <?php 
                  if($row->uri == $_uri){
                     continue;
                  } ?>
                  <!--  -->
                  <div>
                     <div class="uk-news ">
                        <div class="uk-news-box bg-white">
                           <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                              <figure class="uk-media-200 uk-position-relative ">
                                 <!--<img class="uk-image" alt="" src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}">-->
                                 <img class="uk-image" alt="" src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}">
                              </figure>
                           </a>
                           <div class="uk-news-box-body">
                              <div class="uk-panel ">
                                 <h1 class=" uk-h5  uk-text-bold  uk-margin-top">
                                    <a class="uk-margin-remove" href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">{{$row->news_title}}</a>
                                 </h1>
                              </div>
                           </div>
                        </div>
                     </div>
                  </div>
                  <!--  -->
               @endforeach
            </div>
            <!--  -->
            <!--  -->
         </div>
         <!-- end -->
      </div>
   @endif
</section>
<!-- section end -->
<script>
   $(document).ready(function() {
      $('#commentForm').on('submit', function(e) {
         e.preventDefault();
         var url = "{{route('front.comments.store')}}";
         var formData = new FormData(this);
         formData.append('_token', "{{csrf_token()}}");

         $.ajax({
               url: url,
               method: 'POST',
               data: formData,
               processData: false,  // Tell jQuery not to process the data
               contentType: false,  // Tell jQuery not to set contentType
               success: function(res) {
                  ajax_response(res);
                  $('#commentForm')[0].reset();
               },
               error: function(xhr, status, error) {
                  console.error("Error:", error);
               }
         });
      });
      $('#sortComments').change(function() {
         const value = $(this).val();
         const id = value.split('-')[0];
         const sortValue = value.split('-')[1];
         $.ajax({
               url: '/sort-comments/' + id,
               method: 'GET',
               data: { sort: sortValue },
               success: function(data) {
                  // Update the comment list with new data
                  console.log(data);
                  $('#commentList').html(data);
               },
               error: function(err) {
                  console.error('Error fetching comments:', err);
               }
         });
      });
   });

   
</script>
@endsection