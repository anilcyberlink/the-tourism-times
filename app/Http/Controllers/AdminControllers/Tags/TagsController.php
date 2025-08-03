<?php

namespace App\Http\Controllers\AdminControllers\Tags;

use App\Http\Controllers\Controller;
use App\Models\Tags\Tag;
use Illuminate\Http\Request;

class TagsController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = Tag::get();
        return view('admin.tags.index',compact('data'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('admin.tags.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|unique:tags,title',
            'status' => 'required'
        ]);
        $data = [
            'title' => format_tags($request->title),
            'status' => $request->status
        ];
        $result = Tag::create($data);
        if($result){
            return redirect()->route('tags.index')->with('message','Tag created successful.');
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
        $data = Tag::findOrFail($id);
        $news = $data->news;
        return view('admin.tags.list',compact('data','news'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit($id)
    {
        $data = Tag::findOrFail($id);
        return view('admin.tags.edit', compact('data'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $request->validate([
            'title' => 'required|unique:tags,title,' . $id,
            'status' => 'required'
        ]);
        $data = Tag::findOrFail($id);

        $data->title = format_tags($request->title);
        $data->status = $request->status;
        $result = $data->update();
        if($result)
        {
            return redirect()->route('tags.index')->with('message','Tag updated successful.');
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
        $data = Tag::findOrFail($id);
        $data->delete();

        return response('Delete Successful.');
    }
}
