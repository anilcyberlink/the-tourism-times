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
        <div class="uk-child-width-1-3@m uk-grid">
            @foreach ($data as $row)
                <div class="uk-news">
                    <div class="open-video" data-youtube-id="{{$row->news_video}}">
                        <div class="uk-media-200 uk-position-relative  uk-border-rounded">
                            <div class="uk-overlay-primary uk-position-cover uk-border-rounded" style="background:rgb(34 34 34 / 52%) !important"></div>
                            <img src="https://i.ytimg.com/vi/{{$row->news_video}}/mqdefault.jpg" >
                            <div class="uk-position-center uk-zindex" style="left:50%!important;">
                                <span class="uk-margin-small-right uk-icon uk-text-white"
                                    uk-icon="icon: play-circle; ratio: 1.5"></span>
                            </div>
                        </div>
                        <h1 class="uk-h5 uk-text-bold uk-margin-top">{{$row->news_title}}</h1>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
    {{$data->links('themes.default.common.pagination')}}
    
</section>
<div id="video-modal" class="uk-flex-top">
    <button class="uk-modal-close uk-icon uk-close uk-position-top-right text-white uk-padding" type="button"
        uk-icon="icon: close; ratio: 2"></button>
    <div class="uk-modal-dialog uk-margin-auto-vertical">
    </div>
</div>
<!-- section end -->
@endsection