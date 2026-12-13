import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第二十二条（节选）　向州人民代表大会提出的自治条例、单行条例、地方性法规案，一般应当经两次常务委员会会议审议后，列入州人民代表大会建议议程。
前一环节结束后的事项时序
-/
def check_ce90999cf0a1_22 : Rule :=
  ⟨"向州人民代表大会提出的自治条例、单行条例、地方性法规案，一般应当经两次常务委员会会议审议后", .done, "，列入州人民代表大会建议议程"⟩
theorem rule_ce90999cf0a1_22 (e : Evidence) :
    review check_ce90999cf0a1_22 e = .inOrder ↔ e.scope check_ce90999cf0a1_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ce90999cf0a1_22.before = .yes ∧ requiredOutcome check_ce90999cf0a1_22 e = .yes ∧
      e.secondRecorded check_ce90999cf0a1_22.next = .yes ∧ ∃ i j, e.position check_ce90999cf0a1_22.before = some i ∧
        e.position check_ce90999cf0a1_22.next = some j ∧ i < j :=
  order_iff check_ce90999cf0a1_22 e
example : tests check_ce90999cf0a1_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十一条（节选）　州人民代表大会通过的自治条例、单行条例、地方性法规，由常务委员会报请省人大常委会批准后，发布公告予以公布。
经准许或通过后的事项时序
-/
def check_ce90999cf0a1_31 : Rule :=
  ⟨"州人民代表大会通过的自治条例、单行条例、地方性法规，由常务委员会报请省人大常委会批准后", .positive, "，发布公告予以公布"⟩
theorem rule_ce90999cf0a1_31 (e : Evidence) :
    review check_ce90999cf0a1_31 e = .inOrder ↔ e.scope check_ce90999cf0a1_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ce90999cf0a1_31.before = .yes ∧ requiredOutcome check_ce90999cf0a1_31 e = .yes ∧
      e.secondRecorded check_ce90999cf0a1_31.next = .yes ∧ ∃ i j, e.position check_ce90999cf0a1_31.before = some i ∧
        e.position check_ce90999cf0a1_31.next = some j ∧ i < j :=
  order_iff check_ce90999cf0a1_31 e
example : tests check_ce90999cf0a1_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四十八条（节选）　常务委员会通过的地方性法规，由常务委员会报请省人大常委会批准后，发布公告予以公布。
经准许或通过后的事项时序
-/
def check_ce90999cf0a1_48 : Rule :=
  ⟨"常务委员会通过的地方性法规，由常务委员会报请省人大常委会批准后", .positive, "，发布公告予以公布"⟩
theorem rule_ce90999cf0a1_48 (e : Evidence) :
    review check_ce90999cf0a1_48 e = .inOrder ↔ e.scope check_ce90999cf0a1_48.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ce90999cf0a1_48.before = .yes ∧ requiredOutcome check_ce90999cf0a1_48 e = .yes ∧
      e.secondRecorded check_ce90999cf0a1_48.next = .yes ∧ ∃ i j, e.position check_ce90999cf0a1_48.before = some i ∧
        e.position check_ce90999cf0a1_48.next = some j ∧ i < j :=
  order_iff check_ce90999cf0a1_48 e
example : tests check_ce90999cf0a1_48 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
