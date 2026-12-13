import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十条（节选）　地方性法规案经常务委员会会议一次审议即交付表决的，由常务委员会在全体会议上听取提案人的说明，经分组会议审议后，由法制委员会提出法规草案审议结果的报告和地方性法规草案表决稿。
前一环节结束后的事项时序
-/
def check_36c6976a8d08_50 : Rule :=
  ⟨"地方性法规案经常务委员会会议一次审议即交付表决的，由常务委员会在全体会议上听取提案人的说明，经分组会议审议后", .done, "，由法制委员会提出法规草案审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_36c6976a8d08_50 (e : Evidence) :
    review check_36c6976a8d08_50 e = .inOrder ↔ e.scope check_36c6976a8d08_50.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_36c6976a8d08_50.before = .yes ∧ requiredOutcome check_36c6976a8d08_50 e = .yes ∧
      e.secondRecorded check_36c6976a8d08_50.next = .yes ∧ ∃ i j, e.position check_36c6976a8d08_50.before = some i ∧
        e.position check_36c6976a8d08_50.next = some j ∧ i < j :=
  order_iff check_36c6976a8d08_50 e
example : tests check_36c6976a8d08_50 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十九条（节选）　主席团提出的各项报告的决议草案交由各代表团讨论后，提请大会全体会议表决。
前一环节结束后的事项时序
-/
def check_212099df0f53_39 : Rule :=
  ⟨"主席团提出的各项报告的决议草案交由各代表团讨论后", .done, "，提请大会全体会议表决"⟩
theorem rule_212099df0f53_39 (e : Evidence) :
    review check_212099df0f53_39 e = .inOrder ↔ e.scope check_212099df0f53_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_212099df0f53_39.before = .yes ∧ requiredOutcome check_212099df0f53_39 e = .yes ∧
      e.secondRecorded check_212099df0f53_39.next = .yes ∧ ∃ i j, e.position check_212099df0f53_39.before = some i ∧
        e.position check_212099df0f53_39.next = some j ∧ i < j :=
  order_iff check_212099df0f53_39 e
example : tests check_212099df0f53_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十八条（节选）　以划拨方式取得国有建设用地使用权的，建设单位向市、县（市）人民政府自然资源主管部门提出建设用地规划许可申请，经有批准权的人民政府批准后，市、县（市）人民政府自然资源主管部门向建设单位同步办理建设用地规划许可证、国有建设用地划拨决定书。
经准许或通过后的事项时序
-/
def check_a10de80f26eb_48 : Rule :=
  ⟨"以划拨方式取得国有建设用地使用权的，建设单位向市、县（市）人民政府自然资源主管部门提出建设用地规划许可申请，经有批准权的人民政府批准后", .positive, "，市、县（市）人民政府自然资源主管部门向建设单位同步办理建设用地规划许可证、国有建设用地划拨决定书"⟩
theorem rule_a10de80f26eb_48 (e : Evidence) :
    review check_a10de80f26eb_48 e = .inOrder ↔ e.scope check_a10de80f26eb_48.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a10de80f26eb_48.before = .yes ∧ requiredOutcome check_a10de80f26eb_48 e = .yes ∧
      e.secondRecorded check_a10de80f26eb_48.next = .yes ∧ ∃ i j, e.position check_a10de80f26eb_48.before = some i ∧
        e.position check_a10de80f26eb_48.next = some j ∧ i < j :=
  order_iff check_a10de80f26eb_48 e
example : tests check_a10de80f26eb_48 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
