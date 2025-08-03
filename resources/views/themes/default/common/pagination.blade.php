@if ($paginator->hasPages())
    <div class="uk-margin-medium-top">
        <ul class="uk-pagination uk-flex-center" uk-margin>
            @if ($paginator->onFirstPage())
                <li style="background:var(--bg-black); border-radius:5px; display:flex; align-items:center;">
                    <span uk-pagination-previous class="uk-text-white"></span>
                </li>
            @else
                <li style="background:var(--bg-secondary); border-radius:5px">
                    <a href="{{ $paginator->previousPageUrl() }}" rel="prev" >
                        <span uk-pagination-previous class="uk-text-white"></span>
                    </a>
                </li> 
            @endif
            @foreach ($elements as $element)
                @if (is_string($element))
                    <li><span class="uk-disabled"><span>{{ $element }}</span></span></li>
                @endif
                @if (is_array($element))
                    @foreach ($element as $page => $url)
                        
                        @if ($page == $paginator->currentPage())
                            <li class="uk-active"><a>{{ $page }}</a></li>
                        @else
                            <li class=""><a href="{{ $url }}">{{ $page }}</a></li>
                        @endif
                    @endforeach
                @endif
            @endforeach
            @if ($paginator->hasMorePages())
                <li style="background:var(--bg-secondary); border-radius:5px"><a href="{{ $paginator->nextPageUrl() }}"><span uk-pagination-next class="uk-text-white"></span></a></li>
            @else
                <li style="background:var(--bg-black); border-radius:5px; display:flex; align-items:center;">
                    <span uk-pagination-next class="uk-text-white"></span>
                </li>
            @endif
        </ul>
    </div>
@endif