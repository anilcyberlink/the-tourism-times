<?php

namespace App\Http\Controllers\AdminControllers\News;

use App\Models\Tags\Tag;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;
use App\Models\News\NewsTypeModel;
use App\Models\News\NewsCategoryModel;
use App\Models\News\NewsModel;
use App\Models\News\ContentWriterModel;
use App\Models\Authors\AuthorModel;
use App\User;
use Image;

class NewsController extends Controller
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
        // List Template
        $fileList = scandir(resource_path('views/themes/default/'));
        $filterArray = $this->filter_template($fileList);
        
        $filename = array();
        foreach ($filterArray as $filterArr) {
          $filename[] = $this->remove_extention($filterArr);
      }
      $file1 = array('single'=>'Choose Template');
      $file1 = array();
      foreach ($filename as $file) {
          $file1[$file] = $file;
      }
      $templates = $file1; 

      /**/
      $ordering = NewsModel::max('ordering');
      $_ordering = 0;
      if( $ordering ){
        $_ordering = $ordering + 1;
    }

    $newtype = NewsTypeModel::all();
    // $content_writers = ContentWriterModel::all();
    $content_writers = get_content_writers_by_users();
    $category = NewsCategoryModel::all();
    $news_tags = Tag::where('status','1')->get();
    return view('admin.news.create', compact('newtype','category','templates','content_writers','_ordering','news_tags'));
}

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        // return $request;
        $request->validate([
            'news_title'=>'required',
            'news_type'=> 'required',
            // 'date'=> 'required',
            // 'content_writer'=> 'required',
        ]);
        // $medium_width = env('MEDIUM_WIDTH');
        // $medium_height = env('MEDIUM_HEIGHT');

        $data = $request->all();
        // dd($data);

        // $file =  $request->file('news_thumbnail');
        $thumb_name = '';
        $banner_name = '';
        // if($request->hasfile('news_thumbnail')){
        //     $thumb = $request->file('news_thumbnail')->getClientOriginalName();
        //     $extension = $request->file('news_thumbnail')->getClientOriginalExtension();
        //     $thumb = explode('.', $thumb);
        //     $thumb_name = Str::slug($thumb[0]) . '-' . Str::random(40) . '.' . $extension;
            
        //     $destinationPath_medium = public_path('uploads/medium');
        //     $destinationOriginal = public_path('uploads/original');

        //     $thumb_picture = Image::make($file->getRealPath());
        //     $width = Image::make($file->getRealPath())->width();
        //     $height = Image::make($file->getRealPath())->height();      
            
        //      /*Upload Original Image*/
        //     $thumb_picture->save($destinationOriginal .'/'. $thumb_name ); 
            
        //     $thumb_picture->resize($medium_width, $medium_height, function($constraint){
        //         $constraint->aspectRatio();
        //     })->save($destinationPath_medium .'/'. $thumb_name ); 

           
        // }
        
        // if($request->hasfile('news_thumbnail')){
        //     $file = $request->file('news_thumbnail');
        //     $thumb_name = uniqid() . '.' . $file->getClientOriginalExtension();
        //     $file->move(public_path('uploads/original'), $thumb_name);
        // }
        
        $fullThumbnailUrl = $request->news_thumbnail;
        $relativeThumbnailPath = parse_url($fullThumbnailUrl, PHP_URL_PATH);
        $data['news_thumbnail'] = $relativeThumbnailPath;
        
        // if($request->hasfile('news_banner')){
        //     $file = $request->file('news_banner');
        //     $banner_name = uniqid() . '.' . $file->getClientOriginalExtension();
        //     $file->move(public_path('uploads/original'), $banner_name);
        // }
        
        $fullBannerUrl = $request->news_banner;
        $relativeBannerPath = parse_url($fullBannerUrl, PHP_URL_PATH);
        $data['news_banner'] = $relativeBannerPath;
