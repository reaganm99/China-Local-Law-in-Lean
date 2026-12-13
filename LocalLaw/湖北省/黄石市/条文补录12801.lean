import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十七条（节选）　房屋所有权人或者实际使用人、管理人不得擅自实施下列影响房屋安全的行为：（一）拆改除具有抗震、防火整体功能以外的房屋主体结构；（二）增加房屋层数，改变房屋高度；（三）改造房屋结构，改变房屋用途；（四）其他影响房屋安全的行为。
列举禁令的行为命中
-/
def check_706422380809_17 : Rule :=
  ⟨"房屋所有权人或者实际使用人、管理人不得擅自实施下列影响房屋安全的行为：", .prohibited, ["拆改除具有抗震、防火整体功能以外的房屋主体结构", "增加房屋层数，改变房屋高度", "改造房屋结构，改变房屋用途", "其他影响房屋安全的行为"]⟩
theorem rule_706422380809_17 (e : Evidence) :
    confirmed check_706422380809_17 e = true ↔ e.sameCase = true ∧ e.common check_706422380809_17.head = .yes ∧
      (∃ s ∈ check_706422380809_17.items, matched check_706422380809_17 e s = true) ∧
      (requiresAll check_706422380809_17.mode = true → ∀ s ∈ check_706422380809_17.items, accounted check_706422380809_17 e s = true) :=
  confirmed_iff check_706422380809_17 e
set_option maxRecDepth 4096 in
example : tests check_706422380809_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
