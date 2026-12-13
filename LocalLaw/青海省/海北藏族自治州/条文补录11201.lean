import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十四条（节选）　州人民代表大会通过的自治条例、单行条例、地方性法规草案，由常务委员会报请省人大常委会批准后发布公告予以公布。
经准许或通过后的事项时序
-/
def check_8a2adb595eb6_24 : Rule :=
  ⟨"州人民代表大会通过的自治条例、单行条例、地方性法规草案，由常务委员会报请省人大常委会批准后", .positive, "发布公告予以公布"⟩
theorem rule_8a2adb595eb6_24 (e : Evidence) :
    review check_8a2adb595eb6_24 e = .inOrder ↔ e.scope check_8a2adb595eb6_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8a2adb595eb6_24.before = .yes ∧ requiredOutcome check_8a2adb595eb6_24 e = .yes ∧
      e.secondRecorded check_8a2adb595eb6_24.next = .yes ∧ ∃ i j, e.position check_8a2adb595eb6_24.before = some i ∧
        e.position check_8a2adb595eb6_24.next = some j ∧ i < j :=
  order_iff check_8a2adb595eb6_24 e
example : tests check_8a2adb595eb6_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十一条（节选）　常务委员会通过的地方性法规草案，由常务委员会报请省人大常委会批准后，发布公告予以公布。
经准许或通过后的事项时序
-/
def check_8a2adb595eb6_41 : Rule :=
  ⟨"常务委员会通过的地方性法规草案，由常务委员会报请省人大常委会批准后", .positive, "，发布公告予以公布"⟩
theorem rule_8a2adb595eb6_41 (e : Evidence) :
    review check_8a2adb595eb6_41 e = .inOrder ↔ e.scope check_8a2adb595eb6_41.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8a2adb595eb6_41.before = .yes ∧ requiredOutcome check_8a2adb595eb6_41 e = .yes ∧
      e.secondRecorded check_8a2adb595eb6_41.next = .yes ∧ ∃ i j, e.position check_8a2adb595eb6_41.before = some i ∧
        e.position check_8a2adb595eb6_41.next = some j ∧ i < j :=
  order_iff check_8a2adb595eb6_41 e
example : tests check_8a2adb595eb6_41 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
