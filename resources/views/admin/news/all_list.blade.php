@extends('admin.master')
@section('title','News Title')
@section('breadcrumb')
@endsection
@section('content')
<!-- Begin: Content -->
<section id="content" class="table-layout animated fadeIn">
  <!-- begin: .tray-center -->
  <div class="tray tray-center">
   
  <div class="panel">
    <div class="panel-body pn">
      <div class="table-responsive">
        <table class="table admin-form table-striped  dataTable" id="datatable3">
          <thead>
            <tr class="bg-light">
              <th>ID</th>
              <th>Title</th>
              <th>Ordering</th>
              <th>NewsType</th>
              <th>Tags</th>
              <th>Post By</th>
              <th>Visiter</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            @foreach($data as $row)
            <tr class="id{{$row->id}}">
              <td>{{ $row->id }}</td>
              <td class="title_hi_sh">
                <strong>
                    <a href="{{ url('admin/type/'.get_newstype($row->news_type)->uri.'/'.$row->id.'/edit') }}">
                      {{ $row->news_title }}
                    </a>
                </strong>
              </td>
              <td class="text-center">{{ $row->ordering }}</td>   

              <td>
                @foreach (explode(",",$row->news_type) as $item)
                  <a href="{{ url('admin/type/' . get_newstype($item)->uri) }}">
                    {{get_newstype($item)->news_type}}
                  </a><br>
                @endforeach
              </td>
              <td>
                @if($row->tags->count() > 0)
                  @foreach ($row->tags as $item)
                    @if($item->status == 1)
                      <a href="{{route('tags.show', $item->id)}}"># {{ deformat_tags($item->title) }}</a><br>
                    @endif
                  @endforeach
                @else
                  -
                @endif
              </td>
              <td>  @if(postbyuser($row->content_writer))
                    By- {{ postbyuser($row->content_writer)->name }}
                @else
                 -
                @endif 
                <br>
                @if($row->author)
                    Author- {{$row->author}}
                @endif
                </td> 
              <td> {{ $row->visiter }} </td>
              <td>
                @if($row->is_draft == 1)
                  Draft
                @else
                  @if(checkAuth(12))
                    <input type="checkbox" name="status" class="updatestatus" data-id="{{ $row->id }}" value="1" data-type="{{get_newstype($row->news_type)->uri}}" {{ ($row->status == 1)?'checked':'' }}>
                  @elseif($row->published == 1 && $row->status == 0)
                    Pending
                  @else
                    Approved
                  @endif
                @endif
              </td>
              <td>
                <a href="{{ url('admin/type/'.get_newstype($row->news_type)->uri.'/' . $row->id .'/edit') }}" class="btn btn-sm btn-success">Edit</a>
                @if(has_postimage($row->id) <= 0)
                    <a href="#{{$row->id}}" data-type="{{get_newstype($row->news_type)->uri}}" class="btn btn-sm btn-danger submitdelete">Delete</a>
                @endif
              </td>   
            </tr>         
            @endforeach
          </tbody>
        </table>
      </div>
    </div>
  </div>
 


</div>

</section>
<!-- End: Content -->
@endsection
@section('scripts')
<script>
   jQuery(document).ready(function() {
  $('.submitdelete').on('click',function(e){
    e.preventDefault();
    if(confirm('Are you sure to delete?')){
    var csrf = $('meta[name="csrf-token"]').attr('content');
    var str = $(this).attr('href');
    var id = str.slice(1);
    var newstype = $(this).attr('data-type');
    $.ajax({
      type:'delete',
      url:"{{url('admin/type')}}/" + newstype + '/' + id,
      data:{_token:csrf},    
      success:function(data){  
       $('tbody tr.id' + id ).remove();
      //  alert('Delete successfully')
      ajax_response(data)
     },
     error:function(data){       
       alert('Error occurred!');
     }
   });
   }
  });
  
    // status update
  $('.updatestatus').on('click',function(e){
    // e.preventDefault();
    var csrf = $('meta[name="csrf-token"]').attr('content');
    var id = $(this).attr('data-id');
    var newstype = $(this).attr('data-type');
    $.ajax({
      type:'POST',
      url:"{{url('admin/type')}}/" + newstype + '/' + id + '/newsstatus',
      data:{_token:csrf},    
      success:function(data){  
        ajax_response(data)
        if(data.count == 0)
        {
          location.reload();
        }
     },
     error:function(data){       
       alert('Error occurred!');
     }
   });
  
  }); 
  
  });
</script>
@endsection
