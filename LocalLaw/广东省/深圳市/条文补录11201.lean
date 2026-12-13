import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第三十六条（节选）　轮候规则由市主管部门制定，报市人民政府批准后执行。
经准许或通过后的事项时序
-/
def check_7257f4aa1490_36 : Rule :=
  ⟨"轮候规则由市主管部门制定，报市人民政府批准后", .positive, "执行"⟩
theorem rule_7257f4aa1490_36 (e : Evidence) :
    review check_7257f4aa1490_36 e = .inOrder ↔ e.scope check_7257f4aa1490_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7257f4aa1490_36.before = .yes ∧ requiredOutcome check_7257f4aa1490_36 e = .yes ∧
      e.secondRecorded check_7257f4aa1490_36.next = .yes ∧ ∃ i j, e.position check_7257f4aa1490_36.before = some i ∧
        e.position check_7257f4aa1490_36.next = some j ∧ i < j :=
  order_iff check_7257f4aa1490_36 e
example : tests check_7257f4aa1490_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十三条（节选）　法规解释由负责该法规初审工作的市人民代表大会专门委员会、常务委员会工作机构拟订法规解释草案提交市人民代表大会法制委员会审议后，提请主任会议决定列入常务委员会会议议程。
前一环节结束后的事项时序
-/
def check_eed50226ea34_63 : Rule :=
  ⟨"法规解释由负责该法规初审工作的市人民代表大会专门委员会、常务委员会工作机构拟订法规解释草案提交市人民代表大会法制委员会审议后", .done, "，提请主任会议决定列入常务委员会会议议程"⟩
theorem rule_eed50226ea34_63 (e : Evidence) :
    review check_eed50226ea34_63 e = .inOrder ↔ e.scope check_eed50226ea34_63.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_eed50226ea34_63.before = .yes ∧ requiredOutcome check_eed50226ea34_63 e = .yes ∧
      e.secondRecorded check_eed50226ea34_63.next = .yes ∧ ∃ i j, e.position check_eed50226ea34_63.before = some i ∧
        e.position check_eed50226ea34_63.next = some j ∧ i < j :=
  order_iff check_eed50226ea34_63 e
example : tests check_eed50226ea34_63 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
