@extends('themes.default.common.master')
@section('title', $data->post_type)
@section('meta_keyword', $data->meta_keyword)
@section('meta_description', $data->meta_description)
@section('content')
<div class="uk-section uk-section-default uk-padding">
    <div class="uk-container">


        <div>
            <!-- Contact Details -->
            <div>
                <p class="uk-sidebar-heading uk-text-bold  uk-text-primary uk-margin-bottom">{{$data->post_type}}</p>
                <div class="uk-grid uk-child-width-1-2@m uk-child-width-1-3@l ">
                    <div class="uk-margin-remove"><span uk-icon="icon: location; ratio: 1.2" class="contact-icon"></span>{{$setting->address}}</div>
                    <div class="uk-margin-remove"> <span uk-icon="icon: receiver; ratio: 1.2" class="contact-icon"></span> {{$setting->phone}},{{$setting->phone2}}</div>
                    <div class="uk-margin-remove"><span uk-icon="icon: mail; ratio: 1.2" class="contact-icon"></span>{{$setting->email_primary}}</div>
                </div>
            </div>
            <div class="uk-container uk-margin-top">
                @if($setting->google_map)
                    <iframe src="{{$setting->google_map}}" width="100%" height="300" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                @endif
        </div>
            <!-- Social Media Links -->
            <div>
                
            </div>
        </div>
    </div>
</div>

@endsection