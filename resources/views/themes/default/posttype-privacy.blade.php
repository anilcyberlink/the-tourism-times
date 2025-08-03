@extends('themes.default.common.master')
@section('title', $data->post_type)
@section('meta_keyword', $data->meta_keyword)
@section('meta_description', $data->meta_description)
@section('content')
<!-- section start -->
<section class="uk-section-small">
    <div class="uk-container">
        <div class="uk-width-1-1 uk-margin-bottom">
            <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{$data->post_type}}</p>
        </div>
    </div>
    <div class="uk-container">
        <div>
            <div class="uk-text-justify">
                {!! $data->post_content !!}
            </div>

        </div>
    </div>

</section>
<!-- section end -->
@endsection