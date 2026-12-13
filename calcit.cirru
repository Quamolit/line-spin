
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.browser $ %{} 'FileEntry
      :defs $ {}
        'FontLoaderHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FontLoaderHost
            .load $ Fn app.browser/FontLoaderHost $ -> js-ffi.shared/PromiseHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'wait-for-font! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn wait-for-font! (ready!)
            let
                loader $ js-cast (calcit.js/new FontFaceObserver "|Josefin Sans") 'app.browser/FontLoaderHost
                pending $ loader .load
              pending .then! $ fn (event) (ready!)
            , &unit
          :examples $ []
          :schema $ quote $ Fn
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.browser
          :require $ |fontfaceobserver-es :default FontFaceObserver
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'add-endpoint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn add-endpoint (center offset)
            let[] (x y) center $ let[] (dx dy) offset $ [] (+ x dx) (+ y dy)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ Tuple Number Number
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                states $ :states store
                state $ :spin store
                bottom $ - (viewport-height) 40
                from $ :from state
                to $ :to state
                trails $ compute-trails state
              container
                {} $ :position $ []
                  - 0 $ * 0.5 $ viewport-width
                  - 0 $ * 0.5 $ viewport-height
                path-graphics-with ({})
                  concat
                    [] $ PathOp :line-style (hslx 0 0 80) 1 1
                    -> trails rest $ mapcat $ fn (line)
                      []
                        PathOp :move-to $ :start line
                        PathOp :line-to $ :end line
                comp-drag-point (>> states :from)
                  {} (:position from) (:unit 1) (:title |From) (:radius 4)
                    :on-change $ on-fn $ fn (position d!) (d! :from position)
                comp-drag-point (>> states :to)
                  {} (:position to) (:unit 1) (:title |To) (:radius 4)
                    :on-change $ on-fn $ fn (position d!) (d! :to position)
                comp-slider (>> states :steps)
                  {}
                    :value $ :steps state
                    :title |steps
                    :position $ [] 40 bottom
                    :unit 1
                    :round? true
                    :on-change $ on-fn $ fn (value d!) (d! :steps value)
                comp-slider (>> states :r1)
                  {}
                    :value $ :r1 state
                    :title |r1
                    :position $ [] 190 bottom
                    :unit 0.5
                    :on-change $ on-fn $ fn (value d!) (d! :r1 value)
                comp-slider (>> states :r2)
                  {}
                    :value $ :r2 state
                    :title |r2
                    :unit 0.5
                    :position $ [] 340 bottom
                    :on-change $ on-fn $ fn (value d!) (d! :r2 value)
                comp-slider (>> states :v1)
                  {}
                    :value $ :v1 state
                    :title |v1
                    :unit 0.001
                    :position $ [] 490 bottom
                    :on-change $ on-fn $ fn (value d!) (d! :v1 value)
                comp-slider (>> states :v2)
                  {}
                    :value $ :v2 state
                    :title |v2
                    :unit 0.001
                    :position $ [] 640 bottom
                    :on-change $ on-fn $ fn (value d!) (d! :v2 value)
                comp-slider (>> states :theta2)
                  {}
                    :value $ :theta2 state
                    :title |theta2
                    :unit 0.05
                    :position $ [] 790 bottom
                    :on-change $ on-fn $ fn (value d!) (d! :theta2 value)
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'compute-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn compute-trails (state)
            let
                from $ :from state
                to $ :to state
                steps $ :steps state
              if (<= steps 0) ([])
                let
                    unit $ complex/divide-by (complex/minus to from) steps
                  map (range steps)
                    fn (idx)
                      let
                          center $ complex/add from $ complex/times ([] idx 0) unit
                          theta-from $ * idx $ :v1 state
                          theta-end $ + (:theta2 state)
                            * idx $ :v2 state
                        Trail :start
                          add-endpoint center $ complex/times
                            [] (:r1 state) 0
                            [] (cos theta-from) (sin theta-from)
                          , :end $ add-endpoint center $ complex/times
                            [] (:r2 state) 0
                            [] (cos theta-end) (sin theta-end)
          :examples $ []
          :schema $ quote $ Fn app.schema/SpinState
            -> $ List Trail
          :tests $ [] $ %{} 'TestEntry (:name |geometry-and-zero-steps)
            :code $ quote $ let
                state $ app.schema/SpinState :from ([] 0 0) :to ([] 10 0) :steps 2 :r1 1 :r2 2 :theta2 0 :v1 0 :v2 0
              assert=
                []
                  app.schema/Trail :start ([] 1 0) :end $ [] 2 0
                  app.schema/Trail :start ([] 6 0) :end $ [] 7 0
                compute-trails state
              assert= ([])
                compute-trails $ assoc state :steps 0
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            phlox.core :refer $ defcomp >> hslx container path-graphics-with on-fn
            phlox.schema :refer $ PathOp
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            js-ffi.browser :refer $ viewport-width viewport-height
            phlox.complex :as complex
            app.schema :refer $ Trail
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/line-spin/) (:title "|Line Spin") (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |line-spin)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'decode-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-op (raw-op)
            let
                read-number $ fn (opt)
                  hint-fn $ Fn (Option phlox-schema/PhloxPropValue) (-> Number)
                  match opt
                    (:some v)
                      match (phlox-util/val->number v)
                        (:some n) n
                        (:none) (raise |Expected-SpinNumber)
                    (:none) (raise |Expected-SpinNumber)
                read-numbers $ fn (opt)
                  hint-fn $ Fn (Option phlox-schema/PhloxPropValue)
                    -> $ List Number
                  match opt
                    (:some v)
                      match (phlox-util/val->numbers v)
                        (:some xs) xs
                        (:none) (raise |Expected-SpinPoint)
                    (:none) (raise |Expected-SpinPoint)
              match raw-op
                (:states raw-cursor data-opt)
                  let
                      cursor $ map raw-cursor $ fn (k)
                        match k
                          (Tag t) t
                          _ $ raise |Expected-ControlCursor
                      data $ match data-opt
                        (:some v) v
                        (:none) (raise |Expected-ControlState)
                      fields $ match data
                        (Map m)
                          filter-map-kv m $ fn (k v)
                            hint-fn $ Fn phlox-schema/PhloxChildKey phlox-schema/PhloxPropValue $ -> (MapEntryDecision Tag schema/ControlField)
                            let
                                tk $ match k
                                  (Tag t) t
                                  _ $ raise |Expected-ControlFieldKey
                              match v
                                (Number n)
                                  MapEntryDecision :keep tk $ assert-type n schema/ControlField
                                (Bool b)
                                  MapEntryDecision :keep tk $ assert-type b schema/ControlField
                                (List xs)
                                  MapEntryDecision :keep tk $ assert-type
                                    map xs $ fn (item)
                                      match item
                                        (Number n) n
                                        _ $ raise |Expected-ControlFieldNumber
                                    , schema/ControlField
                                _ $ raise |Expected-ControlField
                        _ $ raise |Expected-ControlState
                    if (empty? cursor) (raise |Expected-ControlState) (schema/Op :control-state cursor fields)
                (:op op-tag data-opt)
                  match op-tag
                    :from $ schema/Op :set-from $ read-numbers data-opt
                    :to $ schema/Op :set-to $ read-numbers data-opt
                    :steps $ schema/Op :set-steps $ read-number data-opt
                    :r1 $ schema/Op :set-r1 $ read-number data-opt
                    :r2 $ schema/Op :set-r2 $ read-number data-opt
                    :v1 $ schema/Op :set-v1 $ read-number data-opt
                    :v2 $ schema/Op :set-v2 $ read-number data-opt
                    :theta2 $ schema/Op :set-theta2 $ read-number data-opt
                    :add-x $ schema/Op :add-x
                    :tab $ match data-opt
                      (:some v)
                        match (phlox-util/val->tag v)
                          (:some t) (schema/Op :tab t)
                          (:none) (raise |Expected-Tab)
                      (:none) (raise |Expected-Tab)
                    _ $ raise |Unknown-operation
          :examples $ []
          :schema $ quote $ Fn phlox-schema/PhloxOp (-> schema/Op)
          :tests $ []
            %{} 'TestEntry (:name |anonymous-state-operation)
              :code $ quote $ let
                  original schema/store
                  data $ {} $ :data 110
                  control-op $ decode-op $ phlox-schema/PhloxOp :states ([] :r1) (Some data)
                  updated $ app.updater/updater original control-op
                  steps-op $ decode-op $ phlox-schema/PhloxOp :op :steps (Some 225)
                  spun $ app.updater/updater updated steps-op
                assert=
                  schema/Op :control-state ([] :r1) data
                  , control-op
                assert= (schema/Op :set-steps 225) steps-op
                assert= (:spin original) (:spin updated)
                assert= (:states updated) (:states spun)
                assert= (assoc schema/spin-state :steps 225) (:spin spun)
            %{} 'TestEntry (:name |drag-point-control-state)
              :code $ quote $ let
                  payload $ {} (:dragging? true)
                    :x0 $ [] 2 3
                    :p0 $ [] 8 9
                  point-op $ decode-op $ phlox-schema/PhloxOp :op :from
                    Some $ [] 140 240
                  updated $ app.updater/updater schema/store point-op
                match
                  decode-op $ phlox-schema/PhloxOp :states ([] :from) (Some payload)
                  (:control-state cursor data)
                    do
                      assert= ([] :from) cursor
                      assert= payload data
                  _ $ raise |Expected-control-state
                assert=
                  schema/Op :set-from $ [] 140 240
                  , point-op
                assert= ([] 140 240)
                  :from $ :spin updated
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when dev? $ println |dispatch! op
            reset! *store $ updater @*store op
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            wait-for-font! $ fn () $ render-app!
            add-watch! *store :change $ fn (store prev) (render-app!)
            render-control!
            start-control-loop! 8 on-control-event
            println "|App Started"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-phlox-caches!) (remove-watch! *store :change)
                add-watch! *store :change $ fn (store prev) (render-app!)
                render-app!
                replace-control-loop! 8 on-control-event
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit)
                  hud-ok! |ok~ |Ok
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store)
              fn (op)
                dispatch! $ decode-op op
              {}
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            phlox.core :refer $ render! clear-phlox-caches! on-control-event
            phlox.schema :as phlox-schema
            phlox.util :as phlox-util
            app.comp.container :refer $ comp-container
            app.schema :as schema
            phlox.config :refer $ dev?
            app.updater :refer $ updater
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
            app.browser :refer $ wait-for-font!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ControlField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ControlField Number Bool (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'ControlNode $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ControlNode ControlField (Map Tag ControlNode)
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :control-state (List Tag) (Map Tag ControlField)
            :spin-state app.schema/SpinState
            :set-from $ List Number
            :set-to $ List Number
            :set-steps Number
            :set-r1 Number
            :set-r2 Number
            :set-v1 Number
            :set-v2 Number
            :set-theta2 Number
            :add-x
            :tab Tag
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'SpinState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct SpinState
            :from $ List Number
            :to $ List Number
            :steps Number
            :r1 Number
            :r2 Number
            :theta2 Number
            :v1 Number
            :v2 Number
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:tab Tag) (:x Number)
            :states $ Map Tag ControlNode
            :spin app.schema/SpinState
          :examples $ []
          :schema $ quote StructDef
        'Trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Trail
            :start $ Tuple Number Number
            :end $ Tuple Number Number
          :examples $ []
          :schema $ quote StructDef
        'spin-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def spin-state
            SpinState :from ([] 100 200) :to ([] 800 200) :steps 200 :r1 100 :r2 80 :theta2 100 :v1 0.18 :v2 1
          :examples $ []
          :schema $ quote SpinState
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :tab :drafts :x 0 :states ({}) :spin spin-state
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'assoc-control-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn assoc-control-node (tree path data)
            if (empty? path) tree $ let
                k $ .unwrap $ first path
                rest-path $ rest path
              if (empty? rest-path) (assoc tree k data)
                let
                    branch $ match (get tree k)
                      (:some node)
                        match node
                          (Map m) m
                          _ $ {}
                      (:none) ({})
                  assoc tree k $ assoc-control-node branch rest-path data
          :examples $ []
          :schema $ quote $ Fn (Map Tag app.schema/ControlNode) (List Tag) app.schema/ControlNode
            -> $ Map Tag app.schema/ControlNode
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (:add-x)
                assoc store :x $ if
                  > (:x store) 10
                  , 0 $ inc (:x store)
              (:tab tab) (assoc store :tab tab)
              (:control-state cursor new-state)
                assoc store :states $ assoc-control-node (:states store) (conj cursor :data) new-state
              (:spin-state state) (assoc store :spin state)
              (:set-from pos)
                assoc store :spin $ assoc (:spin store) :from pos
              (:set-to pos)
                assoc store :spin $ assoc (:spin store) :to pos
              (:set-steps v)
                assoc store :spin $ assoc (:spin store) :steps v
              (:set-r1 v)
                assoc store :spin $ assoc (:spin store) :r1 v
              (:set-r2 v)
                assoc store :spin $ assoc (:spin store) :r2 v
              (:set-v1 v)
                assoc store :spin $ assoc (:spin store) :v1 v
              (:set-v2 v)
                assoc store :spin $ assoc (:spin store) :v2 v
              (:set-theta2 v)
                assoc store :spin $ assoc (:spin store) :theta2 v
              (:hydrate-storage restored) restored
          :examples $ []
          :schema $ quote $ Fn Store Op (-> Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ app.schema :refer $ Store Op
