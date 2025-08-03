<?php

namespace App\Http\Controllers\AdminControllers\Posts;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;
use App\Models\Posts\PostTypeModel;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Image;

class PostTypeController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $data = PostTypeModel::orderBy('ordering','asc')->get();
        return view('admin.post-type.index', compact('data'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $ordering = PostTypeModel::max('ordering');
        $ordering = $ordering + 1;
         return view('admin.post-type.create',compact('ordering'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $request->validate([
            'post_type'=> 'required',
            'uri'=>'required|unique:cl_post_type',
            'thumbnail' => 'mimes:png,jpg,jpeg,gif',
            'thumbnail2' => 'mimes:png,jpg,jpeg,gif'
        ]);

        $medium_width = env('MEDIUM_WIDTH');
        $medium_height = env('MEDIUM_HEIGHT');

      $data = $request->all();      
      $file =  $request->file('thumbnail');
      $file2 = $request->file('thumbnail2');
      $product_name = '';
      $thumbnail2_name = '';
      if($request->hasfile('thumbnail')){
        $file = $request->file('thumbnail');
        $product_name = uniqid() . '.' . $file->getClientOriginalExtension();
        $file->move(public_path('uploads/original'), $product_name);
      }

      if($request->hasfile('thumbnail2')){
        $file = $request->file('thumbnail2');
        $thumbnail2_name = uniqid() . '.' . $file->getClientOriginalExtension();
        $file->move(public_path('uploads/original'), $thumbnail2_name);
      }
        $data = $request->all();
        $data['uri'] = Str::slug($request->uri);
        $data['thumbnail'] = $product_name;
        $data['thumbnail2'] = $thumbnail2_name;
       // print_r($data);die;
        $result = PostTypeModel::create($data);
        if($result){
            return redirect()->back()->with('message','Stored Successfully.');
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Models\Posts\PostTypeModel  $postTypeModel
     * @return \Illuminate\Http\Response
     */
    public function show(PostTypeModel $postTypeModel)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\Posts\PostTypeModel  $postTypeModel
     * @return \Illuminate\Http\Response
     */
    public function edit(PostTypeModel $postTypeModel, $posttype, $id)
    {
        $data = PostTypeModel::find( $id );
        return view('admin.post-type.edit', compact('data'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\Posts\PostTypeModel  $postTypeModel
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, PostTypeModel $postTypeModel, $posttype, $id)
    {
        $request->validate([
            'post_type'=> 'required',
            'uri'=>'required',
            'thumbnail' => 'mimes:png,jpg,jpeg,gif',
            'thumbnail2' => 'mimes:png,jpg,jpeg,gif'
        ]);
        $data = PostTypeModel::find($id);
        $product_name = $data->thumbnail;
        $thumbnail2_name = $data->thumbnail2;
        if($request->has('thumbnail')){
          if($data->thumbnail){
            if (file_exists(public_path('uploads/original/' . $data->thumbnail))) {
              File::delete(public_path('uploads/original/' . $data->thumbnail));
            } 
          }
          $file = $request->file('thumbnail');
          $product_name = uniqid() . '.' . $file->getClientOriginalExtension();
          $file->move(public_path('uploads/original'), $product_name);
        }
        if($request->has('thumbnail2')){
          if($data->thumbnail2){
            if (file_exists(public_path('uploads/original/' . $data->thumbnail2))) {
              File::delete(public_path('uploads/original/' . $data->thumbnail2));
            } 
          }
          $file = $request->file('thumbnail2');
          $thumbnail2_name = uniqid() . '.' . $file->getClientOriginalExtension();
          $file->move(public_path('uploads/original'), $thumbnail2_name);
        }
        $data->thumbnail = $product_name;
        $data->thumbnail2 = $thumbnail2_name;
        $data->template = $request->template;
        $data->post_type = $request->post_type;
        $data->sub_title = $request->sub_title;
        $data->meta_title = $request->meta_title;
        $data->meta_description = $request->meta_description;
        $data->post_excerpt = $request->post_excerpt;
        $data->post_content = $request->post_content;
        $data->uri = Str::slug($request->uri);
        $data->ordering = $request->ordering;
        $data->is_menu = $request->is_menu;        
        $data->save();
        return redirect()->back()->with('message','Update Successful.');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\Posts\PostTypeModel  $postTypeModel
     * @return \Illuminate\Http\Response
     */
    public function destroy(PostTypeModel $postTypeModel, $posttype, $id)
    {   
        $data = PostTypeModel::find($id);
        if($data->thumbnail){
          if (file_exists(public_path('uploads/original/' . $data->thumbnail))) {
            File::delete(public_path('uploads/original/' . $data->thumbnail));
          } 
        }
        if($data->thumbnail2){
          if (file_exists(public_path('uploads/original/' . $data->thumbnail2))) {
            File::delete(public_path('uploads/original/' . $data->thumbnail2));
          } 
        }
        $data->delete();
        return response()->json([
          'success' => true,
          'message' => 'Posttype deleted successfully'
        ]);
    }

    // Delete Post Thumbnail
    // function delete_posttype_thumb(PostTypeModel $posttypeModel, $id){

    //   $data = PostTypeModel::find($id);
    //   if($data->thumbnail){
    //     if(file_exists(env('PUBLIC_PATH').'uploads/thumbnail/' . $data->thumbnail)){
    //       unlink(env('PUBLIC_PATH').'uploads/thumbnail/' . $data->thumbnail);
    //     }
    //     if(file_exists(env('PUBLIC_PATH').'uploads/original/' . $data->thumbnail)){
    //       unlink(env('PUBLIC_PATH').'uploads/original/' . $data->thumbnail);
    //     }
    //   }
    //   $data->thumbnail = NULL;
    //   $data->save();
    //   return response('Delete Successful.');
    // }


    function delete_posttype_thumb(Request $request, $id){
      $data = PostTypeModel::find($id);
      $fieldname = $request->fieldname;
      $value = $request->value;
      if($data->$fieldname){
        if (file_exists(public_path('uploads/original/' . $value))) {
          File::delete(public_path('uploads/original/' . $value));
        }
      }
      $data->$fieldname = NULL;
      $data->save();
      // return response('Delete Successful.');
      return response()->json([
        'success' => true,
        'message' => 'Image deleted successfully'
      ]);
    }

}
