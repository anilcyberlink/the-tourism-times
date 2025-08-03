<?php

namespace App\Http\Controllers\AdminControllers\Posts;

use Illuminate\Support\Str;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use App\Models\Posts\PostImageModel;
use Validator;
use Image;

class PostImageController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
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
            // 'file_image' => 'required|image|mimes:jpeg,png,jpg,gif|max:3072|dimensions:max_width=2500,max_height=2000',
            'file_image' => 'required',
        ]);

        $medium_width = env('MEDIUM_WIDTH');
        $medium_height = env('MEDIUM_HEIGHT');

        $req = $request->all();
        
        $fullThumbnailUrl = $request->file_image;
        $relativeThumbnailPath = parse_url($fullThumbnailUrl, PHP_URL_PATH);
        
        // dd($req,$fullThumbnailUrl,$relativeThumbnailPath);

        
        // $file =  $request->file('file_image');
        // if($request->hasfile('file_image')){
        //     $_file = $request->file('file_image')->getClientOriginalName();
        //     $extension = $request->file('file_image')->getClientOriginalExtension();
        //     $_file = explode('.', $_file);            
        //     $file_name = Str::slug($_file[0]) . '-' . Str::random(40) . '.' . $extension;
        //     $destinationPath_medium = public_path('uploads/medium');
        //     $thumbanil_picture = Image::make($file->getRealPath());
        //     $thumbanil_picture->save($destinationPath_medium .'/'. $file_name );           
        // }
        
        $req['post_id'] = $request->post_id;
        $req['file_name'] = $relativeThumbnailPath;
        $req['title'] = $request->title;
        $data = PostImageModel::create($req);

        return redirect()->back()->with('message','Image Upload Successful');
    }

    // public function storeOLD(Request $request)
    // {
    //     $validation = Validator::make($request->all(), [
    //         'file_image' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048'
    //     ]);

    //     if($validation->passes()){

    //     $medium_width = env('MEDIUM_WIDTH');
    //     $medium_height = env('MEDIUM_HEIGHT');

    //     $req = $request->all();
    //     $file =  $request->file('file_image');

    //     if($request->hasfile('file_image')){
    //         $_file = $request->file('file_image')->getClientOriginalName();
    //         $extension = $request->file('file_image')->getClientOriginalExtension();
    //         $_file = explode('.', $_file);            
    //         $file_name = str_slug($_file[0]) . '-' . str_random(40) . '.' . $extension;
    //         $destinationPath_medium = public_path('uploads/medium');
    //         $thumbanil_picture = Image::make($file->getRealPath());
    //         $thumbanil_picture->resize(1000, 1000, function($constraint){
    //             $constraint->aspectRatio();
    //         })->save($destinationPath_medium .'/'. $file_name );           
    //     }
        
    //     $req['post_id'] = $request->post_id;
    //     $req['file_name'] = $file_name;
    //     $data = PostImageModel::create($req);

    //     return redirect()->back()->with('message','Image Upload Successful');
    //      // return response()->json([
    //      //        'message' => 'Image Upload Successfully',
    //      //        'class_name' => 'alert-success'
    //      //    ]);
       
    //     }else{
    //          return response()->json([
    //             'message' => $validation->errors()->all(),
    //             'class_name' => 'alert_danger'
    //         ]);
    //     }

    // }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($post_id,$id)
    {
        $data = PostImageModel::where('id',$id)->first();
        return view('admin.multiple-photo.edit', compact('id','data'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $req = PostImageModel::find($id);
        $post_id = $req->post_id;
        $data = PostImageModel::where('post_id',$post_id)->get();
        $document = "";
        
        $fullThumbnailUrl = $request->file_name;
        $relativeThumbnailPath = parse_url($fullThumbnailUrl, PHP_URL_PATH);
        
        // dd($request->all(),$fullThumbnailUrl,$relativeThumbnailPath);
        
        
        // if($request->hasfile('file_name')){

        //     $req = PostImageModel::find($id);
         
        //      if(file_exists(public_path('uploads/medium/' .  $req->file_name))){
        //         unlink('uploads/medium/' . $req->file_name);
        //     }
          

        //     $doc = $request->file('file_name')->getClientOriginalName();
        //     $extension = $request->file('file_name')->getClientOriginalExtension();
        //     $doc = explode('.', $doc);
        //     $document = Str::slug($doc[0]) . '-' . uniqid() . '.' . $extension;
        //     $request->file('file_name')->move( public_path('uploads/medium/'), $document);

        //     $req->file_name = $document;
        // } 
    
        $req->file_name = $relativeThumbnailPath;
        $req->title = $request->title;
    
        if($req->save()){
             return redirect()->route('admin.multiplephoto',compact('post_id','data'))->with('message','Update Sucessful.');
        }else{
            return "Error";
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $data = PostImageModel::find($id);
        // if($data->file_name){
            
        //     if(file_exists(public_path('uploads/medium/' .  $data->file_name))){
        //         unlink('uploads/medium/' . $data->file_name);
        //     }
            
        // }
        $data->delete();
        return response()->json([
                    'message' => 'Delete Successful!',
                    'class_name' => 'alert-success'
                ]);
    }

    public function upload_form($id){
        $post_id = $id;
        $data = PostImageModel::where('post_id',$id)->get();
        return view('admin.multiple-photo.create', compact('post_id','data'));
    }

}
