@extends('admin.master')
@section('title','Comments')
@section('breadcrumb')
<!-- <a href="{{ url('admin/comments/create' ) }}" class="btn btn-primary">Add Comment</a> -->
@endsection
@section('content')
<div class="tray tray-center" style="height: 647px;">
<div class="panel">         
	<div class="panel-body ph20">
		<div class="tab-content">
			<div id="users" class="tab-pane active">
				<div class="table-responsive mhn20 mvn15">
				<table class="table admin-form theme-warning fs13" id="datatable3">
						<thead>
							<tr class="bg-light">
								<th>SN</th>
								<th>Name</th>
                <th>Created</th>
                <th style="width:30rem;">Comment</th>
                <th>News Title</th>
								<th>Status</th>
								<!-- <th>Created Date</th>
								<th>Updated Date</th> -->
								<th class="text-left">Action</th>
							</tr>
						</thead>
						<tbody>
							@if(count($data) > 0)	            
							    @foreach($data as $row)
                    <tr class="id{{$row->id}}">
                      <td>{{$loop->iteration}}</td>
                      <td>{{ $row->first_name }} {{$row->last_name}}</td>
                      <td>{{$row->created_at}}</td>
                      <td>
                        {{$row->comment}}
                      </td>
                      <td>
                        @if($row->news)
                          {{ $row->news->news_title}}
                        @else
                        -
                        @endif
                      </td>
                      <td>  
                          @if($row->status == 1)
                          <span class="text-success">Yes</span>
                          @elseif($row->status == 0)
                          <span class="text-danger">No</span>
                          @endif
                      </td>
                      <!-- <td> {{ $row->created_at }} </td>
                      <td> {{ $row->updated_at }} </td> -->
                      <td class="text-left">  
                          <a href="{{ route('comments.edit',$row->id) }}">Edit</a>

                          |  <a href="#{{$row->id}}" class="btn-delete">Delete</a>
                      </td>
                  </tr>
                @endforeach
							@endif  
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</div>
</div>
@endsection

@section('scripts')
<script type="text/javascript">
jQuery(document).ready(function() {
  $('.btn-delete').on('click',function(e){
    e.preventDefault();
    if(!confirm('Are you sure to delete?')) return false;
    var csrf = $('meta[name="csrf-token"]').attr('content');
    var str = $(this).attr('href');
    var id = str.slice(1);
    $.ajax({
      type:'DELETE',
      url:"{{url('admin/comments') . '/'}}" + id,
      data:{_token:csrf},    
      success:function(data){ 
        $('tbody tr.id' + id ).remove();
      },
      error:function(data){       
       alert('Error occurred!');
     }
   });
  });
});
  </script>
@endsection