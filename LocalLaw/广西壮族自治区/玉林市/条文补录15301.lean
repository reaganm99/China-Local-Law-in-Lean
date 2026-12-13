import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十六条（节选）　县（市、区）人民政府应当合理规划和建设病死畜禽无害化集中处理场所和设施，接收、处理动物尸体和动物产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a77aa2fed82_26 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "合理规划和建设病死畜禽无害化集中处理场所和设施，接收、处理动物尸体和动物产品", .duty⟩
theorem rule_1a77aa2fed82_26 (e : Evidence) :
    review check_1a77aa2fed82_26 e = outcome check_1a77aa2fed82_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a77aa2fed82_26.context = .yes ∧ e.party check_1a77aa2fed82_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a77aa2fed82_26.action = .yes ∧ qualification check_1a77aa2fed82_26 e = .yes :=
  review_iff check_1a77aa2fed82_26 e
example : tests check_1a77aa2fed82_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第六条（节选）　接受举报的部门应当及时处理，并对举报人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d82162787d4_6 : Rule :=
  ⟨"接受举报的部门", "接受举报的部门", "及时", "处理，并对举报人的信息予以保密", .duty⟩
theorem rule_5d82162787d4_6 (e : Evidence) :
    review check_5d82162787d4_6 e = outcome check_5d82162787d4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d82162787d4_6.context = .yes ∧ e.party check_5d82162787d4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d82162787d4_6.action = .yes ∧ qualification check_5d82162787d4_6 e = .yes :=
  review_iff check_5d82162787d4_6 e
example : tests check_5d82162787d4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
