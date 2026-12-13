import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十八条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等相关服务的，应当审核受委托的档案服务企业的安全保障能力和业务资质，
条件与行为同案核对
-/
def check_8a4430e6e9e7_18 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等相关服务", .condition, .duty, "审核受委托的档案服务企业的安全保障能力和业务资质"⟩
theorem rule_8a4430e6e9e7_18 (e : Evidence) :
    review check_8a4430e6e9e7_18 e = present check_8a4430e6e9e7_18.mode ↔ matched check_8a4430e6e9e7_18 e :=
  present_iff check_8a4430e6e9e7_18 e
example : tests check_8a4430e6e9e7_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
