@extends('admin.master')
@section('title','Create Comment')
@section('breadcrumb')
<a href="{{ route('comments.index') }}" class="btn btn-primary">List</a>
@endsection
@section('content')
  <form class="form-horizontal" role="form" action="{{ route('comments.store') }}" method="post" enctype="multipart/form-data">
  {{ csrf_field() }}            
    <div class="col-md-8" style="margin-top:2rem;">
      <!-- Input Fields -->
      <div class="panel">
        <div class="panel-heading">
          <span class="panel-title">Add Comment</span>
        </div>
        <div class="panel-body">
          <div class="form-group">
            <label for="inputStandard" class="col-lg-3 control-label">First Name</label>
            <div class="col-lg-3">
              <div class="bs-component">
                <input type="text" id="first_name" name="first_name" class="form-control" value="" required />
              </div>
            </div>
            <label for="inputStandard" class="col-lg-3 control-label">Last Name</label>
            <div class="col-lg-3">
              <div class="bs-component">
                <input type="text" id="last_name" name="last_name" class="form-control" value="" required />
              </div>
            </div>
          </div>  
          <div class="sid_bvijay mb10">
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Status </label>
              <div class="col-lg-8">
                <select name="status" class="form-control input-sm" required>
                  <option value="0"> No </option>
                  <option value="1" selected> Yes </option>    
                </select>
              </div>
            </div>
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Select News </label>
              <div class="col-lg-8">
                <select name="news_id" class="form-control input-sm" required>
                  <option value="">Select News for comment</option>
                  @foreach ($news as $row)
                    <option value="{{$row->id}}">{{$row->news_title}}</option>
                  @endforeach
                </select>
              </div>
            </div>
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Comment</label>
              <div class="col-lg-8">
                <textarea name="comment" id="comment" class="form-control input-sm" required></textarea>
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