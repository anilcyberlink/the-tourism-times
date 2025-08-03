@extends('themes.default.common.master')
@section('title', $news_type->news_type)
@section('meta_keyword', $news_type->meta_keyword)
@section('meta_description', $news_type->meta_description)
@section('content')
<!-- section start -->
<section class="uk-section-small bg-white">
    <div class="uk-container">
        <div class="uk-width-1-1 uk-margin-bottom">
            <p class="uk-sidebar-heading uk-text-bold uk-margin-bottom uk-text-primary">{{$news_type->news_type}}</p>
        </div>
    </div>
    <div class="uk-container">
        <div class="news-block">
            <!--  -->
            <!--  -->
            <div class=" uk-grid-small uk-child-width-1-1 uk-child-width-1-2@m uk-child-width-1-3@l" uk-grid>
                @foreach ($data as $row)
                    <div class="uk-news uk-margin-top">
                        <div class="uk-news-box bg-white">
                            <figure class="uk-media-200 uk-feature-image uk-margin-bottom uk-inline" uk-lightbox>
                                <!--<a href="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}" data-caption="{{$row->thumbnail_caption}}">-->
                                <!--    <img src="{{ asset($row->news_thumbnail ? 'uploads/original/' . $row->news_thumbnail : 'themes-assets/images/default.png') }}" alt="">-->
                                <!--</a>-->
                                <a href="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}" data-caption="{{$row->thumbnail_caption}}">
                                    <img src="{{ asset($row->news_thumbnail ? asset($row->news_thumbnail) : 'themes-assets/images/default.png') }}" alt="">
                                </a>
                            </figure>
                            <div class="uk-news-box-body">
                                <div class="uk-panel ">
                                    <h1 class="uk-text-bold uk-margin-remove-bottom uk-margin-small-top uk-h1">
                                        <!--<a href="{{ url(get_newstype($row->news_type)['uri'] . '/' . splitTimeStamp($row->created_at, $row->uri)) }}">-->
                                        <a href="{{ route('news.newsdetails', ['newstype' => get_newstype($row->news_type)->uri, 'slug' => $row->slug]) }}">
                                            {{ $row->news_title }}
                                        </a>
                                    </h1>
                                    <!--<h1 class=" uk-h5  uk-text-bold  uk-margin-remove-bottom">-->
                                    <!--    {{$row->news_title}}-->
                                    <!--</h1>-->
                                </div>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
            <!--  -->
        </div>
    </div>
    {{$data->links('themes.default.common.pagination')}}

</section>
<!-- section end -->
@endsection