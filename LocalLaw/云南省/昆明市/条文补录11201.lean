import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十八条（节选）　经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后，由法制委员会提出审议结果报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决。
前一环节结束后的事项时序
-/
def check_ad2f08168a05_38 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后", .done, "，由法制委员会提出审议结果报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决"⟩
theorem rule_ad2f08168a05_38 (e : Evidence) :
    review check_ad2f08168a05_38 e = .inOrder ↔ e.scope check_ad2f08168a05_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ad2f08168a05_38.before = .yes ∧ requiredOutcome check_ad2f08168a05_38 e = .yes ∧
      e.secondRecorded check_ad2f08168a05_38.next = .yes ∧ ∃ i j, e.position check_ad2f08168a05_38.before = some i ∧
        e.position check_ad2f08168a05_38.next = some j ∧ i < j :=
  order_iff check_ad2f08168a05_38 e
example : tests check_ad2f08168a05_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十六条（节选）　市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议作出相应的决议。
前一环节结束后的事项时序
-/
def check_2a43a59234a9_46 : Rule :=
  ⟨"市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后", .done, "，会议作出相应的决议"⟩
theorem rule_2a43a59234a9_46 (e : Evidence) :
    review check_2a43a59234a9_46 e = .inOrder ↔ e.scope check_2a43a59234a9_46.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2a43a59234a9_46.before = .yes ∧ requiredOutcome check_2a43a59234a9_46 e = .yes ∧
      e.secondRecorded check_2a43a59234a9_46.next = .yes ∧ ∃ i j, e.position check_2a43a59234a9_46.before = some i ∧
        e.position check_2a43a59234a9_46.next = some j ∧ i < j :=
  order_iff check_2a43a59234a9_46 e
example : tests check_2a43a59234a9_46 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十条（节选）　因公共建设需要临时占用公园绿地的，应当经公园管理单位同意后，报园林绿化行政管理部门批准。
经准许或通过后的事项时序
-/
def check_e033b96895f6_10 : Rule :=
  ⟨"因公共建设需要临时占用公园绿地的，应当经公园管理单位同意后", .positive, "，报园林绿化行政管理部门批准"⟩
theorem rule_e033b96895f6_10 (e : Evidence) :
    review check_e033b96895f6_10 e = .inOrder ↔ e.scope check_e033b96895f6_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e033b96895f6_10.before = .yes ∧ requiredOutcome check_e033b96895f6_10 e = .yes ∧
      e.secondRecorded check_e033b96895f6_10.next = .yes ∧ ∃ i j, e.position check_e033b96895f6_10.before = some i ∧
        e.position check_e033b96895f6_10.next = some j ∧ i < j :=
  order_iff check_e033b96895f6_10 e
example : tests check_e033b96895f6_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十五条（节选）　县（市、区）城市道路行政主管部门按照城市道路的等级、数量及养护和维修的定额，逐年核定养护和维修经费，经同级人民政府审核后，纳入同级财政预算。
前一环节结束后的事项时序
-/
def check_683f3652a228_15 : Rule :=
  ⟨"县（市、区）城市道路行政主管部门按照城市道路的等级、数量及养护和维修的定额，逐年核定养护和维修经费，经同级人民政府审核后", .done, "，纳入同级财政预算"⟩
theorem rule_683f3652a228_15 (e : Evidence) :
    review check_683f3652a228_15 e = .inOrder ↔ e.scope check_683f3652a228_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_683f3652a228_15.before = .yes ∧ requiredOutcome check_683f3652a228_15 e = .yes ∧
      e.secondRecorded check_683f3652a228_15.next = .yes ∧ ∃ i j, e.position check_683f3652a228_15.before = some i ∧
        e.position check_683f3652a228_15.next = some j ∧ i < j :=
  order_iff check_683f3652a228_15 e
example : tests check_683f3652a228_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
