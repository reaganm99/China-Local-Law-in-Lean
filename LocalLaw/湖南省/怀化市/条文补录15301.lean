import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第二十三条（节选）　允许进入公园的车辆，应当按照公园管理单位规定的时间、路线和速度等要求行驶和规范停放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_946653ca0774_23 : Rule :=
  ⟨"允许进入公园的车辆，", "本分句依上下文确定的适用主体", "", "按照公园管理单位规定的时间、路线和速度等要求行驶和规范停放", .duty⟩
theorem rule_946653ca0774_23 (e : Evidence) :
    review check_946653ca0774_23 e = outcome check_946653ca0774_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_946653ca0774_23.context = .yes ∧ e.party check_946653ca0774_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_946653ca0774_23.action = .yes ∧ qualification check_946653ca0774_23 e = .yes :=
  review_iff check_946653ca0774_23 e
example : tests check_946653ca0774_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第二十四条（节选）　携带犬类等动物进入城市公园，应当即时清理排泄物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_946653ca0774_24 : Rule :=
  ⟨"携带犬类等动物进入城市公园，", "本分句依上下文确定的适用主体", "", "即时清理排泄物", .duty⟩
theorem rule_946653ca0774_24 (e : Evidence) :
    review check_946653ca0774_24 e = outcome check_946653ca0774_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_946653ca0774_24.context = .yes ∧ e.party check_946653ca0774_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_946653ca0774_24.action = .yes ∧ qualification check_946653ca0774_24 e = .yes :=
  review_iff check_946653ca0774_24 e
example : tests check_946653ca0774_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十八条（节选）　生活垃圾应当实行分类投放、收集、运输和处置，具体办法由市人民政府制定并予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4aadcdb051c4_28 : Rule :=
  ⟨"生活垃圾", "本分句依上下文确定的适用主体", "", "实行分类投放、收集、运输和处置，具体办法由市人民政府制定并予以公布", .duty⟩
theorem rule_4aadcdb051c4_28 (e : Evidence) :
    review check_4aadcdb051c4_28 e = outcome check_4aadcdb051c4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aadcdb051c4_28.context = .yes ∧ e.party check_4aadcdb051c4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aadcdb051c4_28.action = .yes ∧ qualification check_4aadcdb051c4_28 e = .yes :=
  review_iff check_4aadcdb051c4_28 e
example : tests check_4aadcdb051c4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十五条（节选）　待建土地、空闲厂区、桥下空间、未移交道路、边角空地等闲置场所，可以由市、县（市、区）人民政府负责组织协调，建设临时公共停车场。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30470bf9a6cb_15 : Rule :=
  ⟨"待建土地、空闲厂区、桥下空间、未移交道路、边角空地等闲置场所，", "本分句依上下文确定的适用主体", "", "由市、县（市、区）人民政府负责组织协调，建设临时公共停车场", .choice⟩
theorem rule_30470bf9a6cb_15 (e : Evidence) :
    review check_30470bf9a6cb_15 e = outcome check_30470bf9a6cb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_30470bf9a6cb_15.context = .yes ∧ e.party check_30470bf9a6cb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30470bf9a6cb_15.action = .yes ∧ qualification check_30470bf9a6cb_15 e = .yes :=
  review_iff check_30470bf9a6cb_15 e
example : tests check_30470bf9a6cb_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第二十三条（节选）　机动车应当在停车场和道路停车泊位等规定的地点停放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30470bf9a6cb_23 : Rule :=
  ⟨"机动车", "本分句依上下文确定的适用主体", "", "在停车场和道路停车泊位等规定的地点停放", .duty⟩
theorem rule_30470bf9a6cb_23 (e : Evidence) :
    review check_30470bf9a6cb_23 e = outcome check_30470bf9a6cb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_30470bf9a6cb_23.context = .yes ∧ e.party check_30470bf9a6cb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30470bf9a6cb_23.action = .yes ∧ qualification check_30470bf9a6cb_23 e = .yes :=
  review_iff check_30470bf9a6cb_23 e
example : tests check_30470bf9a6cb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第三条（节选）　对民族民间医药应当坚持保护、传承、扶持、创新相结合的原则，积极运用现代科学技术，促进民族民间医药理论研究和实践的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64dc73caf45f_3 : Rule :=
  ⟨"对民族民间医药", "本分句依上下文确定的适用主体", "", "坚持保护、传承、扶持、创新相结合的原则，积极运用现代科学技术，促进民族民间医药理论研究和实践的发展", .duty⟩
theorem rule_64dc73caf45f_3 (e : Evidence) :
    review check_64dc73caf45f_3 e = outcome check_64dc73caf45f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dc73caf45f_3.context = .yes ∧ e.party check_64dc73caf45f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dc73caf45f_3.action = .yes ∧ qualification check_64dc73caf45f_3 e = .yes :=
  review_iff check_64dc73caf45f_3 e
example : tests check_64dc73caf45f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第二十一条（节选）　县（市、区）可以结合实际，制定促进本地方民族民间医药事业发展的实施办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64dc73caf45f_21 : Rule :=
  ⟨"县（市、区）", "本分句依上下文确定的适用主体", "", "结合实际，制定促进本地方民族民间医药事业发展的实施办法", .choice⟩
theorem rule_64dc73caf45f_21 (e : Evidence) :
    review check_64dc73caf45f_21 e = outcome check_64dc73caf45f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dc73caf45f_21.context = .yes ∧ e.party check_64dc73caf45f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dc73caf45f_21.action = .yes ∧ qualification check_64dc73caf45f_21 e = .yes :=
  review_iff check_64dc73caf45f_21 e
example : tests check_64dc73caf45f_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
