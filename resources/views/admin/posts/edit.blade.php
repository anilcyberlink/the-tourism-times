@extends('admin.master')
@section('title', Request::segment(2))
@section('breadcrumb')

@endsection
@section('content')
 <section id="content"  >
<a href="{{ route('editor.post.create', Request::segment(2)) }}" class="btn btn-primary btn-sm">Create</a>
<a href="{{ route('editor.post.index', Request::segment(2)) }}" class="btn btn-primary btn-sm">List</a>
<form class="form-horizontal" role="form" action="{{ url('editor/'.Request::segment(2).'/'.$data->id) }}" method="post" enctype="multipart/form-data">
  {{ csrf_field() }}  
  <input type="hidden" name="_method" value="PUT" />  
  <input type="hidden" name="post_type" value="{{ Request::segment(2) }}" /> 
  <input type="hidden" name="post_date" value="<?=date('Y-m-d h:i:s')?>" />                             
  <div class="col-md-9">
    <!-- Input Fields -->
    <div class="panel">
      <div class="panel-heading">
        <span class="panel-title">Edit Post</span>
      </div>
      <div class="panel-body">                  
        <div class="form-group">
          <label for="inputStandard" class="col-lg-2 control-label">Name</label>
          <div class="col-lg-9">
            <div class="bs-component">
              <input type="text" id="inputStandard" name="post_title" class="form-control" value="{{$data->post_title}}" />
            </div>
          </div>
        </div>

        <div class="form-group">
          <label for="inputStandard" class="col-lg-2 control-label">Position</label>
          <div class="col-lg-9">
            <div class="bs-component">
              <input type="text" id="inputStandard" name="sub_title" class="form-control" value="{{$data->sub_title}}"  />
            </div>
          </div>
        </div>

        {{--<div class="form-group">
          <label for="inputSelect" class="col-lg-2 control-label"> Category </label>
          <div class="col-lg-9">
            <div class="bs-component">

              <select name="category" class="form-control">
                <option value="0"> Select Category </option>
                @if($category)
                @foreach($category as $row)
                <option value="{{$row->id}}" {{ ($row->id == $data->post_category )?'selected':'' }}> {{$row->category}}</option>
                @endforeach  
                @endif 
              </select>
              <div id="source-button" class="btn btn-primary btn-xs" style="display: none;">&lt; &gt;</div></div>
            </div>
        </div>--}}
        
          {{--@if($parent_post->count() > 0)
            <div class="form-group">
            <label for="inputSelect" class="col-lg-2 control-label">Select Parent</label>
            <div class="col-lg-9">
              <div class="bs-component">
                <select name="post_parent" class="form-control">
                  <option value="0"> Choose Parent </option>
                   @foreach($parent_post as $row)

                    <?php if($row->id == $data->id){
                      continue;
                    }
                    ?>

                  <option value="{{$row->id}}" {{ ($row->id == $data->post_parent)?'selected':'' }}>{{$row->post_title}}</option>

                   @foreach(has_child_post($row->id) as $child_row)
                      <option value="{{$child_row->id}}" {{ ($child_row->id == $data->post_parent)?'selected':'' }}> —> {{$child_row->post_title}}</option>
                         <?php /*?>
                      @foreach(has_child_post($child_row->id) as $grand_child_row)
                        <option value="{{$grand_child_row->id}}" {{ ($grand_child_row->id == $data->post_parent)?'selected':'' }}> — —> {{$grand_child_row->post_title}}</option>

                          @foreach(has_child_post($grand_child_row->id) as $grand_child_row_x)
                          <option value="{{$grand_child_row_x->id}}" {{ ($grand_child_row_x->id == $data->post_parent)?'selected':'' }}> — — —> {{$grand_child_row_x->post_title}}</option>
                          @endforeach
                      @endforeach
                       <?php */?>
                    @endforeach
                  @endforeach
                </select>
                <div id="source-button" class="btn btn-primary btn-xs" style="display: none;">&lt; &gt;</div></div>
              </div>
            </div>
          @endif--}}
            

            <div class="form-group">
              <label class="col-lg-2 control-label" for="textArea3"> Message </label>
              <div class="col-lg-9">
                <div class="bs-component">
                  <textarea class="form-control" id="textArea3" name="post_excerpt" rows="3">{{$data->post_excerpt}}</textarea>
                </div>
              </div>
            </div>

            {{--<div class="form-group">
              <label class="col-lg-2 control-label" for="textArea2">Content</label>
              <div class="col-lg-10">
                <div class="bs-component">
                  <textarea class="form-control my-editor" id="editor2" name="post_content" rows="3">{{$data->post_content}}</textarea>
                </div>
              </div>
            </div>--}}

            <div class="form-group">
              <label for="inputStandard" class="col-lg-2 control-label">Meta Title</label>
              <div class="col-lg-9">
                <div class="bs-component">
                  <input type="text" id="inputStandard" name="meta_title" class="form-control" value="{{$data->meta_title}}" />
                </div>
              </div>
            </div>

            <div class="form-group">
              <label class="col-lg-2 control-label" for="textArea3"> Meta Description </label>
              <div class="col-lg-9">
                <div class="bs-component">
                  <textarea class="form-control" id="textArea3" name="meta_description" rows="3">{{$data->meta_description}}</textarea>
                </div>
              </div>
            </div> 
                 <?php /*?>
             <div class="form-group">
              <label class="col-lg-2 control-label" for="textArea3"> Video ID  </label>
              <div class="col-lg-9">
                <div class="bs-component">
                  <input type="text" class="form-control" id="" name="associated_title" value="{{$data->associated_title}}" />
                </div>
              </div>
            </div> 
             

            <div class="form-group">
              <label for="inputStandard" class="col-lg-2 control-label"> External Link </label>
              <div class="col-lg-9">
                <div class="bs-component">
                  <input type="text" id="" name="external_link" class="form-control" value="{{$data->external_link}}" />
                </div>
              </div>
            </div>
             <?php */?>

          </div>
        </div>          
      </div>

      <div class="col-md-3">
        <div class="admin-form">
          <div class=" mb10">                   
            <div class="hd_show_con">
              <div class="publice_edi">
                Status: <a href="avoid:javascript;" data-toggle="collapse" data-target="#publish_1">Active</a>
              </div>                    
            </div>
            <footer>
              <div id="publishing-action">
                <input type="submit" class="btn btn-primary btn-sm" value="Update" />
              </div>
              <div class="clearfix"></div>
            </footer>
            <div class="clearfix"></div>
          </div>
      
          {{--<div class="sid_bvijay mb10">
            <label class="field select">
              <select id="template" name="template">
               @foreach($templates as $key=>$template)
               <option value="{{$key}}" {{ ($template == $data->template)?'selected':'' }} >{{ ucfirst($template) }} </option>
               @endforeach
             </select>
             <i class="arrow"></i>
           </label>
         </div>--}}

          {{--<div class="sid_bvijay mb10">
            <label class="field select">
              <select id="template_child" name="template_child">
               @foreach($templates_child as $key=>$template_child)
               <option value="{{$key}}" {{ ($template_child == $data->template_child)?'selected':'' }} >{{ ucfirst($template_child) }} </option>
               @endforeach
             </select>
             <i class="arrow"></i>
           </label>
         </div>--}}

          <div class="sid_bvijay mb10">
          <label class="field text">
            <input type="number" id="inputStandard" name="post_order" class="form-control" placeholder="Post Order" value="{{$data->post_order}}" />   
          </label>
        </div>

        

         <div class="sid_bvijay mb10">
          <h4>Image</h4>
            <div class="hd_show_con">
            <div id="xedit-demo">
             <input type="file" name="page_thumbnail" />
             @if($data->page_thumbnail)
              <div id="page_thumbnail" style="margin-top:5px;">
                <img src="{{asset('uploads/original/'.$data->page_thumbnail)}}" width="100">
                <span style="background:#d6d6d6; margin-button:auto; padding:.2rem .8rem; border-radius:50%; color:black; cursor:pointer;" onclick="removeImage('page_thumbnail','{{$data->page_thumbnail}}', {{$data->id}})">X</span>
              </div>
              <hr> 
              @endif  
            </div>
          </div>
        </div>
           <?php /*?>
        <div class="sid_bvijay mb10">
          <div class="hd_show_con">
              Show project in home                        
            <input type="checkbox" name="show_in_home" value="{{ $data->show_in_home }}" {{ ($data->show_in_home == 1)?'checked':'' }} /> 
          </div>
        </div>

         <div class="sid_bvijay mb10">
          <h4> Banner </h4>
            <div class="hd_show_con">
            <div id="xedit-demo">
              @if($data->cover)
              <span class="id{{$data->id}}">
              <a href="#{{$data->id}}" class="imagedelete2">X</a>
              <img src="{{ asset(env('PUBLIC_PATH').'uploads/medium/' . $data->cover) }}" width="150" />
              </span>
              <hr> 
              @endif                       
             <input type="file" name="cover" />
            </div>
          </div>
        </div>
          <?php */?>
      </div>        
    </div>
  </form>
