import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第三十三条（节选）　本条例规定的城市主要街道、重点区域，由县级人民政府确定后向社会公布。
前一环节结束后的事项时序
-/
def check_3a2a65458642_33 : Rule :=
  ⟨"本条例规定的城市主要街道、重点区域，由县级人民政府确定后", .done, "向社会公布"⟩
theorem rule_3a2a65458642_33 (e : Evidence) :
    review check_3a2a65458642_33 e = .inOrder ↔ e.scope check_3a2a65458642_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3a2a65458642_33.before = .yes ∧ requiredOutcome check_3a2a65458642_33 e = .yes ∧
      e.secondRecorded check_3a2a65458642_33.next = .yes ∧ ∃ i j, e.position check_3a2a65458642_33.before = some i ∧
        e.position check_3a2a65458642_33.next = some j ∧ i < j :=
  order_iff check_3a2a65458642_33 e
example : tests check_3a2a65458642_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十一条（节选）　甜城湖保护规划经市人民政府批准后，报市人民代表大会常务委员会备案。
经准许或通过后的事项时序
-/
def check_5df02355e17d_11 : Rule :=
  ⟨"甜城湖保护规划经市人民政府批准后", .positive, "，报市人民代表大会常务委员会备案"⟩
theorem rule_5df02355e17d_11 (e : Evidence) :
    review check_5df02355e17d_11 e = .inOrder ↔ e.scope check_5df02355e17d_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5df02355e17d_11.before = .yes ∧ requiredOutcome check_5df02355e17d_11 e = .yes ∧
      e.secondRecorded check_5df02355e17d_11.next = .yes ∧ ∃ i j, e.position check_5df02355e17d_11.before = some i ∧
        e.position check_5df02355e17d_11.next = some j ∧ i < j :=
  order_iff check_5df02355e17d_11 e
example : tests check_5df02355e17d_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
