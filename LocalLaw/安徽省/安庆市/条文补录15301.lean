import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第六条（节选）　发展和改革、经济和信息化、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、应急管理、市场监督管理、林业、城市管理等有关部门应当按照各自职责，相互配合、共同做好乡村民宿相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f379102c28b8_6 : Rule :=
  ⟨"发展和改革、经济和信息化、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、应急管理、市场监督管理、林业、城市管理等有关部门", "发展和改革、经济和信息化、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、应急管理、市场监督管理、林业、城市管理等有关部门", "", "按照各自职责，相互配合、共同做好乡村民宿相关工作", .duty⟩
theorem rule_f379102c28b8_6 (e : Evidence) :
    review check_f379102c28b8_6 e = outcome check_f379102c28b8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f379102c28b8_6.context = .yes ∧ e.party check_f379102c28b8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f379102c28b8_6.action = .yes ∧ qualification check_f379102c28b8_6 e = .yes :=
  review_iff check_f379102c28b8_6 e
example : tests check_f379102c28b8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十九条（节选）　开办乡村民宿应当符合国家和省、市、县国土空间总体规划、旅游发展和乡村民宿发展专项规划以及治安、消防、卫生、环保、房屋安全等有关规定与要求，并按照国家和本省有关规定办理开办手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f379102c28b8_19 : Rule :=
  ⟨"开办乡村民宿", "本分句依上下文确定的适用主体", "", "符合国家和省、市、县国土空间总体规划、旅游发展和乡村民宿发展专项规划以及治安、消防、卫生、环保、房屋安全等有关规定与要求，并按照国家和本省有关规定办理开办手续", .duty⟩
theorem rule_f379102c28b8_19 (e : Evidence) :
    review check_f379102c28b8_19 e = outcome check_f379102c28b8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f379102c28b8_19.context = .yes ∧ e.party check_f379102c28b8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f379102c28b8_19.action = .yes ∧ qualification check_f379102c28b8_19 e = .yes :=
  review_iff check_f379102c28b8_19 e
example : tests check_f379102c28b8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十五条（节选）　县（市、区）人民政府住房城乡建设主管部门应当建立传统村落常态化监督管理机制，会同有关部门对传统村落保护实施情况等进行定期检查和跟踪监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e79e6de61e2_25 : Rule :=
  ⟨"县（市、区）人民政府住房城乡建设主管部门", "县（市、区）人民政府住房城乡建设主管部门", "", "建立传统村落常态化监督管理机制，会同有关部门对传统村落保护实施情况等进行定期检查和跟踪监测", .duty⟩
theorem rule_1e79e6de61e2_25 (e : Evidence) :
    review check_1e79e6de61e2_25 e = outcome check_1e79e6de61e2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e79e6de61e2_25.context = .yes ∧ e.party check_1e79e6de61e2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e79e6de61e2_25.action = .yes ∧ qualification check_1e79e6de61e2_25 e = .yes :=
  review_iff check_1e79e6de61e2_25 e
example : tests check_1e79e6de61e2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第五条（节选）　市场监督管理、住房和城乡建设、卫生健康、财政、文化旅游、教育体育、交通运输等部门应当在各自职责范围内做好养犬管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c9fa7fb8606_5 : Rule :=
  ⟨"市场监督管理、住房和城乡建设、卫生健康、财政、文化旅游、教育体育、交通运输等部门", "市场监督管理、住房和城乡建设、卫生健康、财政、文化旅游、教育体育、交通运输等部门", "", "在各自职责范围内做好养犬管理的相关工作", .duty⟩
theorem rule_0c9fa7fb8606_5 (e : Evidence) :
    review check_0c9fa7fb8606_5 e = outcome check_0c9fa7fb8606_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9fa7fb8606_5.context = .yes ∧ e.party check_0c9fa7fb8606_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9fa7fb8606_5.action = .yes ∧ qualification check_0c9fa7fb8606_5 e = .yes :=
  review_iff check_0c9fa7fb8606_5 e
example : tests check_0c9fa7fb8606_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十条（节选）　管理机构应当会同属地乡（镇）人民政府、林业主管部门健全防火组织，建立联防制度，加强防火宣传，完善防火设施，制定应急预案，实行信息共享并加强监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1477b432ceba_20 : Rule :=
  ⟨"管理机构", "管理机构", "", "会同属地乡（镇）人民政府、林业主管部门健全防火组织，建立联防制度，加强防火宣传，完善防火设施，制定应急预案，实行信息共享并加强监督检查", .duty⟩
theorem rule_1477b432ceba_20 (e : Evidence) :
    review check_1477b432ceba_20 e = outcome check_1477b432ceba_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1477b432ceba_20.context = .yes ∧ e.party check_1477b432ceba_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1477b432ceba_20.action = .yes ∧ qualification check_1477b432ceba_20 e = .yes :=
  review_iff check_1477b432ceba_20 e
example : tests check_1477b432ceba_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十条（节选）　产生、收集、贮存、运输、利用、处置危险废物的单位应当规范危险废物管理，严格落实环境保护、安全生产等要求，确保危险废物得到妥善收集和安全处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2460bbe74fb5_20 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置危险废物的单位", "产生、收集、贮存、运输、利用、处置危险废物的单位", "", "规范危险废物管理，严格落实环境保护、安全生产等要求，确保危险废物得到妥善收集和安全处置", .duty⟩
theorem rule_2460bbe74fb5_20 (e : Evidence) :
    review check_2460bbe74fb5_20 e = outcome check_2460bbe74fb5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2460bbe74fb5_20.context = .yes ∧ e.party check_2460bbe74fb5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2460bbe74fb5_20.action = .yes ∧ qualification check_2460bbe74fb5_20 e = .yes :=
  review_iff check_2460bbe74fb5_20 e
example : tests check_2460bbe74fb5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
