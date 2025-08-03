@extends('admin.master')
@section('title','Post')

@section('breadcrumb')
@endsection

@section('content') 
    <!-- Begin: Content -->
        <section id="content"  >
  <!-- begin: .tray-center -->

      <div class="col-lg-9">
    <h3 style="text-left">
     <a class="" href="{{ route('type.posttype.create', Request::segment(2)) }}">Create</a>
       &nbsp;
         <a class="" href="{{ route('type.posttype.index',Request::segment(2)) }}">List</a></h3>               
      <form class="form-horizontal" action="{{ url('type/posttype', $data->id) }}" method="post" enctype="multipart/form-data">
        {{ csrf_field() }}                 
  <div class="panel-group accordion" id="accordion">
  <!-- Input Fields -->
  <div class="panel">
    <div class="panel-heading">
      <span class="panel-title">Edit Post Type</span>
    </div>
    <div class="panel-body"> 

     <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label">Post Type</label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="text" id="post_type" name="post_type" class="form-control" placeholder="" value="{{$data->post_type}}" />
            </div>
          </div>
        </div>         
        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label"> Uri</label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="text" id="uri" name="uri" class="form-control" placeholder="" value="{{$data->uri}}" readonly />
            </div>
          </div>
        </div>
        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label">Sub Title</label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="text" id="sub_title" name="sub_title" class="form-control" placeholder="" value="{{$data->sub_title}}"/>
            </div>
          </div>
        </div>
        @if(posttype_template())
          <div class="form-group">
            <label for="inputStandard" class="col-lg-3 control-label">Template</label>
            <div class="col-lg-8">
              <div class="bs-component">
                  <select name="template" class="form-control input-sm">
                    @foreach (posttype_template() as $row)
                      <option value="{{deformat_filename($row)}}" {{deformat_filename($row) == $data->template ? 'selected' : ''}}>{{format_filename($row)}}</option> 
                    @endforeach
                  </select>
              </div>
            </div>
          </div>
        @endif


            

            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Brief</label>
              <div class="col-lg-8">
                <div class="bs-component">
                  <textarea class="form-control testEditor" id="textArea3" name="post_excerpt" rows="3">{{$data->post_excerpt}}</textarea>
                </div>
              </div>
            </div>
            <div class="form-group">
              <label for="inputStandard" class="col-lg-3 control-label">Content</label>
              <div class="col-lg-8">
                <div class="bs-component">
                  <textarea class="form-control testEditor" id="textArea3" name="post_content" rows="3">{{$data->post_content}}</textarea>
                </div>
              </div>
            </div>

        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label"> Ordering </label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="text" id="ordering" name="ordering" class="form-control" value="{{ $data->ordering }}" />
            </div>
          </div>
        </div>  

        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label"> Is Menu ? </label>
          <div class="col-lg-8">
            <div class="bs-component">
              <select name="is_menu" class="form-control input-sm">
                <option value="0" {{($data->is_menu == '0')?'selected':''}}> No </option> 
                <option value="1" {{($data->is_menu == '1')?'selected':''}}> Yes </option>    
              </select>
            </div>
          </div>
        </div>
        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label">Meta Title</label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="text" id="meta_title" name="meta_title" class="form-control" value="{{$data->meta_title}}" placeholder="" />
            </div>
          </div>
        </div>  
        <div class="form-group">
          <label for="inputStandard" class="col-lg-3 control-label">Meta Description</label>
          <div class="col-lg-8">
            <div class="bs-component">
              <textarea id="meta_description" name="meta_description" class="form-control">{{$data->meta_description}}</textarea>
            </div>
          </div>
        </div> 
          <div class="form-group">
          <label class="col-lg-3 control-label" for="textArea3">  </label>
          <div class="col-lg-8">
            <div class="bs-component">
              <input type="submit" class="btn btn-primary btn-lg" value="Submit" />
            </div>
          </div>
        </div>


</div>
</div>          
</div>
</div>
<!-- end: .tray-center -->
<aside class="col-lg-3 ">
 <!-- menu quick links -->

        <div class="admin-form">
          <div class="sid_bvijay mb10">
            <h4> Image </h4>
            <div class="hd_show_con">
              <div id="xedit-demo">
                <input type="file" name="thumbnail" />
                @if($data->thumbnail)
                  <div id="thumbnail">
                    <img src="{{asset('uploads/original/'.$data->thumbnail)}}" width="100" >
                    <span style="background:#d6d6d6; margin-button:auto; padding:.2rem .8rem; border-radius:50%; color:black; cursor:pointer;" onclick="removeImage('thumbnail','{{$data->thumbnail}}', {{$data->id}})">X</span>
                  </div>
                @endif
             </div>
           </div>
         </div>
       </div>
       <div class="admin-form">
          <div class="sid_bvijay mb10">
            <h4>Image2 </h4>
            <div class="hd_show_con">
              <div id="xedit-demo">
                <input type="file" name="thumbnail2" />
                @if($data->thumbnail2)
                  <div id="thumbnail2">
                    <img src="{{asset('uploads/original/'.$data->thumbnail2)}}" width="100">
                    <span style="background:#d6d6d6; margin-button:auto; padding:.2rem .8rem; border-radius:50%; color:black; cursor:pointer;" onclick="removeImage('thumbnail2','{{$data->thumbnail2}}', {{$data->id}})">X</span>
                  </div>
                @endif
             </div>
           </div>
         </div>
       </div>
    
</aside>
</form>
</section>
<!-- End: Content -->

@endsection
@section('scripts')
  <script type="text/javascript">
    function removeImage(fieldname, value, id) {
      if(!confirm('Are you sure to delete?')) return false;
      $.ajax({
        url: "{{route('posttype.delete.thumb', ':id')}}".replace(':id', id), // Correct replace usage
        data: {
            _token: "{{csrf_token()}}",
            fieldname: fieldname,
            value: value
        },
        type: 'delete',
        success: function(data) {
            $('#' + fieldname).remove();
            ajax_response(data)
        },
        error: function(data) {
            alert('Error!');
        }
      });
    }

  //
  $(document).ready(function(){
    var post_type;
    $('#post_type').on('keyup', function(){
      post_type = $('#post_type').val();
      post_type=post_type.replace(/[^a-zA-Z0-9 ]+/g,"");
      post_type=post_type.replace(/\s+/g, "-");
      $('#uri').val(post_type);
    });
  });  
  </script>
  @endsection