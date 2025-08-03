@extends('admin.master')
@section('title','Edit Comments')
@section('breadcrumb')
<a href="{{ route('comments.index') }}" class="btn btn-primary">List</a>
@endsection
@section('content')
  <form class="form-horizontal" role="form" action="{{ route('comments.update', $data->id) }}" method="post" enctype="multipart/form-data">
  {{ csrf_field() }}
  @method('patch')
    <div class="col-md-8" style="margin-top:2rem;">
      <!-- Input Fields -->
      <div class="panel">
        <div class="panel-heading">
          <span class="panel-title">Edit Comment</span>
        </div>
        <div class="panel-body">
          <div class="form-group">
            <label for="inputStandard" class="col-lg-3 control-label">First Name</label>
            <div class="col-lg-3">
              <div class="bs-component">
                <input type="text" id="first_name" name="first_name" class="form-control" value="{{ ucwords($data->first_name) }}" required />
              </div>
            </div>
            <label for="inputStandard" class="col-lg-3 control-label">Last Name</label>
            <div class="col-lg-3">
              <div class="bs-component">
                <input type="text" id="last_name" name="last_name" class="form-control" value="{{ ucwords($data->last_name) }}" required />
              </div>
            </div>
          </div>  
          <div class="sid_bvijay mb10">
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Status </label>
              <div class="col-lg-8">
                <select name="status" class="form-control input-sm" required>
                  <option value="0" {{$data->status == 0 ? 'selected' : ''}}> No </option>
                  <option value="1" {{$data->status == 1 ? 'selected' : ''}}> Yes </option>
                </select>
              </div>
            </div>
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Select News </label>
              <div class="col-lg-8">
                <select name="news_id" class="form-control input-sm" required>
                  @foreach ($news as $row)
                    <option value="{{$row->id}}" {{$data->news_id == $row->id ? 'selected' : ''}}>{{$row->news_title}}</option>
                  @endforeach
                </select>
              </div>
            </div>
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Comment</label>
              <div class="col-lg-8">
                <textarea name="comment" id="comment" class="form-control input-sm" required>{{$data->comment}}</textarea>
              </div>
            </div>
            <div class="form-group">
              <label class="col-lg-3 control-label" for="textArea3">  </label>
              <div class="col-lg-8">
                <div class="bs-component">
                  <input type="submit" class="btn btn-primary btn" value="Submit" />
                </div>
              </div>
            </div> 
          </div>
        </div>          
      </div>
    </div>
  </form>
@endsection
@section('scripts')

@endsection