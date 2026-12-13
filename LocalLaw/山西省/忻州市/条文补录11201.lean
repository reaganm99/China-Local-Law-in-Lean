import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十九条（节选）　代表大会会议的选举办法，由主席团提交各代表团审议后，提请大会全体会议通过。
前一环节结束后的事项时序
-/
def check_7984eee300de_39 : Rule :=
  ⟨"代表大会会议的选举办法，由主席团提交各代表团审议后", .done, "，提请大会全体会议通过"⟩
theorem rule_7984eee300de_39 (e : Evidence) :
    review check_7984eee300de_39 e = .inOrder ↔ e.scope check_7984eee300de_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7984eee300de_39.before = .yes ∧ requiredOutcome check_7984eee300de_39 e = .yes ∧
      e.secondRecorded check_7984eee300de_39.next = .yes ∧ ∃ i j, e.position check_7984eee300de_39.before = some i ∧
        e.position check_7984eee300de_39.next = some j ∧ i < j :=
  order_iff check_7984eee300de_39 e
example : tests check_7984eee300de_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
