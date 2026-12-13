import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十八条（节选）　农村公路养护资金主要来源包括：（一）县级以上人民政府安排的财政预算资金；（二）中央及地方补助的专项资金；（三）村民委员会通过“一事一议”等方式筹集的用于村道养护的资金；（四）企业、个人等社会捐助，或者通过市场化融资等方式筹集的资金。
列举事项的分项归属
-/
def check_755d4a1cd18f_28 : Rule :=
  ⟨"农村公路养护资金主要来源包括：", .candidate, ["县级以上人民政府安排的财政预算资金", "中央及地方补助的专项资金", "村民委员会通过“一事一议”等方式筹集的用于村道养护的资金", "企业、个人等社会捐助，或者通过市场化融资等方式筹集的资金"]⟩
theorem rule_755d4a1cd18f_28 (e : Evidence) :
    confirmed check_755d4a1cd18f_28 e = true ↔ e.sameCase = true ∧ e.common check_755d4a1cd18f_28.head = .yes ∧
      (∃ s ∈ check_755d4a1cd18f_28.items, matched check_755d4a1cd18f_28 e s = true) ∧
      (requiresAll check_755d4a1cd18f_28.mode = true → ∀ s ∈ check_755d4a1cd18f_28.items, accounted check_755d4a1cd18f_28 e s = true) :=
  confirmed_iff check_755d4a1cd18f_28 e
set_option maxRecDepth 4096 in
example : tests check_755d4a1cd18f_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
