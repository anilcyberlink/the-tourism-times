@extends('admin.master')
@section('title','Edit Tags')
@section('breadcrumb')
<a href="{{ route('tags.index') }}" class="btn btn-primary">List</a>
@endsection
@section('content')
  <form class="form-horizontal" role="form" action="{{ route('tags.update', $data->id) }}" method="post" enctype="multipart/form-data">
  {{ csrf_field() }}
  @method('patch')
    <div class="col-md-8" style="margin-top:2rem;">
      <!-- Input Fields -->
      <div class="panel">
        <div class="panel-heading">
          <span class="panel-title">Edit Tag</span>
        </div>
        <div class="panel-body">
          <div class="form-group">
            <label for="inputStandard" class="col-lg-3 control-label">Title</label>
            <div class="col-lg-8">
              <div class="bs-component">
                <input type="text" id="title" name="title" class="form-control" value="{{ deformat_tags($data->title) }}" required />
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