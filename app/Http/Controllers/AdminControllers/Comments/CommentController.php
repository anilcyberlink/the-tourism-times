<?php

namespace App\Http\Controllers\AdminControllers\Comments;

use App\Http\Controllers\Controller;
use App\Models\Comments\CommentModel;
use App\Models\News\NewsModel;
use Illuminate\Http\Request;

class CommentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = CommentModel::get();
        return view('admin.comments.index', compact('data'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $news = NewsModel::where('status','1')->get();
        return view('admin.comments.create', compact('news'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'first_name' => 'required',
            'last_name' => 'required',
            'news_id' => 'required',
            'comment' => 'required'
        ]);
        if($request->ajax())
        {
            $data = [
                'first_name' => ucwords($request->first_name),
                'last_name' => ucwords($request->last_name),
                'status' => 0,
            ];
            $data = array_merge($request->all(), $data);
            $result = CommentModel::create($data);
            if($result){
                return response()->json([
                    'success' => true,
                    'message' => 'Comment submitted and pending review.'
                ]);
            }
            else{
                return response()->json([
                    'error' => true,
                    'message' => 'Failed to post comment. Please try again.'
                ]);
            }
        }
        $request->validate([
            'status' => 'required',
        ]);
        $data = [
            'first_name' => ucwords($request->first_name),
            'last_name' => ucwords($request->last_name),
        ];
        $data = array_merge($request->all(), $data);
        $result = CommentModel::create($data);
        if($result){
            return redirect()->route('comments.index')->with('message','Comment created successful.');
        }
        else{
            return "Error";
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        $data = CommentModel::findOrFail($id);
        $news = NewsModel::where('status','1')->get();
        return view('admin.comments.edit', compact('data','news'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $request->validate([
            'first_name' => 'required',
            'last_name' => 'required',
            'news_id' => 'required',
            'status' => 'required',
            'comment' => 'required'
        ]);
        $data = CommentModel::findOrFail($id);

        $data->first_name = ucwords($request->first_name);
        $data->last_name = ucwords($request->last_name);
        $data->comment = ucwords($request->comment);
        $data->status = $request->status;
        $result = $data->update();
        if($result)
        {
            return redirect()->route('comments.index')->with('message','Comment updated successful.');
        }
        else{
            return "Error";
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $data = CommentModel::findOrFail($id);
        $data->delete();
        return response('Delete Successful.');
    }
}
