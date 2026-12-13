import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十八条（节选）　高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越中小学校、幼儿园。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1854fdbb75aa_18 : Rule :=
  ⟨"高压电线、长输天然气管道、输油管道或者市政道路等", "本分句依上下文确定的适用主体", "", "穿越或者跨越中小学校、幼儿园", .ban⟩
theorem rule_1854fdbb75aa_18 (e : Evidence) :
    review check_1854fdbb75aa_18 e = outcome check_1854fdbb75aa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1854fdbb75aa_18.context = .yes ∧ e.party check_1854fdbb75aa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1854fdbb75aa_18.action = .yes ∧ qualification check_1854fdbb75aa_18 e = .yes :=
  review_iff check_1854fdbb75aa_18 e
example : tests check_1854fdbb75aa_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十三条（节选）　城镇居民二次供水水质出现异常时，城镇居民二次供水设施运行管理单位应当立即采取应急措施，并向城镇供水主管部门和卫生健康主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d399d8d95c9_23 : Rule :=
  ⟨"城镇居民二次供水水质出现异常时", "城镇居民二次供水设施运行管理单位", "立即", "采取应急措施，并向城镇供水主管部门和卫生健康主管部门报告", .duty⟩
theorem rule_2d399d8d95c9_23 (e : Evidence) :
    review check_2d399d8d95c9_23 e = outcome check_2d399d8d95c9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_23.context = .yes ∧ e.party check_2d399d8d95c9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_23.action = .yes ∧ qualification check_2d399d8d95c9_23 e = .yes :=
  review_iff check_2d399d8d95c9_23 e
example : tests check_2d399d8d95c9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当公布投诉举报电话、信箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72fe52c6eb0c_24 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "公布投诉举报电话、信箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密", .duty⟩
theorem rule_72fe52c6eb0c_24 (e : Evidence) :
    review check_72fe52c6eb0c_24 e = outcome check_72fe52c6eb0c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_72fe52c6eb0c_24.context = .yes ∧ e.party check_72fe52c6eb0c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72fe52c6eb0c_24.action = .yes ∧ qualification check_72fe52c6eb0c_24 e = .yes :=
  review_iff check_72fe52c6eb0c_24 e
example : tests check_72fe52c6eb0c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
