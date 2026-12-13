import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十八条（节选）　禁烟场所的经营者、管理者应当履行以下职责：(一)建立禁烟管理制度，做好禁烟宣传教育工作；(二)在禁烟场所设置明显的禁烟标识和举报投诉电话;(三)不得在禁烟场所提供烟具和附有烟草广告的物品;(四)开展禁烟检查工作，制作并留存相关记录;(五)对在禁烟场所内的吸烟者予以劝阻或要求其离开;对不听劝阻且不离开的，向当地爱卫会或所在场所的行政主管部门投诉举报。
职责清单中适用项目的记录
-/
def check_a3af22f897c6_18 : Rule :=
  ⟨"禁烟场所的经营者、管理者应当履行以下职责：", .role, ["建立禁烟管理制度，做好禁烟宣传教育工作", "在禁烟场所设置明显的禁烟标识和举报投诉电话", "不得在禁烟场所提供烟具和附有烟草广告的物品", "开展禁烟检查工作，制作并留存相关记录", "对在禁烟场所内的吸烟者予以劝阻或要求其离开;对不听劝阻且不离开的，向当地爱卫会或所在场所的行政主管部门投诉举报"]⟩
theorem rule_a3af22f897c6_18 (e : Evidence) :
    confirmed check_a3af22f897c6_18 e = true ↔ e.sameCase = true ∧ e.common check_a3af22f897c6_18.head = .yes ∧
      (∃ s ∈ check_a3af22f897c6_18.items, matched check_a3af22f897c6_18 e s = true) ∧
      (requiresAll check_a3af22f897c6_18.mode = true → ∀ s ∈ check_a3af22f897c6_18.items, accounted check_a3af22f897c6_18 e s = true) :=
  confirmed_iff check_a3af22f897c6_18 e
set_option maxRecDepth 4096 in
example : tests check_a3af22f897c6_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
