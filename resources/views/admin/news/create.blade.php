@extends('admin.master')
@section('title', 'Post')

@section('breadcrumb')
@endsection

@section('content')
<!-- Begin: Content -->
  <section id="content">
    <!-- begin: .tray-center -->
    @php
      $newstype = get_newstype_by_uri(Request::segment(3));
    @endphp
    <div class="col-lg-9">
      <h3 style="text-left"> Add News &nbsp;
        <a class="" href="{{ route('news.list', Request::segment(3)) }}">List</a>
      </h3>
      <form class="form-horizontal" action="{{ route('news.store', Request::segment(3)) }}" method="post" enctype="multipart/form-data">
        {{ csrf_field() }}
        <div class="panel-group accordion" id="accordion">
          <div class="_form-group panel bs-component">
            <input type="text" class="form-control" name="news_title" placeholder="News Title (Required*)" value="{{ old('news_title') }}" required/>
          </div>
          <div class="_form-group panel">
              <input type="text" class="form-control" name="sub_title" placeholder="Sub Title" value="{{ old('sub_title') }}" />
            </div>
          @if($newstype->template != 'news-video' && $newstype->template != 'news-gallery')
            
          
            <div class="_form-group panel">
              <div class="panel">
                <div class="panel-heading">
                  News Brief
                </div>
                <div class="panel-body pn of-h">
                  <textarea class="form-control" name="news_excerpt" rows="3">{{ old('news_excerpt') }}</textarea>
                </div>
              </div>
            </div>
          @endif
          <!--  -->
        </div>

        <!--  -->
        @if($newstype->template != 'news-video' && $newstype->template != 'news-gallery')
          <div class="panel-group accordion" id="accordion">
            <div class="panel">
              <div class="panel-heading">
                <a class="accordion-toggle accordion-icon link-unstyled" data-toggle="collapse" data-parent="#accordion"
                  href="#accord1" aria-expanded="true">
                  News Content
                </a>
              </div>
              <div id="accord1" class="panel-collapse collapse in" name="news_content" aria-expanded="true">
                <div class="panel-body">
                  <textarea class="testEditor" name="news_content" style="width: 100%;"
                    rows="30">{{ old('news_content') }}</textarea>
                </div>
              </div>
            </div>
          </div>
        @endif
        <!--  -->
        @if($newstype->template != 'news-list' && $newstype->template != 'news-gallery')
          <div class="panel-group accordion" id="accordion">
            <div class="panel">
              <div class="panel-heading">
                <a class="accordion-toggle accordion-icon link-unstyled" data-toggle="collapse" data-parent="#accordion"
                  href="#accord_1" aria-expanded="true">
                  News Youtube Video ID
                </a>
              </div>
              <div id="accord_1" class="panel-collapse collapse in" aria-expanded="true">
                <!-- &nbsp;  <input type="checkbox" name="video_status" value="1" /> Hide from detail -->
                <div class="panel-body">
                  <input type="text" name="news_video" class="form-control" value="{{ old('news_video') }}" />
                </div>
              </div>
            </div>
          </div>
        @endif
        <!--  -->
        <div class="panel-group accordion" id="accordion">
          <div class="panel">
            <div class="panel-heading">
              <a class="accordion-toggle accordion-icon link-unstyled" data-toggle="collapse" data-parent="#accordion"
                href="#accord2" aria-expanded="true">
                SEO
              </a>
            </div>
            <div id="accord2" class="panel-collapse collapse in" style="" aria-expanded="true">
              <div class="panel-body">

                {{--<div class="form-group">
                  <label class="col-lg-3 control-label">Supporting Title: <a class="qu"></a></label>
                  <div class="col-lg-8">
                    <input type="text" class="form-control" name="supporting_title"
                      value="{{ old('supporting_title') }}" />
                  </div>
                </div>--}}

                <!--  -->
                <!--<div class="form-group">-->
                <!--  <label class="col-lg-3 control-label">Meta Keyword: <a class="qu"></a></label>-->
                <!--  <div class="col-lg-8">-->
                <!--    <input type="text" class="form-control" name="meta_keyword" value="{{ old('meta_keyword') }}" />-->
                <!--  </div>-->
                <!--</div>-->
                <!--  -->
                <!--  -->
                <div class="form-group">
                  <label class="col-lg-3 control-label">Meta Title: <a class="qu"></a></label>
                  <div class="col-lg-8">
                    <input type="text" class="form-control" name="meta_title" value="{{ old('meta_title') }}" />
                  </div>
                </div>
                <!--  -->
                <!--  -->
                <div class="form-group">
                  <label class="col-lg-3 control-label">Meta description: <a class="qu"></a></label>
                  <div class="col-lg-8">
                    <textarea name="meta_description" class="form-control"
                      rows="2">{{ old('meta_description') }}</textarea>
                    <br><span>The <code>meta</code> description will be limited to 300 chars.</span>
                  </div>
                </div>
                <!--  -->

              </div>
            </div>
          </div>
        </div>
        <!--  -->
        <?php /*?>
        <!--  -->
        <div class="panel-group accordion" id="accordion">
          <div class="panel">
            <div class="panel-heading">
              <a class="accordion-toggle accordion-icon link-unstyled" data-toggle="collapse" data-parent="#accordion"
                href="#accord3" aria-expanded="true">
                Custom Link
              </a>
            </div>
            <div id="accord3" class="panel-collapse collapse in" aria-expanded="true">
              <div class="panel-body">
                <div class="form-group">
                  <input type="text" name="custom_link" class="form-control" value="{{ old('meta_description') }}" />
                </div>

              </div>
            </div>
          </div>
        </div>
        <!--  -->
        <?php */?>
        <!--  -->
        <!--  -->


    </div>
    <!-- end: .tray-center -->
    <aside class="col-lg-3 ">
      <!-- menu quick links -->
      <div class="admin-form">
        <div class="sid_bvijay mb10">
          <h4> Publish</h4>
          <footer>
            <div id="delete-action">
            </div>
            <!-- <div id="publishing-action"> -->
            <div style="display:flex; justify-content:space-between;">
              <input type="hidden" name="status" id="status">
              <input type="hidden" name="published" id="published">
              <input type="hidden" name="is_draft" id="is_draft">
              @if (!checkAuth(12))
                <button type="submit" class="btn btn-primary btn-sm" onclick="document.getElementById('status').value = 0; document.getElementById('published').value = 1; document.getElementById('is_draft').value = 0;">Publish</button>
              @endif
              @if(Auth::id() != 1)
                <button type="submit" class="btn btn-primary btn-sm" onclick="document.getElementById('status').value = 0; document.getElementById('published').value = 0; document.getElementById('is_draft').value = 1;">Draft</button>
              @endif
              @if (checkAuth(12))
                <button type="submit" class="btn btn-primary btn-sm" onclick="document.getElementById('status').value = 1; document.getElementById('published').value = 1; document.getElementById('is_draft').value = 0;">Approve</button>
              @endif
            </div>
            <div class="clearfix"></div>
          </footer>
          <div class="clearfix"></div>
        </div>
        @if($newstype->template != 'news-gallery')
          <div class="sid_bvijay mb10">
            <h4> Choose Date and Time<span style="color: red">*</span></h4>
            <input type="datetime-local" class="form-control" name="date" value="{{ old('date') ?? now()->format('Y-m-d\TH:i') }}" required>
          </div>
        @endif



        <?php /*?>
        <div class="sid_bvijay mb10">
          <h4> Meta Fields</h4>
          <div class="hd_show_con">
            <div class="tab-content mb15">
              <ul class="ctgor">
                <li>
                  <label class="option">
                    <input type="checkbox" name="is_headline" class="checkshow1" value="1">
                    <span class="checkbox"></span>Headline News</label>
                </li>

                <!--  -->
                <li>
                  <label class="option">
                    <input type="checkbox" name="is_breaking_news" class="checkshow" value="1">
                    <span class="checkbox"></span>Breaking News
                  </label>
                </li>
              </ul>
            </div>
          </div>
        </div>

        <!---->
        <?php */?>
        @if($newstype->template != 'news-video' && $newstype->template != 'news-gallery')
          <div class="sid_bvijay mb10">
            <!-- <h4></h4> -->
            <div class="hd_show_con">
              <div class="tab-content mb15">
                <ul class="ctgor">
                  <li>
                    <label class="option">
                      <input type="checkbox" name="is_headline" class="checkshow1" value="1">
                      <span class="checkbox"></span>Headline News</label>
                  </li>
                </ul>
              </div>
            </div>
          </div>
        @endif
        
        @if($newstype->template != 'news-video' && $newstype->template != 'news-gallery')
          <div class="sid_bvijay mb10">
            <h4> Meta Fields</h4>
            <div class="hd_show_con">
              <div class="tab-content mb15">
                <ul class="ctgor">
                  <li>
                    <div class="bs-component">
                      <div class="radio-custom mb5">
                        <input type="radio" id="radioExample3" name="is_specialnews" value="0" checked />
                        <label for="radioExample3">Default </label>
                      </div>
                    </div>
                  </li>
                  <li>
                    <div class="bs-component">
                      <div class="radio-custom mb5">
                        <input type="radio" id="radioExample4" name="is_specialnews" value="1" />
                        <label for="radioExample4">Latest News</label>
                      </div>
                    </div>
                  </li>

                  <!-- <li>    
                    <div class="bs-component">
                      <div class="radio-custom mb5">
                        <input type="radio" id="radioExample5" name="is_specialnews" value="2" />
                        <label for="radioExample5">Heading News</label>
                      </div>
                    </div>     
                  </li> -->
                </ul>
              </div>
            </div>
          </div>
        @endif
        <!---->
        @if($news_tags->count() > 0 && ($newstype->template != 'news-video' && $newstype->template != 'news-gallery'))
          <div class="sid_bvijay mb10">
            <h4> News Tags</h4>
            <div class="hd_show_con">
              <div class="tab-content mb15">
                <div id="tab1" class="tab-pane active">
                    <ul class="ctgor">
                      @foreach($news_tags as $row)
                        <li>
                          <label class="option">
                            <input type="checkbox" name="news_tags[]" value="{{ $row->id }}" {{$row->id == $newstype->id ? 'checked' : ''}}>
                            <span class="checkbox"></span> {{ deformat_tags($row->title) }}
                          </label>
                        </li>
                      @endforeach
                    </ul>
                </div>
              </div>
            </div>
          </div>
        @endif
        <!---->

        <div class="sid_bvijay mb10">
          <h4> News Type<span style="color: red">*</span> </h4>
          <div class="hd_show_con">
            <div class="tab-content mb15">
              <div id="tab1" class="tab-pane active">
                @if($newtype->count() > 0)
                  <ul class="ctgor">
                    @foreach($newtype as $row)
                      @if($row->template == $newstype->template)
                        <li>
                          <label class="option">
                            <input type="checkbox" name="news_type[]" value="{{ $row->id }}" {{$row->id == $newstype->id ? 'checked' : ''}}>
                            <span class="checkbox"></span> {{ $row->news_type }}
                          </label>
                        </li>
                      @endif
                      {{--@if(show_newscategory($row->id)->count() > 0)
                        <ol>
                          @foreach(show_newscategory($row->id) as $crow) 
                            <li>
                              <label class="option">
                                <input type="checkbox" name="news_category[]" value="{{ $crow->id }} ">
                                <span class="checkbox"></span> {{ $crow->category }}
                              </label>
                            </li>
                          @endforeach
                        </ol>
                      @endif--}}
                    @endforeach
                  </ul>
                @endif
              </div>
            </div>
          </div>
        </div>

        <div class="sid_bvijay mb10">
          <h4>Order<span style="color: red">*</span> </h4>
          <input type="text" class="form-control" name="ordering" placeholder="Ordering" value="{{ $_ordering }}" required readonly />
        </div>
        <div class="sid_bvijay mb10">
            <h4> Post Writer</h4>
            <input type="text" class="form-control" name="author" value="{{ old('author') }}" placeholder="Writer's Name " />
        </div>

        @if($content_writers->count() > 0)
          {{--@if($newstype->template != 'news-video' && $newstype->template != 'news-gallery')--}}
            <div class="sid_bvijay mb10">
              <h4> Post By<span style="color: red"></span></h4>
              <div class="hd_show_con">
                <div class=" mb15">
                  <div class="form-group">
                    <select name="content_writer" class="form-control input-sm" {{(Auth::user()->hasRole('SuperAdmin') || (Auth::id() == 1)) ? '':'readonly'}} required>
                      @foreach($content_writers as $row)
                        <option value="{{ $row->id }}">{{ ucfirst($row->name) }}</option>
                      @endforeach
                    </select>
                  </div>
                </div>
              </div>
            </div>
          {{--@endif--}}
        @endif

        @if($newstype->template != 'news-video')
          @if($newstype->template != 'news-gallery')
            <div class="sid_bvijay mb10">
              <h4> Banner </h4>
              <div class="hd_show_con">
                <!--<div id="xedit-demo">-->
                <!--  <input type="file" name="news_banner" />-->
                <!--</div><br>-->
                <div>
                  <input type="text" name="banner_caption" class="form-control" placeholder="banner caption" />
                </div>
                <!--this is test-->
                <div id="xedit-demo">
                  <div class="input-group">
                    <input id="banner_test" class="form-control" type="text" name="news_banner" placeholder="Choose banner" readonly>
                    <span class="input-group-btn">
                      <button type="button" id="lfm_banner" data-input="banner_test" data-preview="holder" class="">
                        <i class="fa fa-picture-o"></i> Choose
                      </button>
                    </span>
                  </div>
                  <img id="holder" style="margin-top:15px;max-height:100px;">
                </div><br>
              </div>
            </div>
          @endif
          <div class="sid_bvijay mb10">
            <h4> Thumbnail </h4>
            <div class="hd_show_con">
              {{--@if($newstype->template != 'news-gallery')
                <input type="checkbox" name="thumbnail_status" value="1" checked /> Hide from detail
              @endif--}}
              <!--<br>-->
              <!--<div id="xedit-demo">-->
              <!--  <input type="file" name="news_thumbnail" />-->
              <!--</div><br>-->
              <div>
                <input type="text" name="thumbnail_caption" class="form-control" placeholder="thumbnail caption" />
              </div>
                <!--this is test-->
                <div id="xedit-demo">
                  <div class="input-group">
                    <input id="thumbnail_test" class="form-control" type="text" name="news_thumbnail" placeholder="Choose thumbnail" readonly>
                    <span class="input-group-btn">
                      <button type="button" id="lfm_thumbnail" data-input="thumbnail_test" data-preview="holder" class="">
                        <i class="fa fa-picture-o"></i> Choose
                      </button>
                    </span>
                  </div>
                  <img id="holder" style="margin-top:15px;max-height:100px;">
                </div><br>
            </div>
          </div>
        @endif
        
        <script src="/vendor/laravel-filemanager/js/stand-alone-button.js"></script>
        <script>
            $('#lfm_banner').filemanager('image', { prefix: '/laravel-filemanager' });
            $('#lfm_thumbnail').filemanager('image', { prefix: '/laravel-filemanager' });
        </script>
        <!--to here-->

      </div>
    </aside>
 
    </form>
  </section>
<!-- End: Content -->

@endsection