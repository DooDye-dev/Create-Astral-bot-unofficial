$( function() {

( function() {
	var $content = $( '#mw-content-text' );
	var advanceFrame = function( parentElem, parentSelector ) {
		var curFrame = parentElem.querySelector( parentSelector + ' > .animated-active' );
		$( curFrame ).removeClass( 'animated-active' );
		var $nextFrame = $( curFrame && curFrame.nextElementSibling || parentElem.firstElementChild );
		return $nextFrame.addClass( 'animated-active' );
	};
	
	var hidden; 
	if ( typeof document.hidden !== 'undefined' ) {
		hidden = 'hidden';
	} else if ( typeof document.msHidden !== 'undefined' ) {
		hidden = 'msHidden';
	} else if ( typeof document.webkitHidden !== 'undefined' ) {
		hidden = 'webkitHidden';
	}
	
	setInterval( function() {
		if ( hidden && document[hidden] ) {
			return;
		}
		$content.find( '.animated' ).each( function() {
			if ( $( this ).hasClass( 'animated-paused' ) ) {
				return;
			}
			
			var $nextFrame = advanceFrame( this, '.animated' );
			if ( $nextFrame.hasClass( 'animated-subframe' ) ) {
				advanceFrame( $nextFrame[0], '.animated-subframe' );
			}
		} );
	}, 2000 );
}() );

$( '#mw-content-text' ).on( 'mouseenter mouseleave', '.animated-container, .mcui', function( e ) {
	$( this ).find( '.animated' ).toggleClass( 'animated-paused', e.type === 'mouseenter' );
} );

} );

$(function() {
'use strict';
(window.updateTooltips = function() {
	var escapeChars = { '\\&': '&#38;', '<': '&#60;', '>': '&#62;' };
	var escape = function(text) {
		return text.replace(/\\\\/g, '&#92;')
			.replace(/\\&|[<>]/g, function(char) { return escapeChars[char]; });
	};
	var $tooltip = $();
	var $win = $(window), winWidth, winHeight, width, height;
	
	$(document.body).on({
		'mouseenter.minetip': function(e) {
			$tooltip.remove();
			
			var $elem = $(this), title = $elem.attr('data-minetip-title');
			var rich = $elem.attr('data-minetip-html');
			var force = $elem.attr('data-minetip-force') === 'true';
			if (title === undefined) {
				title = $elem.attr('title');
				if (title !== undefined) {
					title = $.trim(title.replace(/&/g, '\\&'));
					$elem.attr('data-minetip-title', title);
				}
			}
			
			if (title === undefined || title !== '' && title.replace(/&([0-9a-fl-or])/g, '') === '') {
				var childElem = $elem[0], childTitle;
				do {
					if (childElem.hasAttribute('title')) {
						childTitle = childElem.title;
					}
					childElem = childElem.firstChild;
				} while(childElem && childElem.nodeType === 1);
				if (childTitle === undefined && rich === undefined && !force) {
					return;
				}
				
				if (!title) {
					title = '';
				}
				if (childTitle !== undefined) {
					title += $.trim(childTitle.replace(/&/g, '\\&'));
				}
				
				$elem.attr('data-minetip-title', title);
			}
			
			if (!$elem.data('minetip-ready')) {
				$elem.find('[title]').addBack().removeAttr('title');
				$elem.data('minetip-ready', true);
			}
			
			if (title === '' && rich === undefined && !force) {
				return;
			}
			if (title === undefined) {
				title = '';
			}
			
			var content = '<span class="minetip-title format-7">&7' + escape(title) + '&r</span>';
			
			var description = $.trim($elem.attr('data-minetip-text'));
			if (description) {
				description = escape(description).replace(/\\\//g, '&#47;');
				content += '<span class="minetip-description format-7">&7' + description.replace(/\//g, '<br>') + '&r</span>';
			}
			var richDescription = $elem.attr('data-minetip-html');
			if (richDescription) {
				content += '<span class="minetip-description format-7">' + richDescription + '&r</span>';
			}
			
			while (content.search(/&[0-9a-fl-o]/) > -1) {
				content = content.replace(/&([0-9a-fl-o])(.*?)(&r|$)/g, '<span class="format-$1">$2</span>&r');
			}
			content = content.replace(/&r/g, '');
			
			$tooltip = $('<div id="minetip-tooltip">');
			$tooltip.html(content).appendTo('body');
			
			winWidth = $win.width();
			winHeight = $win.height();
			width = $tooltip.outerWidth(true);
			height = $tooltip.outerHeight(true);
			
			$elem.trigger('mousemove', e);
		},
		'mousemove.minetip': function(e, trigger) {
			if (!$tooltip.length) {
				$(this).trigger('mouseenter');
				return;
			}
			
			e = trigger || e;
			
			var top = e.clientY - 34;
			var left = e.clientX + 14;
			
			if (left + width > winWidth) {
				left -= width + 36;
			}
			
			if (left < 0) {
				left = 0;
				top -= height - 22;
				
				if (top < 0) {
					top += height + 47;
				}
			} else if (top < 0) {
				top = 0;
			} else if (top + height > winHeight) {
				top = winHeight - height;
			}
			
			$tooltip.css({ top: top, left: left });
		},
		'mouseleave.minetip': function() {
			if (!$tooltip.length) {
				return;
			}
			
			$tooltip.remove();
			$tooltip = $();
		}
	}, '.minetip, .invslot-item');
}());
});
