import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十一条（节选）　本市行政区域内，下列重要基础设施周边区域禁止取用地下水：（一）高速铁路线路路堤坡脚、路堑坡顶或者铁路桥梁外侧起向外各200米范围；（二）南水北调及配套工程保护范围；（三）处于地面严重沉降区的重要输气管线保护范围；（四）法律、法规规定的其它区域。
列举禁令的行为命中
-/
def check_f5e44d2c5062_11 : Rule :=
  ⟨"本市行政区域内，下列重要基础设施周边区域禁止取用地下水：", .prohibited, ["高速铁路线路路堤坡脚、路堑坡顶或者铁路桥梁外侧起向外各200米范围", "南水北调及配套工程保护范围", "处于地面严重沉降区的重要输气管线保护范围", "法律、法规规定的其它区域"]⟩
theorem rule_f5e44d2c5062_11 (e : Evidence) :
    confirmed check_f5e44d2c5062_11 e = true ↔ e.sameCase = true ∧ e.common check_f5e44d2c5062_11.head = .yes ∧
      (∃ s ∈ check_f5e44d2c5062_11.items, matched check_f5e44d2c5062_11 e s = true) ∧
      (requiresAll check_f5e44d2c5062_11.mode = true → ∀ s ∈ check_f5e44d2c5062_11.items, accounted check_f5e44d2c5062_11 e s = true) :=
  confirmed_iff check_f5e44d2c5062_11 e
set_option maxRecDepth 4096 in
example : tests check_f5e44d2c5062_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
