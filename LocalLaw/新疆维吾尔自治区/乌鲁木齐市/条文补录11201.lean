import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第二十一条（节选）　市人民代表大会专门委员会、常务委员会有关工作机构应当围绕工作大局，结合重点工作安排以及代表反映比较集中、涉及人民群众切身利益的重大问题，提出拟重点督办的代表建议，经市人民代表大会常务委员会主任会议审定后，交由有关机关、组织重点研究办理。
前一环节结束后的事项时序
-/
def check_03b132b1d4ce_21 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会有关工作机构应当围绕工作大局，结合重点工作安排以及代表反映比较集中、涉及人民群众切身利益的重大问题，提出拟重点督办的代表建议，经市人民代表大会常务委员会主任会议审定后", .done, "，交由有关机关、组织重点研究办理"⟩
theorem rule_03b132b1d4ce_21 (e : Evidence) :
    review check_03b132b1d4ce_21 e = .inOrder ↔ e.scope check_03b132b1d4ce_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_03b132b1d4ce_21.before = .yes ∧ requiredOutcome check_03b132b1d4ce_21 e = .yes ∧
      e.secondRecorded check_03b132b1d4ce_21.next = .yes ∧ ∃ i j, e.position check_03b132b1d4ce_21.before = some i ∧
        e.position check_03b132b1d4ce_21.next = some j ∧ i < j :=
  order_iff check_03b132b1d4ce_21 e
set_option maxRecDepth 4096 in
example : tests check_03b132b1d4ce_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十二条（节选）　市人民代表大会主席团在听取审议、通过市人民代表大会财政经济委员会关于本五年规划、本年度计划和预算草案的审查报告后，提出上年度计划和预算执行情况以及本年度计划和预算草案的决议草案，提交大会表决。
前一环节结束后的事项时序
-/
def check_55f0e797b17b_22 : Rule :=
  ⟨"市人民代表大会主席团在听取审议、通过市人民代表大会财政经济委员会关于本五年规划、本年度计划和预算草案的审查报告后", .done, "，提出上年度计划和预算执行情况以及本年度计划和预算草案的决议草案，提交大会表决"⟩
theorem rule_55f0e797b17b_22 (e : Evidence) :
    review check_55f0e797b17b_22 e = .inOrder ↔ e.scope check_55f0e797b17b_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_55f0e797b17b_22.before = .yes ∧ requiredOutcome check_55f0e797b17b_22 e = .yes ∧
      e.secondRecorded check_55f0e797b17b_22.next = .yes ∧ ∃ i j, e.position check_55f0e797b17b_22.before = some i ∧
        e.position check_55f0e797b17b_22.next = some j ∧ i < j :=
  order_iff check_55f0e797b17b_22 e
example : tests check_55f0e797b17b_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十五条（节选）　月均用水量在一千立方米以上的用水单位，应进行水量平衡测试，经市节水办验收合格后，领取《水量平衡测试合格证》，并定期进行复测。
经准许或通过后的事项时序
-/
def check_e2be91c522d3_15 : Rule :=
  ⟨"月均用水量在一千立方米以上的用水单位，应进行水量平衡测试，经市节水办验收合格后", .positive, "，领取《水量平衡测试合格证》，并定期进行复测"⟩
theorem rule_e2be91c522d3_15 (e : Evidence) :
    review check_e2be91c522d3_15 e = .inOrder ↔ e.scope check_e2be91c522d3_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e2be91c522d3_15.before = .yes ∧ requiredOutcome check_e2be91c522d3_15 e = .yes ∧
      e.secondRecorded check_e2be91c522d3_15.next = .yes ∧ ∃ i j, e.position check_e2be91c522d3_15.before = some i ∧
        e.position check_e2be91c522d3_15.next = some j ∧ i < j :=
  order_iff check_e2be91c522d3_15 e
example : tests check_e2be91c522d3_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第六条（节选）　市邮政管理机构根据邮政业发展的需要组织编制本市邮政业发展专项规划，报市人民政府批准后，依法纳入相应的规划实施。
经准许或通过后的事项时序
-/
def check_eb4dafc7cff9_6 : Rule :=
  ⟨"市邮政管理机构根据邮政业发展的需要组织编制本市邮政业发展专项规划，报市人民政府批准后", .positive, "，依法纳入相应的规划实施"⟩
theorem rule_eb4dafc7cff9_6 (e : Evidence) :
    review check_eb4dafc7cff9_6 e = .inOrder ↔ e.scope check_eb4dafc7cff9_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_eb4dafc7cff9_6.before = .yes ∧ requiredOutcome check_eb4dafc7cff9_6 e = .yes ∧
      e.secondRecorded check_eb4dafc7cff9_6.next = .yes ∧ ∃ i j, e.position check_eb4dafc7cff9_6.before = some i ∧
        e.position check_eb4dafc7cff9_6.next = some j ∧ i < j :=
  order_iff check_eb4dafc7cff9_6 e
example : tests check_eb4dafc7cff9_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
