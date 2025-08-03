@foreach ($comments as $row)
    <hr>
    <div class="uk-grid uk-grid-small">
    <div class="uk-width-auto@m uk-flex uk-flex-center">
        <img src="{{asset('themes-assets/images/user.jpg')}}" alt="" class="uk-media-80" style="border-radius: 100%; width:80px!important;"/>
    </div>
    <div class="uk-width-expand@m">
        <p class="text-primary uk-margin-small-top uk-margin-remove-bottom uk-text-bold uk-text-center uk-text-left@m uk-h5">{{$row->first_name}} {{$row->last_name}}</p>
        <p class="uk-text-justify uk-margin-remove " >
            {{$row->comment}}
        </p>
    </div>
    </div>
@endforeach