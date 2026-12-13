import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十三条（节选）　砂石料采矿权具备下列条件，经市自然资源主管部门同意，可以转让他人：（一）已经取得砂石料采矿权的企业，因企业合并、分立，与他人合资、合作经营，或者因企业资产出售以及有其他变更企业资产产权的情形，需要变更砂石料采矿权主体的；（二）砂石料采矿权人投入砂石料采矿生产满一年；（三）砂石料采矿权属无争议；（四）按照国家和自治区有关规定已经缴纳资源税、采矿权使用费（占用费）和采矿权价款；（五）国务院和自治区自然资源主管部门规定的其他条件。
列举事项的分项归属
-/
def check_ad216f7c397d_23 : Rule :=
  ⟨"砂石料采矿权具备下列条件，经市自然资源主管部门同意，可以转让他人：", .candidate, ["已经取得砂石料采矿权的企业，因企业合并、分立，与他人合资、合作经营，或者因企业资产出售以及有其他变更企业资产产权的情形，需要变更砂石料采矿权主体的", "砂石料采矿权人投入砂石料采矿生产满一年", "砂石料采矿权属无争议", "按照国家和自治区有关规定已经缴纳资源税、采矿权使用费（占用费）和采矿权价款", "国务院和自治区自然资源主管部门规定的其他条件"]⟩
theorem rule_ad216f7c397d_23 (e : Evidence) :
    confirmed check_ad216f7c397d_23 e = true ↔ e.sameCase = true ∧ e.common check_ad216f7c397d_23.head = .yes ∧
      (∃ s ∈ check_ad216f7c397d_23.items, matched check_ad216f7c397d_23 e s = true) ∧
      (requiresAll check_ad216f7c397d_23.mode = true → ∀ s ∈ check_ad216f7c397d_23.items, accounted check_ad216f7c397d_23 e s = true) :=
  confirmed_iff check_ad216f7c397d_23 e
set_option maxRecDepth 4096 in
example : tests check_ad216f7c397d_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
