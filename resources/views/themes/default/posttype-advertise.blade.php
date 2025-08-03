@extends('themes.default.common.master')
@section('title', $data->post_type)
@section('meta_keyword', $data->meta_keyword)
@section('meta_description', $data->meta_description)
@section('content')
   <section class="uk-section-small">
      <div class="uk-container">
         <div class="uk-width-1-1 uk-margin-bottom">
            <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{$data->sub_title}}</p>
         </div>
      </div>
      <div class="uk-container">
      <p>{!!$data->post_excerpt!!}</p>
      <img src="{{ asset($data->thumbnail ? 'uploads/original/' . $data->thumbnail : 'themes-assets/images/default.png') }}" alt="advertisement" uk-img>
      <h5 class="uk-h5">Contact Us for More Information</h5>
      <p>{!!$data->post_content!!}</p>
      <p><span uk-icon="icon: phone" class="uk-text-bold uk-margin-small-right"></span>{{$setting->phone}}, {{$setting->phone2}}</p>
         @if($setting->email_primary)
            <p><span uk-icon="icon: mail" class="uk-text-bold uk-margin-small-right"></span>{{$setting->email_primary}}</p>
         @endif

      </div>
   </section>
@endsection