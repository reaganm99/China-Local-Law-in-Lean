import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十三条（节选）　常务委员会法制工作委员会，应当根据立法规划和实际情况，在每年的第四季度提出下一年度立法计划草案，经主任会议决定后，报送省人民代表大会常务委员会并及时向社会公布。
前一环节结束后的事项时序
-/
def check_8d757626c2e2_13 : Rule :=
  ⟨"常务委员会法制工作委员会，应当根据立法规划和实际情况，在每年的第四季度提出下一年度立法计划草案，经主任会议决定后", .done, "，报送省人民代表大会常务委员会并及时向社会公布"⟩
theorem rule_8d757626c2e2_13 (e : Evidence) :
    review check_8d757626c2e2_13 e = .inOrder ↔ e.scope check_8d757626c2e2_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8d757626c2e2_13.before = .yes ∧ requiredOutcome check_8d757626c2e2_13 e = .yes ∧
      e.secondRecorded check_8d757626c2e2_13.next = .yes ∧ ∃ i j, e.position check_8d757626c2e2_13.before = some i ∧
        e.position check_8d757626c2e2_13.next = some j ∧ i < j :=
  order_iff check_8d757626c2e2_13 e
example : tests check_8d757626c2e2_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
