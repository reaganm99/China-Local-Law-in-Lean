import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十六条（节选）　志愿者的权利:(一)自愿参加或者退出志愿服务活动和志愿服务组织;(二)获得志愿服务活动真实、必要的信息;(三)获得参加志愿服务活动必要的条件和安全保障;(四)参加志愿服务组织提供的有关培训;(五)对志愿服务活动组织的工作进行监督、提出建议和意见;(六)请求志愿服务组织帮助解决参加志愿服务活动中遇到的困难;(七)要求志愿服务组织出具志愿服务证明;(八)法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_984b0df7da74_16 : Rule :=
  ⟨"志愿者的权利:", .candidate, ["自愿参加或者退出志愿服务活动和志愿服务组织", "获得志愿服务活动真实、必要的信息", "获得参加志愿服务活动必要的条件和安全保障", "参加志愿服务组织提供的有关培训", "对志愿服务活动组织的工作进行监督、提出建议和意见", "请求志愿服务组织帮助解决参加志愿服务活动中遇到的困难", "要求志愿服务组织出具志愿服务证明", "法律、法规规定的其他权利"]⟩
theorem rule_984b0df7da74_16 (e : Evidence) :
    confirmed check_984b0df7da74_16 e = true ↔ e.sameCase = true ∧ e.common check_984b0df7da74_16.head = .yes ∧
      (∃ s ∈ check_984b0df7da74_16.items, matched check_984b0df7da74_16 e s = true) ∧
      (requiresAll check_984b0df7da74_16.mode = true → ∀ s ∈ check_984b0df7da74_16.items, accounted check_984b0df7da74_16 e s = true) :=
  confirmed_iff check_984b0df7da74_16 e
set_option maxRecDepth 4096 in
example : tests check_984b0df7da74_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
