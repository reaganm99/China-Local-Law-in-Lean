import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十九条（节选）　历史建筑保护名单公布后，住房城乡建设主管部门应当向历史建筑所有权人或者管理人颁发历史建筑保护证书。
前一环节结束后的事项时序
-/
def check_cea88217bc4f_29 : Rule :=
  ⟨"历史建筑保护名单公布后", .done, "，住房城乡建设主管部门应当向历史建筑所有权人或者管理人颁发历史建筑保护证书"⟩
theorem rule_cea88217bc4f_29 (e : Evidence) :
    review check_cea88217bc4f_29 e = .inOrder ↔ e.scope check_cea88217bc4f_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_cea88217bc4f_29.before = .yes ∧ requiredOutcome check_cea88217bc4f_29 e = .yes ∧
      e.secondRecorded check_cea88217bc4f_29.next = .yes ∧ ∃ i j, e.position check_cea88217bc4f_29.before = some i ∧
        e.position check_cea88217bc4f_29.next = some j ∧ i < j :=
  order_iff check_cea88217bc4f_29 e
example : tests check_cea88217bc4f_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