// dd($data, $relativeBannerPath ,$relativeThumbnailPath);
        if($request->news_type){
         $data['news_type'] = implode(',',$request->news_type);
     }
     if($request->news_category){
         $data['news_category'] = implode(',',$request->news_category);
     }

     if($request->author == NULL){
        $data['author'] = "";
    }
    $data['uri'] = time() . rand(5000000,90000000);
    
     $data['is_specialnews'] = '0';
    if($request->is_specialnews == '1'){
        $old_specialnews = NewsModel::where('is_specialnews','1')->orderBy('ordering','asc')->first();
        $count = NewsModel::where('is_specialnews','1')->count();

        // if( $old_specialnews && $count >= 5){
        //     $oldid = $old_specialnews->id;
        //     $old_data = NewsModel::find($oldid);
        //     $old_data->is_specialnews = '0';
        //     $old_data->save();
        // }
        $data['is_specialnews'] = $request->is_specialnews;
    }
    
     if($request->is_specialnews == '2'){
          $old_specialnews = NewsModel::where('is_specialnews','2')->orderBy('ordering','asc')->first();
          $count = NewsModel::where('is_specialnews','2')->count();
          if( $old_specialnews && $count >= 6){
          $oldid = $old_specialnews->id;
          $old_data = NewsModel::find($oldid);
          $old_data->is_specialnews = '0';
          $old_data->save();
          }
          $data['is_specialnews'] = $request->is_specialnews;
    }

    if($request->is_headline == '1'){
        $old_headlinenews = NewsModel::where('is_headline','1')->orderBy('ordering','asc')->first();
        $count = NewsModel::where('is_headline','1')->count();

        if( $old_headlinenews && $count >= 3){
            $oldid = $old_headlinenews->id;
            $old_data = NewsModel::find($oldid);
            $old_data->is_headline = '0';
            $old_data->save();
        }
        $data['is_headline'] = $request->is_headline;
    }
    
    $result = NewsModel::create($data);
    $last_id = $result->id;

    $url = url()->current();
    $_url = explode('/',$url);
    $new_type = $_url[5];
    
    /*****Attach******/
    $_data = NewsModel::find($last_id);
    $_data->newstype()->attach($request->news_type);
    $_data->tags()->attach($request->news_tags);
    /*****************/

    if($result){       
       return  redirect('admin/type/'. $new_type)->with('message','News Created Successfully.');
    //   return  redirect('admin/type/' . $new_type . '/' . $last_id . '/edit')->with('message','News Post Successful.');
   }else{
    return "Error";
}

}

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
    public function edit($newstype,$id)
    {
        $_data = NewsModel::find($id);

        $check_newstype = array();
        foreach ($_data->newstype as $value) {
          $check_newstype[] = $value->pivot->newstype_id;
        } 
        $check_newstags = array();
        foreach ($_data->tags as $value) {
          $check_newstags[] = $value->pivot->tag_id;
        }  
        $fileList = scandir(resource_path('views/themes/default/'));
        $filterArray = $this->filter_template($fileList);
        
        $filename = array();
        foreach ($filterArray as $filterArr) {
          $filename[] = $this->remove_extention($filterArr);
      }
      $file1 = array('single'=>'Choose Template');
      $file1 = array();
      foreach ($filename as $file) {
          $file1[$file] = $file;
      }
      $templates = $file1; 

      /**/
      $ordering = NewsModel::max('ordering');
      $_ordering = 0;
      if( $ordering ){
        $_ordering = $ordering + 1;
    }

    $url = url()->current();
    $_url = explode('/',$url);
    $new_type = $_url[5];

    $data = NewsModel::find($id);
    $newtype = NewsTypeModel::all();
    // $content_writers = ContentWriterModel::all();
    $content_writers = get_content_writers_by_users();
    $category = NewsCategoryModel::all();
    
    $_newstype = explode(",",$data->news_type);
    $_newscategory = explode(",",$data->news_category);
    $news_tags = Tag::where('status','1')->get();
    return view('admin.news.edit', compact('data','newtype','category','content_writers' ,'_newstype','_newscategory','check_newstype','news_tags','check_newstags'));
}

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $newstype, $id)
    {  
        $request->validate([
            'news_title'=>'required',
            'news_type'=> 'required',         
            // 'date'=> 'required',
            // 'content_writer'=> 'required',
        ]);

        $medium_width = env('MEDIUM_WIDTH');
        $medium_height = env('MEDIUM_HEIGHT');

        $data = NewsModel::find($id); 
        // $file =  $request->file('news_thumbnail');
        
        // $submittedUrl = $request->news_thumbnail;
        // $submittedFilename = basename($submittedUrl);
        // $oldFilename = $data->news_thumbnail;

        // $banner_name = $data->news_banner;
        // if($request->hasfile('news_thumbnail')){
        //     $data = NewsModel::find($id);  
        //     if($data->news_thumbnail){

        //         if(file_exists(public_path('uploads/medium/' .  $data->news_thumbnail))){
        //             unlink('uploads/medium/' . $data->news_thumbnail);
        //         }
        //         if(file_exists(public_path('uploads/original/' .  $data->news_thumbnail))){
        //             unlink('uploads/original/' . $data->news_thumbnail);
        //         }

        //     }
        //     $thumb = $request->file('news_thumbnail')->getClientOriginalName();
        //     $extension = $request->file('news_thumbnail')->getClientOriginalExtension();
        //     $thumb = explode('.', $thumb);
        //     $thumb_name = Str::slug($thumb[0]) . '-' . Str::random(40) . '.' . $extension;
            
        //     $destinationPath_medium = public_path('uploads/medium');
        //     $destinationOriginal = public_path('uploads/original');
            
        //     $thumb_picture = Image::make($file->getRealPath());
        //     $width = Image::make($file->getRealPath())->width();
        //     $height = Image::make($file->getRealPath())->height();
            
        //      /* upload original image */
        //     $thumb_picture->save($destinationOriginal .'/'. $thumb_name ); 
            
        //     $thumb_picture->resize($medium_width, $medium_height, function($constraint){
        //         $constraint->aspectRatio();
        //     })->save($destinationPath_medium .'/'. $thumb_name ); 
        

        //     $data->news_thumbnail = $thumb_name;
        // }   
        // if($request->has('news_thumbnail')){
        //     if($data->news_thumbnail){
        //         if (file_exists(public_path('uploads/original/' . $data->news_thumbnail))) {
        //             File::delete(public_path('uploads/original/' . $data->news_thumbnail));
        //         } 
        //     }
        //     $file = $request->file('news_thumbnail');
        //     $thumb_name = uniqid() . '.' . $file->getClientOriginalExtension();
        //     $file->move(public_path('uploads/original'), $thumb_name);
        //     $data->news_thumbnail = $thumb_name;
        // }
        // if ($submittedFilename && $submittedFilename !== $oldFilename) {
        //     // dd('testssssss');
        //     $submittedPath = parse_url($submittedUrl, PHP_URL_PATH);
        //     $sourcePath = public_path($submittedPath);
        //     $targetFolder = public_path('uploads/original');
        //     $newFilename = uniqid() . '.' . pathinfo($submittedFilename, PATHINFO_EXTENSION);
        //     $targetPath = $targetFolder . '/' . $newFilename;
        
        //     // Delete old thumbnail if exists
        //     if ($oldFilename && file_exists(public_path('uploads/original/' . $oldFilename))) {
        //         File::delete(public_path('uploads/original/' . $oldFilename));
        //     }
        
        //     // Copy new file if exists
        //     if (file_exists($sourcePath)) {
        //         if (!file_exists($targetFolder)) {
        //             mkdir($targetFolder, 0755, true);
        //         }
        
        //         copy($sourcePath, $targetPath);
        
        //         // Save new filename
        //         $data->news_thumbnail = $newFilename;
        //     }
        // }
            // dd('testssssssyyyyyyyyyyyyy');
        // if($request->has('news_banner')){
        //     if($data->news_banner){
        //         if (file_exists(public_path('uploads/original/' . $data->news_banner))) {
        //             File::delete(public_path('uploads/original/' . $data->news_banner));
        //         } 
        //     }
        //     $file = $request->file('news_banner');
        //     $banner_name = uniqid() . '.' . $file->getClientOriginalExtension();
        //     $file->move(public_path('uploads/original'), $banner_name);
        //     $data->news_banner = $banner_name;
        // }
        
        $fullBannerUrl = $request->news_banner;
        $relativeBannerPath = parse_url($fullBannerUrl, PHP_URL_PATH);
        
        $fullThumbnailUrl = $request->news_thumbnail;
        $relativeThumbnailPath = parse_url($fullThumbnailUrl, PHP_URL_PATH);
        
// dd($request->all(),$relativeThumbnailPath , $relativeBannerPath);
        
        $data->news_banner = $relativeBannerPath;
        $data->news_thumbnail = $relativeThumbnailPath;
        
        if($request->author == NULL){
            $data->author = "";
        }else{
            $data->author = $request->author;
        }
        $data->status = $request->status;
        $data->published = $request->published;
        $data->is_draft = $request->is_draft;
        $data->content_writer = $request->content_writer;
        $data->news_title = $request->news_title;
        $data->sub_title = $request->sub_title;
        $data->supporting_title = $request->supporting_title;
        $data->news_content = \Mews\Purifier\Facades\Purifier::clean($request->news_content);
        $data->news_excerpt = $request->news_excerpt; 
        $data->thumbnail_caption = $request->thumbnail_caption; 
        $data->banner_caption = $request->banner_caption; 

        if($request->news_type){
             $data->news_type = implode(',',$request->news_type);
         }
        if($request->news_category){
             $data->news_category = implode(',',$request->news_category);
        }
        $data->video_status = ($request->video_status)?$request->video_status:'0';       
        $data->ordering = $request->ordering;      
        $data->meta_keyword = $request->meta_keyword;
        $data->meta_description = $request->meta_description;
        $data->meta_title = $request->meta_title;
        $data->custom_link = $request->custom_link;
        $data->date = $request->date;
        $data->hour = $request->hour;
        $data->minute = $request->minute;
        $data->is_headline = ($request->is_headline)?$request->is_headline:'0';
        $data->is_breaking_news = ($request->is_breaking_news)?$request->is_breaking_news:'0';
        $data->news_video = $request->news_video;
        
        $data->thumbnail_status = ($request->thumbnail_status)?$request->thumbnail_status:'0';
        
         /*****Dettach******/
        $_data = NewsModel::find($id);
        $_data->newstype()->detach();
        $_data->newstype()->attach($request->news_type);
        $_data->tags()->detach();
        $_data->tags()->attach($request->news_tags);
        /*****************/
        
        $data->is_specialnews = '0';
       if($request->is_specialnews == '1'){
           
        //   $old_specialnews = NewsModel::where('is_specialnews','1')->orderBy('ordering','asc')->first();
        //   $count =  NewsModel::where('is_specialnews','1')->whereNot('id',$data->id)->count();
        //   if( $old_specialnews && $count > 3){
        //       $oldid = $old_specialnews->id;
        //       $old_data = NewsModel::find($oldid);
        //       $old_data->is_specialnews = '0';
        //       $old_data->save();
        //   }
          $data->is_specialnews = $request->is_specialnews;
          
        }
        if($request->is_specialnews == '2'){
            
            $old_specialnews = NewsModel::where('is_specialnews','2')->orderBy('ordering','asc')->first();
            $count =  NewsModel::where('is_specialnews','2')->count();
            if( $old_specialnews && $count >= 6){
            $oldid = $old_specialnews->id;
            $old_data = NewsModel::find($oldid);
            $old_data->is_specialnews = '0';
            $old_data->save();
            }
            $data->is_specialnews = $request->is_specialnews;
        }
        if($request->is_headline == '1'){
            $old_headlinenews = NewsModel::where('is_headline','1')->orderBy('ordering','asc')->first();
            $count =  NewsModel::where('is_headline','1')->whereNot('id',$data->id)->count();
            if( $old_headlinenews && $count >= 3){
                $oldid = $old_headlinenews->id;
                $old_data = NewsModel::find($oldid);
                $old_data->is_headline = '0';
                $old_data->save();
            }
            $data->is_headline = $request->is_headline;
        }
        $url = url()->current();
        $_url = explode('/',$url);
        $new_type = $_url[5];
        if($data->save()){
            return  redirect('admin/type/'. $new_type)->with('message','Updated Sucessfully.');
            // return redirect()->back()->with('message','Updated Sucessfully.');
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($newstype,$id)
    {
        $data = NewsModel::find($id);
        // if($data->news_thumbnail){
        //     if (file_exists(public_path('uploads/original/' . $data->news_thumbnail))) {
        //         File::delete(public_path('uploads/original/' . $data->news_thumbnail));
        //     }
        //     // if(file_exists(public_path('uploads/medium/' .  $data->news_thumbnail))){
        //     //     unlink('uploads/medium/' . $data->news_thumbnail );
        //     // }
        //     // if(file_exists(public_path('uploads/original/' .  $data->news_thumbnail))){
        //     //     unlink('uploads/original/' . $data->news_thumbnail );
        //     // }
        // }
        // if($data->news_banner){
        //     if (file_exists(public_path('uploads/original/' . $data->news_banner))) {
        //         File::delete(public_path('uploads/original/' . $data->news_banner));
        //     }
        // }
        /*****Dettach******/
        $_data = NewsModel::find($id);
        $_data->newstype()->detach();
        /********/
         
        $data->delete();
        //return 'Are you sure to delete?';
        // return response('Delete Successful.');
        return response()->json([
            'success' => true,
            'message' => 'News deleted successfully'
        ]);
    }

    public function news_list($newstype){
        $uri = NewsTypeModel::where('uri',$newstype)->first();
        $newstype_id = $uri['id'];
        if(Auth::id() == 1 || Auth::user()->hasRole('SuperAdmin')){
            $data=NewsTypeModel::find($newstype_id)->news()->orderBy('ordering','desc')->get();
        }
        else{
            $data=NewsTypeModel::find($newstype_id)->news()->where('content_writer', Auth::id())->orderBy('ordering','desc')->get();
        }
        return view('admin.news.index', compact('data'));
    }

    public function all_list(){
        if(Auth::id() == 1 || Auth::user()->hasRole('SuperAdmin'))
        {
            $data=NewsModel::orderBy('ordering','desc')->get();
            // $data=NewsModel::latest('ordering')->get();
        }
        else{
            $data=NewsModel::where('content_writer', Auth::id())->orderBy('ordering','desc')->get();
        }
        return view('admin.news.all_list', compact('data'));
    }

     // Filter Template
    private function filter_template($template){
        $tmpl = array();
        if(!empty($template)){
            foreach($template as $tmp){
                if(strpos($tmp, "template-") !== false){
                    $tmpl[] = $tmp;
                }   
            }
        }
        return $tmpl;
    }

     // Remove Extention
    private function remove_extention($filename){
        $exp = explode('.',$filename);
        $file = $exp[0];
        return $file;
    }

     // Return Post Type uri
    private function getNewsTypeId($uri){
        $data = NewsTypeModel::where('uri',$uri)->first();
        return $data;
    }

        // Delete Post Thumbnail
    function delete_news_thumbnail(NewsModel $newsModel, $id){
        $data = NewsModel::find($id);
        // if($data->news_thumbnail){
        //     if (file_exists(public_path('uploads/original/' . $data->news_thumbnail))) {
        //         File::delete(public_path('uploads/original/' . $data->news_thumbnail));
        //     }
        //     // if(file_exists(public_path('uploads/medium/' .  $data->news_thumbnail))){
        //     //     unlink('uploads/medium/' . $data->news_thumbnail);
        //     // }
        //     // if(file_exists(public_path('uploads/original/' .  $data->news_thumbnail))){
        //     //     unlink('uploads/original/' . $data->news_thumbnail);
        //     // }
        // }
        $data->news_thumbnail = NULL;
        $data->save();
        // return response('Thumbnail Delete Successful.');
        return response()->json([
            'success' => true,
            'message' => 'Thumbnail removed successfully'
        ]);
    }
    function delete_news_banner(NewsModel $newsModel, $id){
        $data = NewsModel::find($id);
        // if($data->news_banner){
        //     if (file_exists(public_path('uploads/original/' . $data->news_banner))) {
        //         File::delete(public_path('uploads/original/' . $data->news_banner));
        //     }
        // }
        $data->news_banner = NULL;
        $data->save();
        // return response('Banner Delete Successful.');
        return response()->json([
            'success' => true,
            'message' => 'Banner removed successfully'
        ]);
    }

function headlines(){
    // $data = NewsModel::where('is_specialnews','2')->orderBy('ordering','desc')->get();
    $data = NewsModel::where('is_headline','1')->orderBy('ordering','desc')->get();
    return view('admin.custom.headline_news', compact('data'));
}

function breaking_news(){
    $data = NewsModel::where('is_specialnews','1')->orderBy('ordering','desc')->get();
    return view('admin.custom.breaking_news', compact('data'));
}

function pending_news(){
    if(Auth::id() == 1 || Auth::user()->hasRole('SuperAdmin'))
    {
        $data = NewsModel::where(['status'=>'0','published' => '1'])->orderBy('ordering','desc')->get();
        return view('admin.custom.verify_news', compact('data'));
    }
    else{
        $data = NewsModel::where(['status'=>'0','published' => '1', 'content_writer' => Auth::id()])->orderBy('ordering','desc')->get();
        return view('admin.custom.pending_news', compact('data'));
    }
}
function draft_news(){
    $data = NewsModel::where(['status'=>'0','is_draft' => '1','content_writer' => Auth::id()])->orderBy('ordering','desc')->get();
    return view('admin.custom.draft_news', compact('data'));
}

function news_status(Request $request,$type,$id){
    try{
        $data = NewsModel::find($id);
        if($data->status == 0){
           $data['status'] = '1';
        }
        else if($data->status == 1){
            $data['status'] = '0';
        }
        $data->save();
        $count = NewsModel::where(['status'=>'0','published' => '1'])->count();
        // return "Success!";
        return response()->json([
            'success' => true,
            'message' => 'Status updated successfully',
            'count' => $count
        ]);
    }catch(\Exception $e)
    {
        return response()->json([
            'error' => true,
            'message' => 'Status not updated'
        ]);
    }
}



}
