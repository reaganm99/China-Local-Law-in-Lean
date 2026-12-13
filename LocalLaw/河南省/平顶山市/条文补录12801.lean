import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三十三条（节选）　市、县（市、区）人民政府有关部门履行河道采砂管理职责时，有权采取下列措施：（一）进入被检查单位场所进行调查、取证；（二）要求被检查单位如实提供有关的文件、证照、销售运单等资料；（三）责令被检查单位停止违反本条例的行为，履行法定义务；（四）依法扣押非法采（运）砂机具以及非法采（运）的砂石。
列举事项的分项归属
-/
def check_64c74ade5b74_33 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门履行河道采砂管理职责时，有权采取下列措施：", .candidate, ["进入被检查单位场所进行调查、取证", "要求被检查单位如实提供有关的文件、证照、销售运单等资料", "责令被检查单位停止违反本条例的行为，履行法定义务", "依法扣押非法采（运）砂机具以及非法采（运）的砂石"]⟩
theorem rule_64c74ade5b74_33 (e : Evidence) :
    confirmed check_64c74ade5b74_33 e = true ↔ e.sameCase = true ∧ e.common check_64c74ade5b74_33.head = .yes ∧
      (∃ s ∈ check_64c74ade5b74_33.items, matched check_64c74ade5b74_33 e s = true) ∧
      (requiresAll check_64c74ade5b74_33.mode = true → ∀ s ∈ check_64c74ade5b74_33.items, accounted check_64c74ade5b74_33 e s = true) :=
  confirmed_iff check_64c74ade5b74_33 e
set_option maxRecDepth 4096 in
example : tests check_64c74ade5b74_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
