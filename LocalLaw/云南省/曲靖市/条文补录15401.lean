import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十九条（节选）　法律、行政法规授权的行政机关可以根据当事人申请，对下列当事人之间发生的、与行政管理活动密切相关的民事纠纷作出行政裁决：（一）自然资源权属争议；（二）知识产权侵权纠纷和补偿争议；（三）政府采购活动争议；（四）法律、行政法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4a84919ae7a7_29 : Rule :=
  ⟨"法律、行政法规授权的行政机关可以根据当事人申请，对下列当事人之间发生的、与行政管理活动密切相关的民事纠纷作出行政裁决：", .candidate, ["自然资源权属争议", "知识产权侵权纠纷和补偿争议", "政府采购活动争议", "法律、行政法规规定的其他事项"]⟩
theorem rule_4a84919ae7a7_29 (e : Evidence) :
    confirmed check_4a84919ae7a7_29 e = true ↔ e.sameCase = true ∧ e.common check_4a84919ae7a7_29.head = .yes ∧
      (∃ s ∈ check_4a84919ae7a7_29.items, matched check_4a84919ae7a7_29 e s = true) ∧
      (requiresAll check_4a84919ae7a7_29.mode = true → ∀ s ∈ check_4a84919ae7a7_29.items, accounted check_4a84919ae7a7_29 e s = true) :=
  confirmed_iff check_4a84919ae7a7_29 e
set_option maxRecDepth 4096 in
example : tests check_4a84919ae7a7_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第三十五条（节选）　施工单位违反本条例的，由住房城乡建设行政主管部门按照下列规定处罚：（一）违反第十三条规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款；（二）违反第二十九条第一款规定的，依照《建设工程安全生产管理条例》对单位进行处罚；对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下的罚款；（三）违反第二十九条第二款、第三款规定的，责令限期改正，处1万元以上3万元以下的罚款；对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下的罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_cb872867fa85_35 : Rule :=
  ⟨"施工单位违反本条例的，由住房城乡建设行政主管部门按照下列规定处罚：", .candidate, ["违反第十三条规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款", "违反第二十九条第一款规定的，依照《建设工程安全生产管理条例》对单位进行处罚；对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下的罚款", "违反第二十九条第二款、第三款规定的，责令限期改正，处1万元以上3万元以下的罚款；对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下的罚款"]⟩
theorem rule_cb872867fa85_35 (e : Evidence) :
    confirmed check_cb872867fa85_35 e = true ↔ e.sameCase = true ∧ e.common check_cb872867fa85_35.head = .yes ∧
      (∃ s ∈ check_cb872867fa85_35.items, matched check_cb872867fa85_35 e s = true) ∧
      (requiresAll check_cb872867fa85_35.mode = true → ∀ s ∈ check_cb872867fa85_35.items, accounted check_cb872867fa85_35 e s = true) :=
  confirmed_iff check_cb872867fa85_35 e
set_option maxRecDepth 4096 in
example : tests check_cb872867fa85_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
