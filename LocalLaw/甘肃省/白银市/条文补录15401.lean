import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十一条（节选）　平台及承办单位应当采取下列措施，主动发现问题、解决问题：（一）预判季节性、周期性问题，制定工作预案，做好应对准备；（二）研究新业态、新领域问题，加强服务指导和监督管理；（三）专题研究反映集中、反复提出的诉求，开展源头治理；（四）运用大数据、云计算、人工智能等技术手段，对诉求信息进行动态监测和综合分析。
连续编号分项核对·逐项要求的履行记录
-/
def check_6a8630801f77_21 : Rule :=
  ⟨"平台及承办单位应当采取下列措施，主动发现问题、解决问题：", .duty, ["预判季节性、周期性问题，制定工作预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理", "专题研究反映集中、反复提出的诉求，开展源头治理", "运用大数据、云计算、人工智能等技术手段，对诉求信息进行动态监测和综合分析"]⟩
theorem rule_6a8630801f77_21 (e : Evidence) :
    confirmed check_6a8630801f77_21 e = true ↔ e.sameCase = true ∧ e.common check_6a8630801f77_21.head = .yes ∧
      (∃ s ∈ check_6a8630801f77_21.items, matched check_6a8630801f77_21 e s = true) ∧
      (requiresAll check_6a8630801f77_21.mode = true → ∀ s ∈ check_6a8630801f77_21.items, accounted check_6a8630801f77_21 e s = true) :=
  confirmed_iff check_6a8630801f77_21 e
set_option maxRecDepth 4096 in
example : tests check_6a8630801f77_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
