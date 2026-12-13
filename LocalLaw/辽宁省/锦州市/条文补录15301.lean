import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66e50e816a9c_71 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_66e50e816a9c_71 (e : Evidence) :
    review check_66e50e816a9c_71 e = outcome check_66e50e816a9c_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_66e50e816a9c_71.context = .yes ∧ e.party check_66e50e816a9c_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66e50e816a9c_71.action = .yes ∧ qualification check_66e50e816a9c_71 e = .yes :=
  review_iff check_66e50e816a9c_71 e
example : tests check_66e50e816a9c_71 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第四条（节选）　市、县（市、区）人民政府其他有关部门应当按照各自职责做好森林防火相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05dff3cf953a_4 : Rule :=
  ⟨"市、县（市、区）人民政府其他有关部门", "市、县（市、区）人民政府其他有关部门", "", "按照各自职责做好森林防火相关工作", .duty⟩
theorem rule_05dff3cf953a_4 (e : Evidence) :
    review check_05dff3cf953a_4 e = outcome check_05dff3cf953a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_05dff3cf953a_4.context = .yes ∧ e.party check_05dff3cf953a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05dff3cf953a_4.action = .yes ∧ qualification check_05dff3cf953a_4 e = .yes :=
  review_iff check_05dff3cf953a_4 e
example : tests check_05dff3cf953a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第五条（节选）　森林、林木、林地的经营单位和个人，应当在其经营管理范围内承担森林防火责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05dff3cf953a_5 : Rule :=
  ⟨"森林、林木、林地的经营单位和个人，", "本分句依上下文确定的适用主体", "", "在其经营管理范围内承担森林防火责任", .duty⟩
theorem rule_05dff3cf953a_5 (e : Evidence) :
    review check_05dff3cf953a_5 e = outcome check_05dff3cf953a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_05dff3cf953a_5.context = .yes ∧ e.party check_05dff3cf953a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05dff3cf953a_5.action = .yes ∧ qualification check_05dff3cf953a_5 e = .yes :=
  review_iff check_05dff3cf953a_5 e
example : tests check_05dff3cf953a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第七条（节选）　县（市、区）人民政府林业主管部门、有关乡镇人民政府和街道办事处以及森林、林木、林地经营单位，应当加强专职或者兼职护林员队伍建设，推行森林防火网格化管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05dff3cf953a_7 : Rule :=
  ⟨"县（市、区）人民政府林业主管部门、有关乡镇人民政府和街道办事处以及森林、林木、林地经营单位，", "本分句依上下文确定的适用主体", "", "加强专职或者兼职护林员队伍建设，推行森林防火网格化管理", .duty⟩
theorem rule_05dff3cf953a_7 (e : Evidence) :
    review check_05dff3cf953a_7 e = outcome check_05dff3cf953a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_05dff3cf953a_7.context = .yes ∧ e.party check_05dff3cf953a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05dff3cf953a_7.action = .yes ∧ qualification check_05dff3cf953a_7 e = .yes :=
  review_iff check_05dff3cf953a_7 e
example : tests check_05dff3cf953a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