</section>
  @endsection

  @section('scripts')
  <script type="text/javascript">
    function removeImage(fieldname, value, id) {
      if(!confirm('Are you sure to delete?')) return false;
      $.ajax({
        url: "{{route('post.delete.thumb', ':id')}}".replace(':id', id), // Correct replace usage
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
    // $('.imagedelete').on('click',function(e){
    //   e.preventDefault();
    //   if(!confirm('Are you sure to delete?')) return false;
    //   var csrf = $('meta[name="csrf-token"]').attr('content');
    //   var str = $(this).attr('href');
    //   var id = str.slice(1);
    //   $.ajax({
    //     type:'delete',
    //     url:"{{url('delete_post_thumb') . '/'}}" + id,
    //     data:{_token:csrf},    
    //     success:function(data){ 
    //       $('span.id' + id ).remove();
    //     },
    //     error:function(data){  
    //       alert(data + 'Error!');     
    //     }
    //   });
    // });
  </script>

  <!-- <script type="text/javascript">
    $('.imagedelete2').on('click',function(e){
      e.preventDefault();
      if(!confirm('Are you sure to delete?')) return false;
      var csrf = $('meta[name="csrf-token"]').attr('content');
      var str = $(this).attr('href');
      var id = str.slice(1);
      $.ajax({
        type:'delete',
        url:"{{url('delete_cover') . '/'}}" + id,
        data:{_token:csrf},    
        success:function(data){ 
          $('span.id' + id ).remove();
        },
        error:function(data){  
        alert(data + 'Error!');     
      }
    });
    });
  </script> -->
@endsection