import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十九条（节选）　导致已有水工程功能丧失的，应当恢复原有功能或者建设与原工程效益相当的替代工程，
条件与行为同案核对
-/
def check_50b22565abb8_19 : Rule :=
  ⟨"导致已有水工程功能丧失", .condition, .duty, "恢复原有功能或者建设与原工程效益相当的替代工程"⟩
theorem rule_50b22565abb8_19 (e : Evidence) :
    review check_50b22565abb8_19 e = present check_50b22565abb8_19.mode ↔ matched check_50b22565abb8_19 e :=
  present_iff check_50b22565abb8_19 e
example : tests check_50b22565abb8_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
