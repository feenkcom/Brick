Class {
	#name : #BrMenuWithScripterExamples,
	#superclass : #Object,
	#traits : 'TBlDevScripterExamples',
	#classTraits : 'TBlDevScripterExamples classTrait',
	#category : #'Brick-Examples-Menu'
}

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> actionElement: anActionElement hasForegroundColor: aColor [
	| aSize |
	aSize := anActionElement menuModel labelModel text size.

	^ ((anActionElement query // #'menu--label')
		@ [ :eachLabel | 
			(eachLabel text from: 1 to: aSize)
				hasAttributeSuchThat: [ :anAttribute | 
					anAttribute class = BlTextForegroundAttribute
						and: [ anAttribute paint = aColor ] ] ])
		isNotEmpty
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> buttonWithContextMenu [
	<gtExample>
	<return: #BrFrame>
	^ self buttonWithContextMenu: BrMenuExamples new menuItems
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> buttonWithContextMenu: aMenuStencil [
	<gtExample>
	^ BrFrame new
		matchParent;
		border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
		addChild: (BlElement new
			size: 10@10;
			id: #'outside-click';
			background: (Color lightGray alpha: 0.5);
			constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignLeft.
					c frame vertical alignTop ]);
		addChild: (BrButton new
				aptitude: BrGlamorousButtonWithLabelAptitude;
				id: #'menu-context-menu-button';
				label: 'Context menu';
				constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignCenter.
					c frame vertical alignCenter ];
				addAptitude: (BrGlamorousWithExplicitContextMenuAptitude
						menu: aMenuStencil))
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithContextMenuAndTooltip [
	<gtExample>
	<return: #BrFrame>
	| anElement aButton |
	anElement := self buttonWithContextMenu.
	aButton := (anElement query // #'menu-context-menu-button') anyOne.
	aButton
		addAptitude: (BrGlamorousWithExplicitTooltipAptitude
				text: BrMenuExamples new tooltipLongString).

	^ anElement
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> buttonWithContextMenuWithPinnableSubmenu [
	<gtExample>
	<return: #BrFrame>
	| anElement |
	anElement := self
			buttonWithContextMenu: BrMenuExamples new menuItemsWithPinnableSubmenu.

	anElement
		when: BrPopoverWhoToPinToEvent
		do: [ :anEvent | 
			anEvent
				consumed: true;
				anchorElement: anElement ].

	self
		assert: (anElement eventDispatcher
				hasEventHandlerSuchThat: [ :each | each class = BrPopoverAnchorWithPinnedElementHandler ])
				not.

	^ anElement
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> buttonWithContextMenuWithoutMouseEventHandler [
	<gtExample>
	| aMenuItems aFrame aButton |
	aMenuItems := BrMenuExamples new menuItems.
	aMenuItems beListElementType.
	aMenuItems items first select.
	aFrame := self buttonWithContextMenu: aMenuItems.
	aButton := (aFrame query // #'menu-context-menu-button') anyOne.
	aButton beFocusable.
	aButton requestFocus.
	aButton aptitude
		findActor: BrGlamorousWithExplicitContextMenuAptitude
		ifFound: [ :anAptitude | anAptitude withoutMouseEventHandler ]
		ifNone: [ 
			NotFound
				signalFor: BrGlamorousWithExplicitContextMenuAptitude
				in: aButton ].
	
	^ aFrame
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> buttonWithDropdown [
	<gtExample>
	<return: #BrFrame>
	^ self buttonWithDropdownMenu: BrMenuExamples new menuItems
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithDropdownAndTooltip [
	<gtExample>
	<return: #BrFrame>
	| anElement aButton |
	anElement := self buttonWithDropdown.
	aButton := (anElement query // #'menu-dropdown-button') anyOne.
	aButton
		addAptitude: (BrGlamorousWithExplicitTooltipAptitude
				text: BrMenuExamples new tooltipLongString).

	^ anElement
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> buttonWithDropdownExplicitDecoratedMenu [
	<gtExample>
	<return: #BrFrame>
	^ self
		buttonWithDropdownMenu: BrMenuExamples new explicitDecoratedMenuWithButtons
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> buttonWithDropdownExplicitMenu [
	<gtExample>
	<return: #BrFrame>
	^ self buttonWithDropdownMenu: BrMenuExamples new explicitMenuWithWithButtons
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> buttonWithDropdownMenu: aMenuStencil [
	<gtExample>
	^ BrFrame new
		matchParent;
		border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
		addChild: (BlElement new
			size: 10@10;
			id: #'outside-click';
			background: (Color lightGray alpha: 0.5);
			constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignLeft.
					c frame vertical alignTop ]);
		addChild: (BrButton new
				aptitude: BrGlamorousButtonWithLabelAptitude;
				id: #'menu-dropdown-button';
				label: 'Dropdown';
				constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignCenter.
					c frame vertical alignCenterAt: 0.1 ];
				addAptitude: (BrGlamorousWithExplicitDropdownAptitude
						handle: [ BrButton new
								id: #'menu-dropdown-handle';
								aptitude: BrGlamorousButtonWithLabelAptitude - BrGlamorousButtonExteriorAptitude;
								label: 'Dropdown' ]
						menu: aMenuStencil))
]

{ #category : #'examples - selection' }
BrMenuWithScripterExamples >> buttonWithSelectedListItemDropdown [
	<gtExample>
	| aMenuItems aFrame aButton |
	aMenuItems := BrMenuExamples new menuItems.
	aMenuItems beListElementType.
	aMenuItems items first select.
	aFrame := self buttonWithDropdownMenu: aMenuItems.
	aButton := (aFrame query // #'menu-dropdown-button') anyOne.
	aButton beFocusable.
	aButton requestFocus.
	aButton aptitude
		findActor: BrGlamorousWithExplicitDropdownAptitude
		ifFound: [ :anAptitude | anAptitude withGainFocusOnShow ]
		ifNone: [ 
			NotFound
				signalFor: BrGlamorousWithExplicitDropdownAptitude
				in: aButton ].
	
	^ aFrame
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> buttonWithStreamingItemsContextMenu [
	<gtExample>
	<return: #BrFrame>
	| anElement |
	anElement := self
			buttonWithContextMenu: BrMenuExamples new menuStreamingItems.

	anElement
		when: BrPopoverWhoToPinToEvent
		do: [ :anEvent | 
			anEvent
				consumed: true;
				anchorElement: anElement ].

	self
		assert: (anElement eventDispatcher
				hasEventHandlerSuchThat: [ :each | each class = BrPopoverAnchorWithPinnedElementHandler ])
				not.

	^ anElement
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltip [
	<gtExample>
	<return: #BrFrame>
	^ self buttonWithTooltipMenu: BrMenuExamples new menuItems
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltipKeymap [
	<gtExample>
	<return: #BrFrame>
	^ self
		buttonWithTooltipLabel: BrMenuExamples new tooltipLongString
		shortcut: $o meta shift asString
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltipLabel: aLabelString shortcut: aShortcutString [
	<gtExample>
	^ BrFrame new
		matchParent;
		border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
		addChild: (BlElement new
			size: 10@10;
			id: #'outside-click';
			background: (Color lightGray alpha: 0.5);
			constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignLeft.
					c frame vertical alignTop ]);
		addChild: (BrButton new
				aptitude: BrGlamorousButtonWithLabelAptitude;
				id: #'menu-tooltip-button';
				label: 'Tooltip';
				constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignCenter.
					c frame vertical alignCenter ];
				addAptitude: (BrGlamorousWithExplicitTooltipAptitude
						text: aLabelString shortcut: aShortcutString))
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltipLabelItem [
	<gtExample>
	<return: #BrFrame>
	^ self buttonWithTooltipMenu: BrMenuExamples new menuLabelItem
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltipLongString [
	<gtExample>
	<return: #BrFrame>
	^ self
		buttonWithTooltipLabel: BrMenuExamples new tooltipLongString
		shortcut: 'F5'
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> buttonWithTooltipMenu: aMenuStencil [
	<gtExample>
	^ BrFrame new
		matchParent;
		border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
		addChild: (BlElement new
			size: 10@10;
			id: #'outside-click';
			background: (Color lightGray alpha: 0.5);
			constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignLeft.
					c frame vertical alignTop ]);
		addChild: (BrButton new
				aptitude: BrGlamorousButtonWithLabelAptitude;
				id: #'menu-tooltip-button';
				label: 'Tooltip';
				constraintsDo: [ :c | 
					c margin: (BlInsets all: 10).
					c frame horizontal alignCenter.
					c frame vertical alignCenter ];
				addAptitude: (BrGlamorousWithExplicitTooltipAptitude
						menu: aMenuStencil))
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> buttonWithTooltipWithoutMouseEventHandler [
	<gtExample>
	| aMenuItems aFrame aButton |
	aMenuItems := BrMenuExamples new menuItems.
	aMenuItems beListElementType.
	aMenuItems items first select.
	aFrame := self buttonWithTooltipMenu: aMenuItems.
	aButton := (aFrame query // #'menu-tooltip-button') anyOne.
	aButton beFocusable.
	aButton requestFocus.
	aButton aptitude
		findActor: BrGlamorousWithExplicitTooltipAptitude
		ifFound: [ :anAptitude | anAptitude withoutMouseEventHandler ]
		ifNone: [ 
			NotFound
				signalFor: BrGlamorousWithExplicitTooltipAptitude
				in: aButton ].
	
	^ aFrame
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithContextMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter anAnchorElement aClickPosition |
	aScripter := self displayButtonWithContextMenu.

	aScripter menuStep
		openContextMenu;
		/ #'menu-context-menu-button';
		play.

	anAnchorElement := (aScripter root query // #'menu-context-menu-button') anyOne.
	self assert: anAnchorElement isNotNil.
	aClickPosition := anAnchorElement bounds inSpace center.

	aScripter menuStep
		assertMenuContainerExist;
		assertHandleCenterInSpacePosition: aClickPosition;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> clickButtonWithContextMenuAndTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverButtonWithContextMenuAndTooltip.

	aScripter menuStep
		openContextMenu;
		// #'menu-context-menu-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithContextMenuWithPinnableSubmenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter anAnchorElement aClickPosition |
	aScripter := self displayButtonWithContextMenuWithPinnableSubmenu.

	aScripter menuStep
		openContextMenu;
		/ #'menu-context-menu-button';
		play.

	anAnchorElement := (aScripter root query // #'menu-context-menu-button') anyOne.
	self assert: anAnchorElement isNotNil.
	aClickPosition := anAnchorElement bounds inSpace center.

	aScripter menuStep
		assertMenuContainerExist;
		assertHandleCenterInSpacePosition: aClickPosition;
		play.

	aScripter menuStep
		hoverMenuItemWithId: #'menu--pinnable-item';
		onPopover;
		play.

	self
		assert: (aScripter element eventDispatcher
				hasEventHandlerSuchThat: [ :each | each class = BrPopoverAnchorWithPinnedElementHandler ])
				not.

	aScripter menuStep
		clickMenuItemWithId: #'menu--pinnable-item';
		onPopover;
		play.

	self
		assert: (aScripter element eventDispatcher
				hasEventHandlerSuchThat: [ :each | each class = BrPopoverAnchorWithPinnedElementHandler ]).

	aScripter menuStep
		assertClosedMenuContainer;
		play.

	aScripter assert
		exists;
		onSpaceRoot;
		// #'menu--click-to-hideall';
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithContextMenuWithPinnableSubmenu_closeUsingCloseButton [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithContextMenuWithPinnableSubmenu.

	aScripter assert
		exists;
		onSpaceRoot;
		// #'menu--click-to-hideall';
		play.

	aScripter menuStep
		clickPinnedElementCloseButton;
		onSpaceRoot;
		play.

	aScripter assert
		notExists;
		onSpaceRoot;
		// #'menu--click-to-hideall';
		play.

	self
		assert: (aScripter element eventDispatcher
				hasEventHandlerSuchThat: [ :each | each class = BrPopoverAnchorWithPinnedElementHandler ])
				not.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickButtonWithDropdown [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithDropdown.

	aScripter click
		label: 'Open dropdown';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> clickButtonWithDropdownAndTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverButtonWithDropdownAndTooltip.

	aScripter menuStep
		openDropdown;
		// #'menu-dropdown-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickButtonWithDropdownExplicitDecoratedMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithDropdownExplicitDecoratedMenu.

	aScripter click
		label: 'Open dropdown';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickButtonWithDropdownExplicitMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithDropdownExplicitMenu.

	aScripter click
		label: 'Open dropdown';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithStreamingItemsContextMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter anAnchorElement aClickPosition |
	aScripter := self displayButtonWithStreamingItemsContextMenu.

	aScripter menuStep
		openContextMenu;
		/ #'menu-context-menu-button';
		play.

	anAnchorElement := (aScripter root query // #'menu-context-menu-button') anyOne.
	self assert: anAnchorElement isNotNil.
	aClickPosition := anAnchorElement bounds inSpace center.

	aScripter menuStep
		assertMenuContainerExist;
		assertHandleCenterInSpacePosition: aClickPosition;
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithStreamingItemsContextMenu_hoverThreeItems [
	<gtExample>
	<return: #BlScripter>
	| aScripter aListElement |
	aScripter := self clickButtonWithStreamingItemsContextMenu.

	aScripter menuStep
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 8);
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 9);
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 10);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 7);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 8);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 9);
		assertSelectedMenuItem: (#'menu--item' asBlocElementId indexed: 10);
		onPopover;
		play.

	aListElement := (aScripter root query // BrMenuItemsListElement) anyOne.
	self assert: aListElement isNotNil.
	self
		assert: aListElement menuModel selectedItem
		equals: (aScripter root query // (#'menu--item' asBlocElementId indexed: 10)) anyOne menuModel.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> clickButtonWithStreamingItemsContextMenu_hoverThreeItems_closeAndReopen [
	<gtExample>
	<return: #BlScripter>
	| aScripter aListElement |
	aScripter := self clickButtonWithStreamingItemsContextMenu_hoverThreeItems.

	aScripter menuStep
		assertMenuContainerExist;
		play.
	aScripter click
		// #'outside-click';
		play.
	aScripter menuStep
		assertClosedMenuContainer;
		play.
	aScripter menuStep
		openContextMenu;
		/ #'menu-context-menu-button';
		play.

	aScripter menuStep
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 8);
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 9);
		hoverMenuItemWithId: (#'menu--item' asBlocElementId indexed: 10);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 7);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 8);
		assertDeselectedMenuItem: (#'menu--item' asBlocElementId indexed: 9);
		assertSelectedMenuItem: (#'menu--item' asBlocElementId indexed: 10);
		onPopover;
		play.

	aListElement := (aScripter root query // BrMenuItemsListElement) anyOne.
	self assert: aListElement isNotNil.
	self
		assert: aListElement menuModel selectedItem
		equals: (aScripter root query // (#'menu--item' asBlocElementId indexed: 10)) anyOne
				menuModel.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickDropdownHandle [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithDropdown.

	aScripter click
		label: 'Click dropdown handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		onChildAt: 1;
		play.

	aScripter assert
		label: 'Assert dropdown is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter assert
		label: 'Assert empty dropdown aptitude caches';
		do: [ :aButton | 
			aButton aptitude
				findActor: BrGlamorousWithExplicitDropdownAptitude
				ifFound: [ :anAptitude | 
					self
						assert: anAptitude menuContainer elementCache isEmpty
						description: [ 'Menu container cache must be empty: {1}'
								format: {anAptitude menuContainer elementCache} ] ]
				ifNone: [ AssertionFailure signal: 'Dropdown aptitude must exist' ] ];
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickDropdownInDropdownHandle [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickElementWithDropdownInDropdown.

	aScripter click
		label: 'Click dropdown handle';
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert dropdown handle does not exist';
		notExists;
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert one dropdown is opened';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 1;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert complex submenu is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-in-submenu';
		play.

	aScripter assert
		label: 'Assert dropdown has no other submenus';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickElementWithDropdownInDropdown [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverComplexSubmenu.

	aScripter click
		label: 'Display dropdown-in-dropdown';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-in-submenu';
		play.

	aScripter assert
		label: 'Assert two dropdowns are opened';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 2;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has one submenu';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 1;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> clickPasteMenuItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithDropdown.

	aScripter mouseMoveOver
		label: 'Hover paste menu item';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-paste-item';
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter click
		label: 'Click paste menu item';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-paste-item';
		play.

	aScripter assert
		label: 'Assert dropdown is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayTabGroupWithButtonDropdownMenu.

	aScripter menuStep
		openDropdownWithId: #'menu-dropdown-button';
		assertMenuContainerExist: 1;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemFour [
	"In this case clicking on the menu item, the tab `Two` is selected
	and anchor dispatches dropdown-hide-wish. The menu therefore should not open again
	once the tab `One` is selected."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuItemId anAnchorElement |
	aScripter := self clickTabGroupWithButtonDropdownMenu.

	aMenuItemId := #'menu-item-four'.
	anAnchorElement := (aScripter root query // #'menu-dropdown-button') anyOne.
	self assert: anAnchorElement isNotNil.

	aScripter menuStep
		hoverMenuItemWithId: aMenuItemId;
		assertMenuContainerExist: 1;
		clickMenuItemWithId: aMenuItemId;
		assertClosedMenuContainer;
		assertPermanentlyHiddenDropdownInElement: anAnchorElement;
		assertDropdownContainerHasEmptyElementCacheInElement: anAnchorElement;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemFour_switchBackToTabOne [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickTabGroupWithButtonDropdownMenu_clickItemFour.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-one';
		play.

	aScripter menuStep
		assertClosedMenuContainer;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemOne [
	"In this case clicking on the menu item, the tab `Two` is selected
	and menu item explicitly set do-not-hide-on-click property. 
	The menu therefore should open again once the tab `One` is selected."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuItemId anAnchorElement |
	aScripter := self clickTabGroupWithButtonDropdownMenu.

	aMenuItemId := #'menu-item-one'.
	anAnchorElement := (aScripter root query // #'menu-dropdown-button') anyOne.
	self assert: anAnchorElement isNotNil.

	aScripter menuStep
		hoverMenuItemWithId: aMenuItemId;
		assertMenuContainerExist: 1;
		clickMenuItemWithId: aMenuItemId;
		assertClosedMenuContainer;
		assertTemporarilyHiddenDropdownInElement: anAnchorElement;
		assertDropdownElementCacheSize: 2 inElement: anAnchorElement;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemOne_switchBackToTabOne [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickTabGroupWithButtonDropdownMenu_clickItemOne.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-one';
		play.

	aScripter menuStep
		assertMenuContainerExist: 1;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemThree [
	"In this case clicking on the menu item, the tab `Two` is selected
	and menu item element fires dropdown-hide-wish. The menu therefore should not open again
	once the tab `One` is selected."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuItemId anAnchorElement |
	aScripter := self clickTabGroupWithButtonDropdownMenu.

	aMenuItemId := #'menu-item-three'.
	anAnchorElement := (aScripter root query // #'menu-dropdown-button') anyOne.
	self assert: anAnchorElement isNotNil.

	aScripter menuStep
		hoverMenuItemWithId: aMenuItemId;
		assertMenuContainerExist: 1;
		clickMenuItemWithId: aMenuItemId;
		assertClosedMenuContainer;
		assertPermanentlyHiddenDropdownInElement: anAnchorElement;
		assertDropdownContainerHasEmptyElementCacheInElement: anAnchorElement;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemThree_switchBackToTabOne [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickTabGroupWithButtonDropdownMenu_clickItemThree.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-one';
		play.

	aScripter menuStep
		assertClosedMenuContainer;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemTwo [
	"In this case clicking on the menu item, the tab `Two` is selected
	and menu item calls hide-all. The menu therefore should not open again
	once the tab `One` is selected."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuItemId anAnchorElement |
	aScripter := self clickTabGroupWithButtonDropdownMenu.

	aMenuItemId := #'menu-item-two'.
	anAnchorElement := (aScripter root query // #'menu-dropdown-button') anyOne.
	self assert: anAnchorElement isNotNil.

	aScripter menuStep
		hoverMenuItemWithId: aMenuItemId;
		assertMenuContainerExist: 1;
		clickMenuItemWithId: aMenuItemId;
		assertClosedMenuContainer;
		assertPermanentlyHiddenDropdownInElement: anAnchorElement;
		assertDropdownContainerHasEmptyElementCacheInElement: anAnchorElement;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_clickItemTwo_switchBackToTabOne [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickTabGroupWithButtonDropdownMenu_clickItemTwo.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-one';
		play.

	aScripter menuStep
		assertClosedMenuContainer;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_switchToTabTwo [
	"In this case clicking on the tab `Two`, the menu is closed and should not open again
	once the tab `One` is selected."

	<gtExample>
	<return: #BlScripter>
	| aScripter anAnchorElement |
	aScripter := self clickTabGroupWithButtonDropdownMenu.

	anAnchorElement := (aScripter root query // #'menu-dropdown-button') anyOne.
	self assert: anAnchorElement isNotNil.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-two';
		play.

	aScripter menuStep
		assertClosedMenuContainer;
		assertPermanentlyHiddenDropdownInElement: anAnchorElement;
		assertDropdownContainerHasEmptyElementCacheInElement: anAnchorElement;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> clickTabGroupWithButtonDropdownMenu_switchToTabTwo_switchBackToTabOne [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickTabGroupWithButtonDropdownMenu_switchToTabTwo.

	aScripter click
		label: 'Switch back to tab one';
		// #'tab-one';
		play.

	aScripter menuStep
		assertClosedMenuContainer;
		onMenuContainer;
		play.

	^ aScripter
]

{ #category : #'examples - transformation' }
BrMenuWithScripterExamples >> clickTransformedContainerWithContextMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter anAnchorElement anAnchorCenterPosition anEventPosition |
	aScripter := self displayTransformedContainerWithContextMenu.

	aScripter menuStep prepareSteppedLayoutContextMenuLastStateAnalyzer
		// #'menu-anchor';
		play.

	aScripter menuStep
		openContextMenu;
		// #'menu-anchor';
		play.

	anAnchorElement := (aScripter root query // #'menu-anchor') anyOne.
	self assert: anAnchorElement isNotNil.
	anAnchorCenterPosition := anAnchorElement space root
			localPointToMine: anAnchorElement bounds center
			fromChild: anAnchorElement.

	anEventPosition := aScripter events
			detect: [ :each | each isKindOf: BlMouseUpEvent ]
			ifFound: [ :anEvent | anEvent position ]
			ifNone: [ nil ].

	self assert: anEventPosition isNotNil.
	self
		assert: (anAnchorCenterPosition closeTo: anEventPosition precision: 0.0001).

	aScripter menuStep
		assertMenuContainerExist;
		flag: 'I am not sure why the position is not more precise. Ideally, we do not need #roundDownTo:.';
		assertHandleCenterInSpacePosition: (anEventPosition roundDownTo: 1);
		play.

	^ aScripter
]

{ #category : #'examples - scripter' }
BrMenuWithScripterExamples >> contextMenuElementWithMenuModel: aMenuModel [
	^ BrFrame new
		exact: 50 @ 50;
		geometry: BlCircleGeometry new;
		background: BrGlamorousColors errorBackgroundColor;
		addAptitude: (BrGlamorousWithExplicitContextMenuAptitude menu: aMenuModel)
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> dispatchDropdownShowWishToButtonWithDropdown [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithDropdown.

	aScripter do
		label: 'Dispatch dropdown show wish';
		block: [ :aButton | aButton dispatchEvent: (BrDropdownShowWish new anchor: aButton) ];
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		value: [ :aMenuContainer | aMenuContainer childrenCount ] equals: 2;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> displayButtonWithContextMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithContextMenu ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuAndTooltip [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithContextMenuAndTooltip ]
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuWithPinnableSubmenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithContextMenuWithPinnableSubmenu ]
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuWithoutMouseEventHandler [
	<gtExample>
	| aScripter |
	aScripter := self
			scripterWithElement: [ self buttonWithContextMenuWithoutMouseEventHandler ].

	self assert: (aScripter root query // #'menu-context-menu-button') anyOne isFocused.
	
	^ aScripter
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuWithoutMouseEventHandler_explicitlyShowWithMouseEvent [
	<gtExample>
	| aScripter aPoint aRectangle |
	aScripter := self displayButtonWithContextMenuWithoutMouseEventHandler.

	aScripter do
		label: 'Explicitly show context menu';
		block: [ :theButton | 
			theButton aptitude
				findActor: BrGlamorousWithExplicitContextMenuAptitude
				ifFound: [ :anAptitude | anAptitude showDueTo: (BlMouseEvent new position: 100@150) ]
				ifNone: [ NotFound
						signalFor: BrGlamorousWithExplicitContextMenuAptitude
						in: theButton ] ];
		// #'menu-context-menu-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.
	
	aPoint := 100@150.
	aRectangle := Rectangle 
		origin: (aPoint - (BrMenuConstants handleExtent / 2)) 
		extent: BrMenuConstants handleExtent.
		
	aScripter menuStep
		assertMenuContainerLayoutAnchorBounds: aRectangle;
		assertMenuContainerHandleGlobalCenterPosition: aRectangle center;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuWithoutMouseEventHandler_explicitlyShowWithoutMouseEvent [
	<gtExample>
	| aScripter aButton aPoint aRectangle |
	aScripter := self displayButtonWithContextMenuWithoutMouseEventHandler.

	aScripter do
		label: 'Explicitly show context menu';
		block: [ :theButton | 
			theButton aptitude
				findActor: BrGlamorousWithExplicitContextMenuAptitude
				ifFound: [ :anAptitude | anAptitude showDueTo: nil ]
				ifNone: [ NotFound
						signalFor: BrGlamorousWithExplicitContextMenuAptitude
						in: theButton ] ];
		// #'menu-context-menu-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.
		
	aButton := (aScripter root query // #'menu-context-menu-button') anyOne.
	aPoint := aButton bounds inSpace topLeft.
	aRectangle := Rectangle 
		origin: (aPoint - (BrMenuConstants handleExtent / 2)) 
		extent: BrMenuConstants handleExtent.
		
	aScripter menuStep
		assertMenuContainerLayoutAnchorBounds: aRectangle;
		assertMenuContainerHandleGlobalCenterPosition: aRectangle center;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithContextMenuWithoutMouseEventHandler_secondaryClick [
	"The context menu must not display because there is no mouse event handler to display it."

	<gtExample>
	| aScripter |
	aScripter := self displayButtonWithContextMenuWithoutMouseEventHandler.

	aScripter menuStep
		openContextMenu;
		assertClosedMenuContainer;
		// #'menu-context-menu-button';
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> displayButtonWithDropdown [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithDropdown ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithDropdownAndTooltip [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithDropdownAndTooltip ]
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> displayButtonWithDropdownExplicitDecoratedMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithDropdownExplicitDecoratedMenu ]
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> displayButtonWithDropdownExplicitMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithDropdownExplicitMenu ]
]

{ #category : #'examples - selection' }
BrMenuWithScripterExamples >> displayButtonWithSelectedListItemDropdown [
	<gtExample>
	| aScripter |
	aScripter := self
			scripterWithElement: [ self buttonWithSelectedListItemDropdown ].

	self assert: (aScripter root query // #'menu-dropdown-button') anyOne isFocused.
	
	^ aScripter
]

{ #category : #'examples - selection' }
BrMenuWithScripterExamples >> displayButtonWithSelectedListItemDropdown_displayDropdown [
	<gtExample>
	| aScripter |
	aScripter := self displayButtonWithSelectedListItemDropdown.

	aScripter menuStep
		openDropdownWithId: #'menu-dropdown-button';
		assertMenuContainerExist;
		play.

	aScripter menuStep
		assertMenuContainerChildrenCount: 2;
		assertMenuContainerHasFocus;
		assertSelectedMenuItem: #'menu-inline-message-item';
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - context menu' }
BrMenuWithScripterExamples >> displayButtonWithStreamingItemsContextMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithStreamingItemsContextMenu ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithTooltip [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithTooltip ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithTooltipKeymap [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithTooltipKeymap ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithTooltipLabelItem [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithTooltipLabelItem ]
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> displayButtonWithTooltipLongString [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self buttonWithTooltipLongString ]
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithTooltipWithoutMouseEventHandler [
	<gtExample>
	| aScripter |
	aScripter := self
			scripterWithElement: [ self buttonWithTooltipWithoutMouseEventHandler ].

	self assert: (aScripter root query // #'menu-tooltip-button') anyOne isFocused.
	
	^ aScripter
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithTooltipWithoutMouseEventHandler_explicitlyShowWithoutMouseEvent [
	<gtExample>
	| aScripter |
	aScripter := self displayButtonWithTooltipWithoutMouseEventHandler.

	aScripter do
		label: 'Explicitly show tooltip';
		block: [ :aButton |  ];
		// #'menu-tooltip-button';
		onChildFromBlock: [ :aButton | 
			aButton aptitude
				findActor: BrGlamorousWithExplicitTooltipAptitude
				ifFound: [ :anAptitude | anAptitude showDueTo: nil ]
				ifNone: [ NotFound
						signalFor: BrGlamorousWithExplicitTooltipAptitude
						in: aButton ] ];
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - mouse event handler' }
BrMenuWithScripterExamples >> displayButtonWithTooltipWithoutMouseEventHandler_hoverButton [
	"The tooltip must not display because there is no mouse event handler to display it."

	<gtExample>
	| aScripter |
	aScripter := self displayButtonWithTooltipWithoutMouseEventHandler.

	aScripter menuStep
		displayTooltip;
		assertClosedMenuContainer;
		// #'menu-tooltip-button';
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			scripterWithElement: [ self focusedButtonWithFocusableDropdown ].

	self assert: (aScripter root query // #'menu-dropdown-button') anyOne isFocused.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_displayDropdown [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown.

	aScripter menuStep
		openDropdownWithId: #'menu-dropdown-button';
		assertMenuContainerExist;
		play.

	aScripter menuStep
		assertMenuContainerChildrenCount: 2;
		assertMenuContainerHasFocus;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_displayDropdown.

	aScripter menuStep
		label: 'Select inline message';
		assertMenuContainerHasFocus;
		assertDeselectedMenuItem: #'menu-inline-message-item';
		nextMenuItemKeyPress;
		assertSelectedMenuItem: #'menu-inline-message-item';
		assertMenuContainerChildrenCount: 3;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem2 [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_nextMenuItem.

	aScripter menuStep
		label: 'Select extract temporary';
		assertMenuContainerHasFocus;
		assertSelectedMenuItem: #'menu-inline-message-item';
		assertDeselectedMenuItem: #'menu-extract-temporary-item';
		nextMenuItemKeyPress;
		assertSelectedMenuItem: #'menu-extract-temporary-item';
		assertDeselectedMenuItem: #'menu-inline-message-item';
		assertMenuContainerChildrenCount: 3;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem2_actOnItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_nextMenuItem2.

	aScripter menuStep
		label: 'Press enter on extract temporary item';
		actOnMenuItemKeyPress;
		assertMenuContainerHasFocus;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem3 [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_nextMenuItem2.

	aScripter menuStep
		label: 'Select cut';
		assertMenuContainerHasFocus;
		assertSelectedMenuItem: #'menu-extract-temporary-item';
		assertDeselectedMenuItem: #'menu-cut-item';
		nextMenuItemKeyPress;
		assertSelectedMenuItem: #'menu-cut-item';
		assertDeselectedMenuItem: #'menu-extract-temporary-item';
		assertDeselectedMenuItem: #'menu-inline-message-item';
		assertMenuContainerChildrenCount: 2;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem3_actOnItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_nextMenuItem3.

	aScripter menuStep
		label: 'Press enter on cut item';
		actOnMenuItemKeyPress;
		assertClosedMenuContainer;
		play.

	aScripter assert
		satisfies: [ :aButton | aButton isFocused ]
			description: [ :aButton | 
				'Dropdown button must be focused after dropdown close action: {1}'
					format: {aButton} ];
		// #'menu-dropdown-button';
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> displayFocusedButtonWithFocusableDropdown_nextMenuItem_nextSubmenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayFocusedButtonWithFocusableDropdown_nextMenuItem.

	aScripter menuStep
		label: 'Select inline message submenu';
		assertMenuContainerHasFocus;
		assertSelectedMenuItem: #'menu-inline-message-item';
		assertDeselectedMenuItem: #'menu-extract-temporary-item';
		nextSubmenuKeyPress;
		assertDeselectedMenuItem: #'menu-extract-temporary-item';
		assertSelectedMenuItem: #'menu-inline-message-item';
		assertMenuContainerChildrenCount: 3;
		onPopover;
		play.

	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> displayTabGroupWithButtonDropdownMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self tabGroupWithButtonDropdownMenu ]
]

{ #category : #'examples - transformation' }
BrMenuWithScripterExamples >> displayTransformedContainerWithContextMenu [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithElement: [ self transformedContainerWithContextMenu ]
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> dragPinnableComplexSubmenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverComplexSubmenu.

	aScripter mouseMoveOver
		label: 'Hover pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	(aScripter mouseDragBy: -300 @ -400)
		label: 'Drag pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter assert
		label: 'Assert dragged menu element exists';
		exists;
		onSpaceRoot;
		// #'menu--pinned-handle';
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> dragPinnableExplicitDecoratedMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithDropdownExplicitDecoratedMenu.

	aScripter mouseMoveOver
		label: 'Hover pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	(aScripter mouseDragBy: -200 @ 100)
		label: 'Drag pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter assert
		label: 'Assert dragged menu element exists';
		exists;
		onSpaceRoot;
		// #'menu--pinned-handle';
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> dragPinnableExplicitMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithDropdownExplicitMenu.

	aScripter mouseMoveOver
		label: 'Hover pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	(aScripter mouseDragBy: -200 @ 100)
		label: 'Drag pinnable handle';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu--pinned-handle';
		play.

	aScripter assert
		label: 'Assert dropdown is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aScripter assert
		label: 'Assert dragged menu element exists';
		exists;
		onSpaceRoot;
		// #'menu--pinned-handle';
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> fireDropdownHideWishFromDropdownInDropdownSubmenuElement [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickElementWithDropdownInDropdown.

	aScripter do
		label: 'Fire dropdown hide wish event';
		block: [ :anElement | anElement fireEvent: BrDropdownHideWish new ];
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert one dropdown is opened';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 1;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 3;
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert menu-in-submenu dropdown has zero (cached) submenus';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 0;
		onSpaceRoot;
		// #'menu-in-submenu';
		play.

	aScripter assert
		label: 'Assert menu-in-submenu dropdown has zero cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 0;
		onSpaceRoot;
		// #'menu-in-submenu';
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> fireDropdownHideWishFromSubmenuElement [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverComplexSubmenu.

	aScripter do
		label: 'Fire dropdown hide wish event';
		block: [ :anElement | anElement fireEvent: BrDropdownHideWish new ];
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-in-outside-click';
		play.

	aScripter assert
		label: 'Assert all dropdowns are closed';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 0;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has zero cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - keyboard navigation' }
BrMenuWithScripterExamples >> focusedButtonWithFocusableDropdown [
	<gtExample>
	<return: #BrFrame>
	| aMenuItems aFrame aButton |
	aMenuItems := BrMenuExamples new menuItems.
	aMenuItems beListElementType.
	aFrame := self buttonWithDropdownMenu: aMenuItems.
	aButton := (aFrame query // #'menu-dropdown-button') anyOne.
	aButton beFocusable.
	aButton requestFocus.
	aButton aptitude
		findActor: BrGlamorousWithExplicitDropdownAptitude
		ifFound: [ :anAptitude | anAptitude withGainFocusOnShow ]
		ifNone: [ NotFound
				signalFor: BrGlamorousWithExplicitDropdownAptitude
				in: aButton ].

	^ aFrame
]

{ #category : #examples }
BrMenuWithScripterExamples >> hoverButtonWhileDropdownIsOpen [
	<gtExample>
	<return: #BlScripter>
	| aScripter aButton aDropdown aTooltip |
	aScripter := self displayButtonWithDropdownAndTooltip.
	aButton := (aScripter element query // #'menu-dropdown-button') anyOne.
	aDropdown := aButton aptitude
			findActor: BrGlamorousWithExplicitDropdownAptitude.
	aTooltip := aButton aptitude findActor: BrGlamorousWithExplicitTooltipAptitude.
	aDropdown withoutHandle.

	aScripter click
		label: 'Open the dropdown';
		// #'menu-dropdown-button';
		play.
	self assert: aDropdown visible.

	aScripter mouseMoveOver
		label: 'Move away from the button';
		// #'outside-click';
		play.
	aScripter mouseMoveOver
		label: 'Hover over the button while the dropdown is open';
		// #'menu-dropdown-button';
		play.
	self assert: aDropdown visible.
	aScripter assert
		label: 'The tooltip stays hidden while the dropdown is open';
		value: [ aTooltip visible ] equals: false;
		play.

	aScripter mouseMoveOver
		label: 'Leave the button before closing the dropdown';
		// #'outside-click';
		play.
	aScripter click
		label: 'Close the dropdown';
		// #'outside-click';
		play.
	self assert: aDropdown visible not.
	aScripter mouseMoveOver
		label: 'Hover over the button after the dropdown closes';
		// #'menu-dropdown-button';
		play.
	aScripter assert
		label: 'The tooltip appears on a new hover after closing the dropdown';
		value: [ aTooltip visible ] equals: true;
		play.
	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithContextMenuAndTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithContextMenuAndTooltip.

	aScripter menuStep
		displayTooltip;
		// #'menu-context-menu-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithDropdownAndTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithDropdownAndTooltip.

	aScripter menuStep
		displayTooltip;
		// #'menu-dropdown-button';
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithTooltip.

	aScripter mouseMoveOver
		label: 'Hover button with tooltip';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert tooltip is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithTooltipInsideOpenDropdown [
	<gtExample>
	<return: #BlScripter>
	| aMenu aScripter |
	aMenu := BrMenuExplicit new
			stencil: [ BrButton new
					id: #'nested-tooltip-button';
					aptitude: BrGlamorousButtonWithLabelAptitude;
					label: 'Menu action';
					addAptitude: (BrGlamorousWithExplicitTooltipAptitude text: 'About this action');
					yourself ];
			yourself.
	aScripter := self scripterWithElement: [ self buttonWithDropdownMenu: aMenu ].
	aScripter menuStep
		openDropdown;
		// #'menu-dropdown-button';
		play.
	aScripter menuStep
		assertMenuContainerExist;
		play.

	aScripter mouseMoveOver
		label: 'Hover over the button inside the open dropdown';
		onSpaceRoot;
		// #'nested-tooltip-button';
		play.
	aScripter menuStep
		assertMenuContainerExist: 2;
		play.
	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithTooltipKeymap [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayButtonWithTooltipKeymap.

	aScripter menuStep
		displayTooltip;
		/ BrButton;
		play.

	aScripter menuStep
		assertMenuContainerExist;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithTooltipLabelItem [
	"The tooltip label is not fully visible, because the default 
	preferred child width weight is 0.3. It does not fit in this case.
	Users can use BrWithExplicitTooltipAptitude class>>#text: to use the whole window width."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuElement aLabelElement aMenuContainer |
	aScripter := self displayButtonWithTooltipLabelItem.

	aScripter mouseMoveOver
		label: 'Hover button with tooltip';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert tooltip is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aMenuElement := (aScripter root query // #'menu-label-item') anyOne.
	aLabelElement := (aScripter root query // #'menu-label-item' // #label) anyOne.
	aMenuContainer := (aScripter root query // BrMenuSteppedElement) anyOne.
	self assert: aMenuElement width < aLabelElement width.
	self assert: aMenuElement width < aMenuContainer width.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverButtonWithTooltipLongString [
	"The tooltip label is fully visible, because the preferred child width weight is 1.0. 
	Users can use BrWithExplicitTooltipAptitude class>>#menu: to use default preferred child weight."

	<gtExample>
	<return: #BlScripter>
	| aScripter aMenuElement aLabelElement aMenuContainer |
	aScripter := self displayButtonWithTooltipLongString.

	aScripter mouseMoveOver
		label: 'Hover button with tooltip';
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert tooltip is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	aMenuElement := (aScripter root query // BrMenuLabelItemElement) anyOne.
	aLabelElement := (aScripter root query // BrMenuLabelItemElement // #label)
			anyOne.
	aMenuContainer := (aScripter root query // BrMenuSteppedElement) anyOne.
	self assert: aMenuElement width > aLabelElement width.
	self assert: aMenuElement width < aMenuContainer width.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverComplexSubmenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickButtonWithDropdown.

	aScripter mouseMoveOver
		label: 'Display submenu';
		onSpaceRoot;
		// BrMenuSteppedElement;
		// #'menu-complex-submenu';
		play.

	aScripter assert
		label: 'Assert dropdown is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverPasteItemKeepingTheSecondDropdownOpened [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self clickElementWithDropdownInDropdown.

	aScripter mouseMoveOver
		label: 'Move mouse to Paste menu item';
		onSpaceRoot;
		// #'menu-paste-item';
		play.

	aScripter assert
		label: 'Assert dropdown handle does not exist';
		notExists;
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert one dropdown is opened';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 1;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has one (cached) submenu';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 1;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverPasteItemKeepingTheSecondDropdownOpened_clickOutside [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverPasteItemKeepingTheSecondDropdownOpened.

	aScripter click
		label: 'Move mouse to Paste menu item';
		// #'outside-click';
		play.

	aScripter assert
		label: 'Assert dropdown handle does not exist';
		notExists;
		onSpaceRoot;
		// #'menu-dropdown-handle';
		play.

	aScripter assert
		label: 'Assert all dropdowns are closed';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 0;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has zero cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverPasteItemKeepingTheSecondDropdownOpened_hoverBackComplexSubmenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverPasteItemKeepingTheSecondDropdownOpened.

	aScripter mouseMoveOver
		label: 'Move mouse to Paste menu item';
		onSpaceRoot;
		// #'menu-complex-submenu';
		play.

	aScripter assert
		label: 'Assert dropdown handle exists';
		exists;
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert two dropdowns are opened';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 2;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has one (cached) submenu';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 1;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverPasteItemKeepingTheSecondDropdownOpened_hoverBackComplexSubmenu_clickOutside [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			hoverPasteItemKeepingTheSecondDropdownOpened_hoverBackComplexSubmenu.

	aScripter click
		label: 'Click outside of all menu elements';
		// #'outside-click';
		play.

	aScripter assert
		label: 'Assert dropdown handle does not exist';
		notExists;
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert all dropdowns are closed';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 0;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has zero (cached) submenus';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown has zero cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	^ aScripter
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> hoverPasteItemKeepingTheSecondDropdownOpened_hoverBackComplexSubmenu_clickOutsideInnerMenu [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			hoverPasteItemKeepingTheSecondDropdownOpened_hoverBackComplexSubmenu.

	aScripter click
		label: 'Click outside of inner menu elements';
		onSpaceRoot;
		// #'menu-in-outside-click';
		play.

	aScripter assert
		label: 'Assert dropdown handle does not exist';
		notExists;
		onSpaceRoot;
		// #'menu-in-submenu-handle';
		play.

	aScripter assert
		label: 'Assert one dropdown is closed';
		value: [ :aRootElement | (aRootElement query // BrMenuSteppedElement) result size ]
			equals: 1;
		onSpaceRoot;
		play.

	aScripter assert
		label: 'Assert dropdown has zero (cached) submenus';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 0;
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert dropdown has some cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 3;
		/ BrButton;
		play.

	aScripter assert
		label: 'Assert menu-in-submenu dropdown has zero (cached) submenus';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude submenus size ]
					ifNone: [ -1 ] ]
			equals: 0;
		onSpaceRoot;
		// #'menu-in-submenu';
		play.

	aScripter assert
		label: 'Assert menu-in-submenu dropdown has zero cached menu elements';
		value: [ :aButton | 
				aButton aptitude
					findActor: BrGlamorousWithExplicitDropdownAptitude
					ifFound: [ :anAptitude | anAptitude menuContainer elementCache size ]
					ifNone: [ -1 ] ]
			equals: 0;
		onSpaceRoot;
		// #'menu-in-submenu';
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> hoverTooltipMenuPasteItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverButtonWithTooltip.

	aScripter mouseMoveOver
		label: 'Hover button with tooltip';
		onSpaceRoot;
		// #'menu-paste-item';
		play.

	aScripter assert
		label: 'Assert tooltip is opened';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> labelElement: aLabel hasForegroundColor: aColor [
	^ ((aLabel query // #'menu--label')
		@ [ :eachLabel | 
			eachLabel text
				hasAttributeSuchThat: [ :anAttribute | 
					anAttribute class = BlTextForegroundAttribute
						and: [ anAttribute paint = aColor ] ] ])
		isNotEmpty
]

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> labelElement: aLabel hasNotForegroundColor: aColor [
	^ ((aLabel query // #'menu--label')
		@ [ :eachLabel | 
			(eachLabel text
				hasAttributeSuchThat: [ :anAttribute | 
					anAttribute type = BlTextForegroundAttribute
						and: [ anAttribute paint = aColor ] ]) not ])
		isNotEmpty
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> leaveButtonWithTooltip [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverButtonWithTooltip.

	aScripter mouseMoveOver
		label: 'Move mouse outside of the button with tooltip';
		/ #'outside-click';
		play.

	aScripter assert
		label: 'Assert tooltip is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> leaveButtonWithTooltipLabelItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverButtonWithTooltipLabelItem.

	aScripter mouseMoveOver
		label: 'Move mouse outside of the button with tooltip';
		/ #'outside-click';
		play.

	aScripter assert
		label: 'Assert tooltip is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - tooltip' }
BrMenuWithScripterExamples >> leaveTooltipMenuPasteItem [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self hoverTooltipMenuPasteItem.

	aScripter mouseMoveOver
		label: 'Move mouse outside of the button with tooltip';
		/ #'outside-click';
		play.

	aScripter assert
		label: 'Assert tooltip is closed';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	^ aScripter
]

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> menuWithUpdatableMenuItems [
	<gtExample>
	<return: #BlScripter>
	| anActionItem aCounter anAnnouncer aMenuItems aScripter aLabelItem |
	aCounter := 0.
	anAnnouncer := Announcer new.
	anActionItem := BrMenuActionItem new
			id: #'increase-click';
			icon: BrGlamorousVectorIcons add
				label: 'Increase'
				preview: [ aCounter printString ];
			action: [ aCounter := aCounter + 1.
				anAnnouncer announce: Announcement new ];
			hideOnClick: false;
			updateWhen: Announcement from: anAnnouncer;
			disableIf: [ :aMenuItem | aCounter >= 2 ];
			yourself.
	aLabelItem := BrMenuLabelItem new
			label: [ 'Counter value is {1}.' format: {aCounter} ];
			updateWhen: Announcement from: anAnnouncer;
			disableIf: [ :aMenuItem | aCounter even ];
			yourself.
	aMenuItems := BrMenuItems new.
	aMenuItems addItem: anActionItem.
	aMenuItems addItem: aLabelItem.

	aScripter := self
			scripterWithModel: [ aMenuItems ]
			element: [ self contextMenuElementWithMenuModel: aMenuItems ].

	self assert: anAnnouncer numberOfSubscriptions equals: 0.

	aScripter secondaryClick
		label: 'Open context menu';
		play.

	self assert: anAnnouncer numberOfSubscriptions equals: 2.

	aScripter assert
		label: 'Action item is enabled on 0';
		satisfies: [ :aLabel | 
			aLabel isEnabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme label defaultTextForeground ] ];
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		play.

	aScripter assert
		label: 'Label item is disabled on 0';
		satisfies: [ :aLabel | 
			aLabel isDisabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme button disabledTextColor ] ];
		onSpaceRoot;
		onDropdown: true;
		// BrMenuLabelItemElement;
		play.

	aScripter click
		label: 'Click increase menu item';
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		play.

	self assert: aCounter equals: 1.
	self assert: anActionItem labelModel text equals: 'Increase'.
	self assert: anActionItem labelModel preview equals: '1'.
	aScripter assert
		label: 'The preview uses the theme summary foreground while the action is enabled';
		satisfies: [ :aLabel | 
			| aText |
			aText := aLabel text.
			(aText attributesAt: aText size)
				anySatisfy: [ :anAttribute | 
					(anAttribute isKindOf: BlTextForegroundAttribute)
						and: [ anAttribute paint = aLabel theme label summaryTextForeground ] ] ];
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		// #'menu--label';
		play.
	self assert: aLabelItem labelModel text equals: 'Counter value is 1.'.

	aScripter assert
		label: 'Label item is enabled on 1';
		satisfies: [ :aLabel | 
			aLabel isEnabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme label defaultTextForeground ] ];
		onSpaceRoot;
		onDropdown: true;
		// BrMenuLabelItemElement;
		play.

	aScripter assert
		label: 'Action item is enabled on 1';
		satisfies: [ :aLabel | 
			aLabel isEnabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme label defaultTextForeground ] ];
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		play.

	aScripter click
		label: 'Click increase menu item';
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		play.

	self assert: aCounter equals: 2.
	self assert: anActionItem labelModel text equals: 'Increase'.
	self assert: anActionItem labelModel preview equals: '2'.
	self assert: aLabelItem labelModel text equals: 'Counter value is 2.'.
	self assert: anAnnouncer numberOfSubscriptions equals: 2.

	aScripter assert
		label: 'Label item is disabled on 2';
		satisfies: [ :aLabel | 
			aLabel isDisabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme button disabledTextColor ] ];
		onSpaceRoot;
		onDropdown: true;
		// BrMenuLabelItemElement;
		play.

	aScripter assert
		label: 'Action item is disabled on 2';
		satisfies: [ :aLabel | 
			aLabel isDisabled
				and: [ self
						labelElement: aLabel
						hasForegroundColor: aLabel theme button disabledTextColor ] ];
		onSpaceRoot;
		onDropdown: true;
		// #'increase-click';
		play.

	aScripter userData at: #counter put: aCounter.
	aScripter userData at: #coutnerAnnouncer put: anAnnouncer.

	^ aScripter
]

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> menuWithUpdatableMenuItems_closeMenu [
	<gtExample>
	<return: #BlScripter>
	| aCounter anAnnouncer aScripter |
	aScripter := self menuWithUpdatableMenuItems.
	aCounter := aScripter userData at: #counter.
	anAnnouncer := aScripter userData at: #coutnerAnnouncer.

	self assert: anAnnouncer numberOfSubscriptions equals: 2.

	aScripter shortcut
		label: 'Close the context menu';
		combination: BlKeyCombination escape;
		play.

	self assert: anAnnouncer numberOfSubscriptions equals: 0.

	^ aScripter
]

{ #category : #'examples - updates' }
BrMenuWithScripterExamples >> menuWithUpdatableMenuItems_demo [
	<gtExample>
	<return: #BrFrame>
	| aScripter |
	aScripter := self menuWithUpdatableMenuItems.

	^ aScripter elementWithoutParent
]

{ #category : #examples }
BrMenuWithScripterExamples >> openAndCloseDropdownBeforeTooltipAppears [
	<gtExample>
	<return: #BlScripter>
	| aScripter aButton aDropdown aTooltip |
	aScripter := self displayButtonWithDropdownAndTooltip.
	aButton := (aScripter element query // #'menu-dropdown-button') anyOne.
	aDropdown := aButton aptitude
			findActor: BrGlamorousWithExplicitDropdownAptitude.
	aTooltip := aButton aptitude findActor: BrGlamorousWithExplicitTooltipAptitude.
	aTooltip showDelay: 1 second.

	aScripter mouseMoveOver
		label: 'Hover over the button without waiting for the tooltip';
		// #'menu-dropdown-button';
		playNoPulse.
	self assert: aTooltip visible not.

	aScripter do
		label: 'Open and close the dropdown before the hover delay';
		block: [ :anAnchor | 
			anAnchor dispatchEvent: (BrDropdownShowWish new anchor: anAnchor).
			self assert: aDropdown visible.
			anAnchor dispatchEvent: (BrDropdownHideWish new anchor: anAnchor).
			self assert: aDropdown visible not ];
		// #'menu-dropdown-button';
		play.
	aScripter assert
		label: 'Closing the dropdown does not show the tooltip from the earlier hover';
		value: [ aTooltip visible ] equals: false;
		play.
	^ aScripter
]

{ #category : #'examples - show and hide wish' }
BrMenuWithScripterExamples >> tabGroupWithButtonDropdownMenu [
	"I exemplify the cases of switching to another tab from a context menu.
	As a consequence the dropdown anchor element is removed from a space
	and therefore the dropdown temporarily hidden.
	See https://github.com/feenkcom/gtoolkit/issues/4375"

	<gtExample>
	<return: #BrTabGroup>
	| aTabOne aTabTwo |
	aTabOne := BrTab new
			id: #'tab-one';
			aptitude: BrGlamorousTabAptitude new;
			label: 'One';
			stencil: [ | aMenuItems aMenuItem |
				aMenuItems := BrMenuItems new.
				aMenuItem := BrMenuActionItem new
						id: #'menu-item-one';
						label: 'Switch to tab two (no-hide)';
						hideOnClick: false;
						action: [ :anElement | (anElement space root query // #'tab-two') anyOne select ];
						yourself.
				aMenuItems addItem: aMenuItem.
				aMenuItem := BrMenuActionItem new
						id: #'menu-item-two';
						label: 'Switch to tab two (hide)';
						hideOnClick: true;
						action: [ :anElement | (anElement space root query // #'tab-two') anyOne select ];
						yourself.
				aMenuItems addItem: aMenuItem.
				aMenuItem := BrMenuActionItem new
						id: #'menu-item-three';
						label: 'Switch to tab two (fire hide wish)';
						hideOnClick: false;
						action: [ :anElement | 
							(anElement space root query // #'tab-two') anyOne select.
							anElement fireEvent: BrDropdownHideWish new ];
						yourself.
				aMenuItems addItem: aMenuItem.
				aMenuItem := BrMenuActionItem new
						id: #'menu-item-four';
						label: 'Switch to tab two (dispatch hide wish)';
						hideOnClick: false;
						action: [ :anElement | 
							| aWish |
							aWish := BrPopoverAnchorElementWish new.
							anElement fireEvent: aWish.
							(anElement space root query // #'tab-two') anyOne select.
							aWish
								anchorElementDo: [ :anAnchorElement | anAnchorElement dispatchEvent: (BrDropdownHideWish new anchor: anAnchorElement) ] ];
						yourself.
				aMenuItems addItem: aMenuItem.

				BrFrame new
					matchParent;
					border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
					addChild: (BlElement new
							size: 10 @ 10;
							id: #'outside-click';
							background: (Color lightGray alpha: 0.5);
							constraintsDo: [ :c | 
								c margin: (BlInsets all: 10).
								c frame horizontal alignLeft.
								c frame vertical alignTop ]);
					addChild: (BrButton new
							aptitude: BrGlamorousButtonWithLabelAptitude;
							id: #'menu-dropdown-button';
							label: 'Dropdown';
							constraintsDo: [ :c | 
								c margin: (BlInsets all: 10).
								c frame horizontal alignCenter.
								c frame vertical alignCenter ];
							addAptitude: (BrGlamorousWithExplicitDropdownAptitude
									handle: [ BrButton new
											id: #'menu-dropdown-handle';
											aptitude: BrGlamorousButtonWithLabelAptitude - BrGlamorousButtonExteriorAptitude;
											label: 'Dropdown' ]
									menu: aMenuItems)) ].
	aTabTwo := BrTab new
			id: #'tab-two';
			aptitude: BrGlamorousTabAptitude new;
			label: 'Two';
			stencil: [ BrFrame new
					matchParent;
					background: Color paleGreen ].
	^ BrTabGroup new
		matchParent;
		aptitude: BrGlamorousTabGroupAptitude new;
		addTab: aTabOne;
		addTab: aTabTwo
]

{ #category : #'examples - dropdown' }
BrMenuWithScripterExamples >> tabGroupWithButtonDropdownMenu: aMenuStencil [
	<gtExample>
	^ BrTabGroup new
		matchParent;
		aptitude: BrGlamorousTabGroupAptitude new;
		addTab: (BrTab new
				aptitude: BrGlamorousTabAptitude new;
				label: 'One';
				stencil: [ BrFrame new
						matchParent;
						border: (BlBorder paint: (Color black alpha: 0.5) width: 1);
						addChild: (BlElement new
								size: 10 @ 10;
								id: #'outside-click';
								background: (Color lightGray alpha: 0.5);
								constraintsDo: [ :c | 
									c margin: (BlInsets all: 10).
									c frame horizontal alignLeft.
									c frame vertical alignTop ]);
						addChild: (BrButton new
								aptitude: BrGlamorousButtonWithLabelAptitude;
								id: #'menu-dropdown-button';
								label: 'Dropdown';
								constraintsDo: [ :c | 
									c margin: (BlInsets all: 10).
									c frame horizontal alignCenter.
									c frame vertical alignCenter ];
								addAptitude: (BrGlamorousWithExplicitDropdownAptitude
										handle: [ BrButton new
												id: #'menu-dropdown-handle';
												aptitude: BrGlamorousButtonWithLabelAptitude - BrGlamorousButtonExteriorAptitude;
												label: 'Dropdown' ]
										menu: aMenuStencil)) ]);
		addTab: (BrTab new
				aptitude: BrGlamorousTabAptitude new;
				label: 'Two';
				stencil: [ BrFrame new
						matchParent;
						background: Color paleGreen ])
]

{ #category : #'examples - transformation' }
BrMenuWithScripterExamples >> transformedContainerWithContextMenu [
	"Original example: BrAnchoredExamples>>#contextMenu"

	<gtExample>
	<return: #BlElement>
	| handleSize handle content container anchor anchorContainer |
	handleSize := 8 @ 8.
	handle := [ BlElement new
			id: #'menu-handle';
			size: handleSize;
			yourself ] asStencil.
	content := [ (BrLabel new
			id: #'menu-content';
			aptitude: (BrGlamorousLabelAptitude new
					glamorousRegularFontAndSize;
					yourself);
			padding: (BlInsets all: handleSize x);
			text: 'look at me!';
			yourself) asScrollableElement
			alignCenter;
			yourself ] asStencil.
	container := BlElement new
			background: Color gray muchLighter;
			layout: BlLinearLayout vertical;
			constraintsDo: [ :c | 
				c horizontal matchParent.
				c vertical matchParent ];
			transformDo: [ :t | 
				t
					origin: BlAffineTransformationTopLeftOrigin new;
					rotateBy: 30;
					translateBy: 400 @ 100;
					scaleBy: 0.5 ];
			yourself.
	anchor := BlElement new
			id: #'menu-anchor';
			aptitude: (BrGlamorousWithExplicitContextMenuAptitude handle: handle content: content);
			background: Color red;
			size: 40 @ 80;
			addEventHandler: BlPullHandler new;
			yourself.
	anchorContainer := BlElement new
			background: Color red muchLighter;
			relocate: 200 @ 250;
			size: 400 @ 200;
			constraintsDo: [ :c | c ignoreByLayout ];
			clipChildren: false;
			addChild: anchor;
			yourself.
	^ container
		addChild: anchorContainer;
		yourself
]
