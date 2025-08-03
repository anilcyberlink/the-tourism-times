@extends('themes.default.common.master')
@section('title', $data->post_type)
@section('meta_keyword', $data->meta_keyword)
@section('meta_description', $data->meta_description)
@section('content')
<!-- section start -->
    <section class="uk-section-small">
        <div class="uk-container">
                <div class="uk-width-1-1 uk-margin-bottom">
                <p class="uk-sidebar-heading uk-text-bold uk-margin-remove uk-text-primary">{{$data->sub_title}}</p>
            </div>
            <div class="uk-margin-small-top uk-margin-medium-bottom uk-text-center uk-advertisement">
                <img data-src="images/news/ad.jpg" alt="" width="1800" uk-img>
            </div>
        </div>
        <div class="uk-container">
                <div class="uk-child-width-1-3@m uk-grid-large uk-grid">
                    @if($data_child->count() > 0)
                        @foreach ($data_child as $row)
                            <div>
                                <figure class="uk-media-350 uk-position-relative">
                                    <a href="" uk-toggle="target: #modal-{{$loop->iteration}}">
                                        <img class="uk-image" alt="" src='{{asset($row->page_thumbnail ? "uploads/original/$row->page_thumbnail" : "themes-assets/images/user.jpg")}}'>
                                    </a>
                                </figure>
                                <div class="uk-flex uk-flex-between uk-flex-middle">
                                    <div class="uk-padding-small">
                                        <h1 class="uk-h5 uk-text-bold uk-margin-remove">
                                        <a class="uk-margin-remove" href="" uk-toggle="target: #modal-{{$loop->iteration}}">{{$row->post_title}}</a>
                                        </h1>
                                        <p class="uk-content uk-panel uk-margin-remove">{{$row->sub_title}}</p>
                                    </div>
                                    <div>
                                        <a href="" uk-toggle="target: #modal-{{$loop->iteration}}" class="uk-team-btn" uk-icon="arrow-right"></a>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    @else
                        <h4>No records found...</h4>
                    @endif
                </div>
                {{$data_child->links('themes.default.common.pagination')}}
                
        </div>
        @if($data_child->count() > 0)
            @foreach ($data_child as $row)
                <div id="modal-{{$loop->iteration}}" class="uk-flex-top " uk-modal>
                    <div class="uk-modal-dialog uk-modal-body uk-margin-auto-vertical">
                        <button class="uk-modal-close-default" type="button" uk-close></button>
                        <div class="uk-flex uk-flex-center">
                            <figure class="uk-media-250 uk-position-relative" style="width:250px!important;">
                                <img class="uk-image" alt="" src='{{asset($row->page_thumbnail ? "uploads/original/$row->page_thumbnail" : "themes-assets/images/user.jpg")}}'>
                            </figure>
                        </div>
                        <div class="uk-text-center uk-margin-small-top"> 
                            <h1 class="uk-h5 uk-text-bold uk-margin-remove uk-text-primary">{{$row->post_title}}</h1>
                            <p class="uk-content uk-panel uk-margin-remove">{{$row->sub_title}}</p>
                        </div>
                        <div class="uk-text-justify uk-margin-small-top">
                                {{$row->post_excerpt}}
                            </div>
                    </div>
                </div>
            @endforeach
        @endif
    </section>
<!-- section end -->
@endsection