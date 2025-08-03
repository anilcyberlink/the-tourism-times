<aside id="sidebar_left" class="nano nano-primary affix">
    <style>
        a.accordion-toggle {
            cursor: pointer;
        }
    </style>
    <!-- Start: Sidebar Left Content -->
    <div class="sidebar-left-content nano-content">

        <!-- Start: Sidebar Header -->
        <header class="sidebar-header">

            <!-- Sidebar Widget - Author (hidden)  -->
            <div class="sidebar-widget author-widget hidden">
                <div class="media">
                    <div class="media-body">
                        <div class="media-links">
                            <a href="#" class="sidebar-menu-toggle">User Menu -</a> <a href="#">Logout</a>
                        </div>
                        <div class="media-author">Cyberlink Pvt. Ltd.</div>
                    </div>
                </div>
            </div>
            <!-- Sidebar Widget - Search (hidden) -->
        </header>
        <!-- End: Sidebar Header -->

        <!-- Start: Sidebar Left Menu -->
        <ul class="nav sidebar-menu">
            <li class="sidebar-label pt15"> Menu </li>
            <li class="active">
                <a href="{{ url('admin/dashboard') }}">
                    <span class="glyphicon glyphicon-home"></span>
                    <span class="sidebar-title">Dashboard</span>
                </a>
            </li>


            @if (checkAuth(1))
                <li>
                    <a class="accordion-toggle">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage Posts </span>
                        <span class="caret"></span>
                    </a>
                    <ul class="nav sub-nav">
                        @if (Auth::id() == 1)
                            <li>
                                <a href="{{ url('type/posttype') }}">
                                    <span class="fa fa-arrows"></span>
                                    Post Types
                                </a>
                            </li>
                            {{--<li>
                                <a href="{{ url('admin/postcategory') }}">
                                    <span class="fa fa-arrows"></span>
                                    Post Categories
                                </a>
                            </li>--}}
                        @endif
                        <!-- Post Type List -->

                        @if ($posttype)
                        
                            @foreach ($posttype as $row)
                                <li>
                                    @if(has_posts($row->id))
                                        <a href="{{ url('editor/' . $row->uri) }}">
                                            <span class="">></span>
                                            {{ $row->post_type }}
                                        </a>
                                    @else
                                        <a href="{{ url('type/posttype/'.$row->id.'/edit') }}">
                                            <span class="">></span>
                                            {{ $row->post_type }}
                                        </a>
                                    @endif
                                </li>
                            @endforeach
                        @endif

                    </ul>
                </li>
            @endif
            @if (checkAuth(2))
                <li>
                    <a class="accordion-toggle {{Request::segment(2) == 'newstype' || Request::segment(2) == 'type' || Request::segment(2) == 'all-news' ? 'menu-open':''}}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage News </span>
                        <span class="caret"></span>
                    </a>
                    
                    <ul class="nav sub-nav">
                        @if(Auth::id() == 1 || Auth::user()->hasRole('SuperAdmin'))
                            <li>
                                <a href="{{ url('admin/newstype') }}" class="{{Request::segment(2) == 'newstype'? 'item-selected':''}}">
                                    <span class="fa fa-arrows-h"></span>
                                    <span class="sidebar-title">News Types </span>
                                </a>
                            </li>
                        @endif
                        <li>
                            <a href="{{ url('admin/all-news') }}" class="{{Request::segment(2) == 'all-news'? 'item-selected':''}}">
                                <span class="fa fa-arrows-h"></span>
                                <span class="sidebar-title">News List </span>
                            </a>
                        </li>

                        <!-- News Type List -->
                        @if ($newstype)
                            @foreach ($newstype as $row)
                                <li>
                                    <a href="{{ url('admin/type/' . $row->uri) }}"  class="{{Request::segment(2) == 'type' && Request::segment(3) == $row->uri ? 'item-selected':''}}">
                                        <span class="fa fa-arrows-h"></span>
                                        {{ $row->news_type }}
                                    </a>
                                </li>
                            @endforeach
                        @endif
                    </ul>
                </li>
            @endif


            @if (checkAuth(3))
                <li>
                    <a href="{{ url('admin/advertisement') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage Advertisement </span>
                    </a>
                </li>
            @endif
            @if (checkAuth(4))
                <li class="">
                    <a class="accordion-toggle">
                        <span class="glyphicon glyphicon-user text-info"></span>
                        <span class="sidebar-title"> Manage Users </span>
                        <span class="caret"></span>
                    </a>
                    <ul class="nav sub-nav">
                        <li>
                            <a href="{{ route('user.index') }}">
                                <span class="fa fa fa-arrows-h"></span>
                                Users
                            </a>
                        </li>
                        <li>
                            <a href="{{ route('role.index') }}">
                                <span class="fa fa fa-arrows-h"></span>
                                User Roles
                            </a>
                        </li>
                        {{--<li>
                            <a href="{{ route('adminmenu.index') }}">
                                <span class="fa fa fa-arrows-h"></span>
                                Admin Menus
                            </a>
                        </li>--}}
                    </ul>
                </li>
            @endif

            <!--@if (checkAuth(5))-->
            <!--    <li class="">-->
            <!--        <a class="accordion-toggle">-->
            <!--            <span class="glyphicon glyphicon-user text-info"></span>-->
            <!--            <span class="sidebar-title"> Manage Team </span>-->
            <!--            <span class="caret"></span>-->
            <!--        </a>-->
            <!--        <ul class="nav sub-nav">-->
            <!--            <li>-->
            <!--                <a href="{{ url('admin/contentwriter') }}">-->
            <!--                    <span class="fa fa fa-arrows-h"></span>-->
            <!--                    Team Members-->
            <!--                </a>-->
            <!--            </li>-->
            <!--        </ul>-->
            <!--    </li>-->
            <!--@endif-->

            @if (checkAuth(10))
                <li>
                    <a href="{{ url('admin/tags') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage Tags </span>
                    </a>
                </li>
            @endif
            @if (checkAuth(11))
                <li>
                    <a href="{{ url('admin/comments') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage Comments </span>
                    </a>
                </li>
            @endif
            {{--@if (checkAuth(6))
                <li>
                    <a href="{{ url('admin/media') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Manage Media </span>
                    </a>
                </li>
            @endif--}}

            @if (checkAuth(7))
                <li>
                    <a href="{{ route('news.headlines') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title">Headline News </span>
                    </a>
                </li>
            @endif

            @if (checkAuth(8))
                <li>
                    <a href="{{ route('news.breaking-news') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Latest News </span>
                    </a>
                </li>
            @endif
            
            @if (checkAuth(12))
                <li>
                    <a href="{{ route('news.pending-news') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Verify News 
                            @if(get_pending_news_count() > 0)
                                <span style="background: #d6d6d6; padding: 0 .5rem; border-radius: 50%; color: black;">
                                    {{get_pending_news_count()}}
                                </span>
                            @endif 
                        </span>
                    </a>
                </li>
            @endif
            @if(!Auth::user()->hasRole('SuperAdmin') && Auth::id() != 1)
                <li>
                    <a href="{{ route('news.pending-news') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Pending News 
                            @if(get_pending_news_count() > 0)
                                <span style="background: #d6d6d6; padding: 0 .5rem; border-radius: 50%; color: black;">
                                    {{get_pending_news_count()}}
                                </span>
                            @endif 
                        </span>
                    </a>
                </li>
            @endif
            {{--Auth::user()->hasRole('SuperAdmin')--}}
            @if(Auth::id() != 1)
                <li>
                    <a href="{{ route('news.draft-news') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Draft News 
                            @if(get_draft_news_count() > 0)
                                <span style="background: #d6d6d6; padding: 0 .5rem; border-radius: 50%; color: black;">
                                    {{get_draft_news_count()}}
                                </span>
                            @endif 
                        </span>
                    </a>
                </li>
            @endif

            @if (checkAuth(9))
                <li>
                    <a href="{{ url('admin/settings') }}">
                        <span class="fa fa-dot-circle-o text-info"></span>
                        <span class="sidebar-title"> Settings </span>
                    </a>
                </li>
            @endif
            

    </div>
    <style>
        .item-selected{
            background-color: #191e23;
            color: #00b9eb;
        }
    </style>
</aside>


