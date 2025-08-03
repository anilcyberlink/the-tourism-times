@extends('admin.master')
@section('title','Tags')
@section('breadcrumb')
@endsection
@section('content')

<section id="content" class="table-layout animated fadeIn">
<div class="tray tray-center">
    <ul class="subsubsub">
        <li> <a href="{{ url('admin/tags/create') }}" class="btn btn-primary">Add Tags</a> </li>
    </ul>
<div class="panel">         
	<div class="panel-body ph20">
		<div class="tab-content">
			<div id="users" class="tab-pane active">
				<div class="table-responsive mhn20 mvn15">
				<table class="table admin-form theme-warning fs13" id="datatable3">
						<thead>
							<tr class="bg-light">
								<th>SN</th>
								<th>Tags</th>
								<th>Status</th>
								<th>Created Date</th>
								<th class="text-left">Action</th>
							</tr>
						</thead>
						<tbody>
							@if(count($data) > 0)	            
							    @foreach($data as $row)
                    <tr class="id{{$row->id}}">
                      <td>{{$loop->iteration}}</td>
                      <td>
                        @if(get_tag_news_by_id($row->id)->count() != 0)
                          <a href="{{route('tags.show', $row->id)}}">{{ deformat_tags($row->title) }}</a>
                        @else
                          {{ deformat_tags($row->title) }}
                        @endif
                      </td>

                      <td>  
                          @if($row->status == 1)
                          <span class="text-success">Yes</span>
                          @elseif($row->status == 0)
                          <span class="text-danger">No</span>
                          @endif
                      </td>
                      <td> {{ $row->created_at }} </td>
                      <td class="text-left">  
                          <a href="{{ route('tags.edit',$row->id) }}">Edit</a>
                          @if(get_tag_news_by_id($row->id)->count() == 0)
                          |  <a href="#{{$row->id}}" class="btn-delete">Delete</a> 
                          @endif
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
</section>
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
      url:"{{url('admin/tags') . '/'}}" + id,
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