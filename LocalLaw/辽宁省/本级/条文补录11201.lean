import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十三条（节选）　省人大常委会每年选择一些关系改革发展稳定大局和群众切身利益、社会普遍关注的代表建议、批评和意见，经主任会议研究同意后，由省人大常委会主任会议组成人员、相关专门委员会督办，交由有关机关、组织研究处理。
经准许或通过后的事项时序
-/
def check_e9a340d2d2fb_13 : Rule :=
  ⟨"省人大常委会每年选择一些关系改革发展稳定大局和群众切身利益、社会普遍关注的代表建议、批评和意见，经主任会议研究同意后", .positive, "，由省人大常委会主任会议组成人员、相关专门委员会督办，交由有关机关、组织研究处理"⟩
theorem rule_e9a340d2d2fb_13 (e : Evidence) :
    review check_e9a340d2d2fb_13 e = .inOrder ↔ e.scope check_e9a340d2d2fb_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e9a340d2d2fb_13.before = .yes ∧ requiredOutcome check_e9a340d2d2fb_13 e = .yes ∧
      e.secondRecorded check_e9a340d2d2fb_13.next = .yes ∧ ∃ i j, e.position check_e9a340d2d2fb_13.before = some i ∧
        e.position check_e9a340d2d2fb_13.next = some j ∧ i < j :=
  order_iff check_e9a340d2d2fb_13 e
example : tests check_e9a340d2d2fb_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十七条（节选）　主席团会议听取各项工作报告审议情况的汇报，听取有关报告修改情况的汇报以及计划和预算审查结果的报告，并将各项报告的决议草案交由各代表团审议后，提请大会全体会议表决。
前一环节结束后的事项时序
-/
def check_43e1d2b81e64_37 : Rule :=
  ⟨"主席团会议听取各项工作报告审议情况的汇报，听取有关报告修改情况的汇报以及计划和预算审查结果的报告，并将各项报告的决议草案交由各代表团审议后", .done, "，提请大会全体会议表决"⟩
theorem rule_43e1d2b81e64_37 (e : Evidence) :
    review check_43e1d2b81e64_37 e = .inOrder ↔ e.scope check_43e1d2b81e64_37.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_43e1d2b81e64_37.before = .yes ∧ requiredOutcome check_43e1d2b81e64_37 e = .yes ∧
      e.secondRecorded check_43e1d2b81e64_37.next = .yes ∧ ∃ i j, e.position check_43e1d2b81e64_37.before = some i ∧
        e.position check_43e1d2b81e64_37.next = some j ∧ i < j :=
  order_iff check_43e1d2b81e64_37 e
example : tests check_43e1d2b81e64_37 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十二条（节选）　失业人员在领取失业保险金期间，参加有关部门批准的培训机构组织的培训，所需费用比照同类专业培训费标准，经失业保险经办机构审核后，予以职业培训补贴。
前一环节结束后的事项时序
-/
def check_3aadb7c6210c_22 : Rule :=
  ⟨"失业人员在领取失业保险金期间，参加有关部门批准的培训机构组织的培训，所需费用比照同类专业培训费标准，经失业保险经办机构审核后", .done, "，予以职业培训补贴"⟩
theorem rule_3aadb7c6210c_22 (e : Evidence) :
    review check_3aadb7c6210c_22 e = .inOrder ↔ e.scope check_3aadb7c6210c_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3aadb7c6210c_22.before = .yes ∧ requiredOutcome check_3aadb7c6210c_22 e = .yes ∧
      e.secondRecorded check_3aadb7c6210c_22.next = .yes ∧ ∃ i j, e.position check_3aadb7c6210c_22.before = some i ∧
        e.position check_3aadb7c6210c_22.next = some j ∧ i < j :=
  order_iff check_3aadb7c6210c_22 e
example : tests check_3aadb7c6210c_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十三条（节选）　各级农业技术推广机构应有计划地吸收大中专毕业生，对分配到乡农业技术推广机构的大中专院校毕业生，由县人民政府人事、财政部门核准后解决人员编制和经费。
经准许或通过后的事项时序
-/
def check_32defba479e6_13 : Rule :=
  ⟨"各级农业技术推广机构应有计划地吸收大中专毕业生，对分配到乡农业技术推广机构的大中专院校毕业生，由县人民政府人事、财政部门核准后", .positive, "解决人员编制和经费"⟩
theorem rule_32defba479e6_13 (e : Evidence) :
    review check_32defba479e6_13 e = .inOrder ↔ e.scope check_32defba479e6_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_32defba479e6_13.before = .yes ∧ requiredOutcome check_32defba479e6_13 e = .yes ∧
      e.secondRecorded check_32defba479e6_13.next = .yes ∧ ∃ i j, e.position check_32defba479e6_13.before = some i ∧
        e.position check_32defba479e6_13.next = some j ∧ i < j :=
  order_iff check_32defba479e6_13 e
example : tests check_32defba479e6_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
