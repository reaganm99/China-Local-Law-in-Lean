import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十三条（节选）　业主、物业使用人修缮、装饰装修房屋的，应当事先告知物业服务企业，
条件与行为同案核对
-/
def check_834934156f6d_63 : Rule :=
  ⟨"业主、物业使用人修缮、装饰装修房屋", .condition, .duty, "事先告知物业服务企业"⟩
theorem rule_834934156f6d_63 (e : Evidence) :
    review check_834934156f6d_63 e = present check_834934156f6d_63.mode ↔ matched check_834934156f6d_63 e :=
  present_iff check_834934156f6d_63 e
example : tests check_834934156f6d_63 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
