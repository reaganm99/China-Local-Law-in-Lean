import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十七条（节选）　本办法经西藏自治区人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_4ea976024e74_27 : Rule :=
  ⟨"本办法经西藏自治区人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_4ea976024e74_27 (e : Evidence) :
    review check_4ea976024e74_27 e = .inOrder ↔ e.scope check_4ea976024e74_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4ea976024e74_27.before = .yes ∧ requiredOutcome check_4ea976024e74_27 e = .yes ∧
      e.secondRecorded check_4ea976024e74_27.next = .yes ∧ ∃ i j, e.position check_4ea976024e74_27.before = some i ∧
        e.position check_4ea976024e74_27.next = some j ∧ i < j :=
  order_iff check_4ea976024e74_27 e
example : tests check_4ea976024e74_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
