import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十九条（节选）　有关国家机关下列工作事项可以依托人大代表联络站，听取人大代表和人民群众的意见建议：（一）编制立法规划计划、制定地方性法规和开展立法后评估等立法工作；（二）编制监督计划、审议专项工作报告、开展执法检查等监督工作；（三）征集民生实事候选项目；（四）涉及改革发展稳定的重大问题、重大规划、重要政策的制定和实施工作；（五）其他需要听取人大代表和人民群众意见建议的事项。
列举事项的分项归属
-/
def check_b7bcab7ca50f_19 : Rule :=
  ⟨"有关国家机关下列工作事项可以依托人大代表联络站，听取人大代表和人民群众的意见建议：", .candidate, ["编制立法规划计划、制定地方性法规和开展立法后评估等立法工作", "编制监督计划、审议专项工作报告、开展执法检查等监督工作", "征集民生实事候选项目", "涉及改革发展稳定的重大问题、重大规划、重要政策的制定和实施工作", "其他需要听取人大代表和人民群众意见建议的事项"]⟩
theorem rule_b7bcab7ca50f_19 (e : Evidence) :
    confirmed check_b7bcab7ca50f_19 e = true ↔ e.sameCase = true ∧ e.common check_b7bcab7ca50f_19.head = .yes ∧
      (∃ s ∈ check_b7bcab7ca50f_19.items, matched check_b7bcab7ca50f_19 e s = true) ∧
      (requiresAll check_b7bcab7ca50f_19.mode = true → ∀ s ∈ check_b7bcab7ca50f_19.items, accounted check_b7bcab7ca50f_19 e s = true) :=
  confirmed_iff check_b7bcab7ca50f_19 e
set_option maxRecDepth 4096 in
example : tests check_b7bcab7ca50f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
