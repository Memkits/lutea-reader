
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'RegexHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RegexHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states store.:states
              div
                {} $ :style $ .merge ui/global ui/fullscreen ui/row
                div
                  {} $ :style $ .merge ui/expand ui/row
                  if store.:rendered?
                    assert-type (comp-reader-ui store.:content) respo.schema/ChildNode
                    assert-type
                      textarea $ {} (:value store.:content) (:autofocus true) (:placeholder "|Paste text here, then hit \"Toggle\" button...")
                        :style $ .merge ui/expand ui/textarea $ {}
                          :border $ str "|1px solid " $ hsl 0 0 94
                          :padding "|40px 80px"
                          :background-color $ hsl 0 0 94
                        :on-input $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn Op $ -> Unit
                            -> Unit
                          d! $ Op :content $ event-value e
                      , respo.schema/ChildNode
                a $ {}
                  :class-name $ str-spaced css/link css-toggle
                  :inner-text |Toggle
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn Op $ -> Unit
                      -> Unit
                    d! $ Op :toggle-rendered
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :schema $ quote $ Fn (reel.typed/State Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-paragraph-ui $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-paragraph-ui (p)
            let
                words $ -> (split-regex p pattern-spaces)
                  filter $ fn (word)
                    not $ blank? word
              div
                {} (:class-name css-paragraph) (:tab-index 0)
                list-> ({})
                  -> (intersperse words "| ")
                    map-indexed $ fn (j word)
                      [] j $ if (= word "| ")
                        assert-type (<> "| ") respo.schema/ChildNode
                        assert-type (comp-word-ui word) respo.schema/ChildNode
                a $ {} (:inner-text |Speech)
                  :class-name $ str-spaced css/link css-speech-button
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn Op $ -> Unit
                      -> Unit
                    speak-text! p lang
          :schema $ quote $ Fn String (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-reader-ui $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-reader-ui (content)
            let
                paragraphs $ -> (split-regex content pattern-lines)
                  filter $ fn (paragraph)
                    not $ blank? paragraph
              div
                {} $ :style $ .merge ui/expand
                  {} $ :background-color $ hsl 0 0 92
                list->
                  {} $ :class-name css-content-area
                  -> paragraphs $ map-indexed $ fn (idx paragraph)
                    [] idx $ memo-comp-by idx comp-paragraph-ui paragraph
                space-y |40vh
          :schema $ quote $ Fn String (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-word-ui $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-word-ui (word)
            let
                chars $ split word |
                len $ .len word
              list->
                {} $ :style $ {} (:display |inline-block)
                map-indexed chars $ fn (idx char)
                  [] idx $ <> char $ {}
                    :color $ hsl 0 0 $ +
                      &max 0 $ - 50 $ * 5 len
                      * 50 $ pow (/ idx len) 1.2
          :schema $ quote $ Fn String (-> respo.schema/Component) (:features :io :js-ffi :state)
        'css-content-area $ %{} 'CodeEntry
          :code $ quote $ defstyle css-content-area
            {} $ |$0 $ {} (:font-family ui/font-normal) (:font-size |16px) (:padding "|40px 80px") (:max-width |960px) (:margin "|0 auto")
          :schema $ quote String
        'css-paragraph $ %{} 'CodeEntry
          :code $ quote $ defstyle css-paragraph
            {}
              |$0 $ {} (:padding "|30px 30px") (:transition-duration |280ms) (:position |relative) (:border-radius |0px)
                :background-color $ hsl 190 0 92
                :border $ str "|2px solid " $ hsl 0 0 90
                :border-top-width |1px
                :border-bottom-width |1px
                :border-left $ str "|2px solid " $ hsl 0 0 90
              |$0:hover $ {}
                :border-left-color $ hsl 190 20 96
                :background-color $ hsl 190 0 95
              |$0:focus $ {}
                :background-color $ hsl 190 0 100
                :border-left $ str "|2px solid " $ hsl 0 0 100
                :box-shadow $ str "|0 0 6px " $ hsl 0 0 0 (Some 0.2)
                :z-index |101
                :border-radius |4px
          :schema $ quote String
        'css-speech-button $ %{} 'CodeEntry
          :code $ quote $ defstyle css-speech-button
            {} $ |$0 $ {} (:position |absolute) (:right |4px) (:bottom |4px) (:font-size |13px) (:font-family ui/font-fancy)
          :schema $ quote String
        'css-toggle $ %{} 'CodeEntry
          :code $ quote $ defstyle css-toggle
            {} $ |$0 $ {} (:position |fixed) (:top |20px) (:right |20px)
          :schema $ quote String
        'event-value $ %{} 'CodeEntry
          :code $ quote $ defn event-value (event)
            decode-map-as (:value event) 'String
          :schema $ quote $ Fn respo.schema/RespoEvent (-> String) (:features :js-ffi)
        'make-regex $ %{} 'CodeEntry
          :code $ quote $ defn make-regex (pattern)
            js-cast (calcit.js/new js/RegExp pattern) 'RegexHost
          :schema $ quote $ Fn String (-> RegexHost) (:features :js-ffi)
        'pattern-lines $ %{} 'CodeEntry
          :code $ quote $ def pattern-lines (make-regex |\n\n+)
          :schema $ quote RegexHost
        'pattern-spaces $ %{} 'CodeEntry
          :code $ quote $ def pattern-spaces (make-regex |\s+)
          :schema $ quote RegexHost
        'speak-text! $ %{} 'CodeEntry
          :code $ quote $ defn speak-text! (text language)
            match (get-env |azure-key)
              (:some key)
                let
                    speak-queue $ unsafe-coerce speechQueue $ Fn String String String
                      Fn $ -> Unit
                      -> Unit
                  speak-queue text key language $ fn () &unit
              (:none)
                let
                    speak-native $ unsafe-coerce nativeSpeechOne $ Fn String String (-> Unit)
                  speak-native text language
          :schema $ quote $ Fn String String (-> Unit) (:features :io :js-ffi)
        'split-regex $ %{} 'CodeEntry
          :code $ quote $ defn split-regex (text pattern)
            decode-map-as
              calcit.js/to-calcit-data (js/String.prototype.split.call text pattern) true
              List String
          :schema $ quote $ Fn String RegexHost
            -> $ List String
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui)
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp <> >> div textarea list-> a memo-comp-by
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-y
          reel.comp.reel :refer $ comp-typed-reel
          app.config :refer $ dev? lang
          respo-ui.css :as css
          |@memkits/azure-speech-util :refer $ speechQueue nativeSpeechOne
          app.schema :refer $ Op
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'lang $ %{} 'CodeEntry
          :code $ quote $ def lang
            .unwrap-or (get-env |lang) |en-US
          :schema $ quote String
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} $ :storage-key |lutea-reader
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*mounted? $ %{} 'CodeEntry
          :code $ quote $ defref *mounted? false
          :schema $ quote $ Ref Bool
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel app.schema/store)
          :schema $ quote $ Ref (typed/State app.schema/Op app.schema/Store)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (host/now-ms)
            when @*mounted? $ render-app!
            , &unit
          :schema $ quote $ Fn app.schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch-render! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-render! (op) (dispatch! op)
          :schema $ quote $ Fn app.schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            match
              storage-get $ .unwrap $ get config/site :storage-key
              (:some raw)
                match (edn:parse raw)
                  (:ok parsed)
                    dispatch! $ app.schema/Op :hydrate-storage $ app.schema/decode-store parsed
                  (:err _) &unit
              (:none) &unit
            reset! *mounted? true
            render-app!
            listen-devtools! |k on-control!
            add-event-listener! |beforeunload $ fn (_)
              fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :state)
              persist-storage!
            set-interval! persist-storage! 60000
            add-event-listener! |keydown $ fn (event)
              fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :state)
              when
                toggle-shortcut? $ keyboard-event-host event
                dispatch! $ app.schema/Op :toggle-rendered
              , &unit
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target
            .unwrap $ dom/query-selector |.app
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            let
                current $ :store @*reel
              storage-set!
                .unwrap $ get config/site :storage-key
                edn:format $ EdnValue :map $ {}
                    EdnValue :tag |content
                    EdnValue :string $ :content current
                  (EdnValue :tag |rendered?)
                    EdnValue :bool $ :rendered? current
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel app.schema/store
                render-app!
                let
                    hud-str! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  hud-str! |ok~ |Ok
                , &unit
              do
                let
                    hud-val! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                  hud-val! |error build-errors
                , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch-render!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'toggle-shortcut? $ %{} 'CodeEntry
          :code $ quote $ defn toggle-shortcut? (event)
            and
              = |e $ event :key
              event :meta-key?
          :schema $ quote $ Fn js-ffi.browser/KeyboardEventHost (-> Bool) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache!
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          reel.util :refer $ listen-devtools!
          reel.typed :as typed
          js-ffi.shared :as host
          respo.ffi.browser :as dom
          app.config :as config
          |./calcit.build-errors.mjs :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :refer $ add-event-listener! set-interval! storage-get storage-set! keyboard-event-host
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) String
            :content String
            :toggle-rendered
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey respo.schema/StateValue
            :content String
            :rendered? Bool
          :schema $ quote StructDef
        'decode-store $ %{} 'CodeEntry
          :code $ quote $ defn decode-store (raw)
            match raw
              (:map entries)
                let
                    content $ match
                      get entries $ EdnValue :tag |content
                      (:some v)
                        match v
                          (:string s) s
                          _ $ raise "|Expected string :content"
                      (:none) (raise "|Missing :content")
                    rendered? $ match
                      get entries $ EdnValue :tag |rendered?
                      (:some v)
                        match v
                          (:bool b) b
                          _ $ raise "|Expected bool :rendered?"
                      (:none) (raise "|Missing :rendered?")
                  Store :states (:states store) :content content :rendered? rendered?
              _ $ raise "|Expected EDN map for Store"
          :schema $ quote $ Fn EdnValue (-> Store)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states
              assert-type
                {} $ :cursor $ respo.schema/state-value ([])
                Map respo.schema/CoordKey respo.schema/StateValue
              , :content | :rendered? false
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                assoc store :states $ update-state-map (:states store) cursor data
              (:content data) (assoc store :content data)
              (:toggle-rendered) (update store :rendered? not)
              (:hydrate-storage data) data
          :schema $ quote $ Fn schema/Store schema/Op String Number (-> schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-state-map
          app.schema :as schema
