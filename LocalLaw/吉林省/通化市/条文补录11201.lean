import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三十一条（节选）　拟订常务委员会关于有关报告的决议草案，经常务委员会会议审议后，提请全体会议通过。
前一环节结束后的事项时序
-/
def check_9b4706e3e2e7_31 : Rule :=
  ⟨"拟订常务委员会关于有关报告的决议草案，经常务委员会会议审议后", .done, "，提请全体会议通过"⟩
theorem rule_9b4706e3e2e7_31 (e : Evidence) :
    review check_9b4706e3e2e7_31 e = .inOrder ↔ e.scope check_9b4706e3e2e7_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9b4706e3e2e7_31.before = .yes ∧ requiredOutcome check_9b4706e3e2e7_31 e = .yes ∧
      e.secondRecorded check_9b4706e3e2e7_31.next = .yes ∧ ∃ i j, e.position check_9b4706e3e2e7_31.before = some i ∧
        e.position check_9b4706e3e2e7_31.next = some j ∧ i < j :=
  order_iff check_9b4706e3e2e7_31 e
example : tests check_9b4706e3e2e7_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三十三条（节选）　拟订常务委员会年度工作要点草案，提请常务委员会会议审议后组织实施。
前一环节结束后的事项时序
-/
def check_9b4706e3e2e7_33 : Rule :=
  ⟨"拟订常务委员会年度工作要点草案，提请常务委员会会议审议后", .done, "组织实施"⟩
theorem rule_9b4706e3e2e7_33 (e : Evidence) :
    review check_9b4706e3e2e7_33 e = .inOrder ↔ e.scope check_9b4706e3e2e7_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9b4706e3e2e7_33.before = .yes ∧ requiredOutcome check_9b4706e3e2e7_33 e = .yes ∧
      e.secondRecorded check_9b4706e3e2e7_33.next = .yes ∧ ∃ i j, e.position check_9b4706e3e2e7_33.before = some i ∧
        e.position check_9b4706e3e2e7_33.next = some j ∧ i < j :=
  order_iff check_9b4706e3e2e7_33 e
example : tests check_9b4706e3e2e7_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第六十条（节选）　市人民代表大会通过的地方性法规经省人民代表大会常务委员会批准后，以市人民代表大会常务委员会公告予以公布。
经准许或通过后的事项时序
-/
def check_cad2e06e1f75_60 : Rule :=
  ⟨"市人民代表大会通过的地方性法规经省人民代表大会常务委员会批准后", .positive, "，以市人民代表大会常务委员会公告予以公布"⟩
theorem rule_cad2e06e1f75_60 (e : Evidence) :
    review check_cad2e06e1f75_60 e = .inOrder ↔ e.scope check_cad2e06e1f75_60.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_cad2e06e1f75_60.before = .yes ∧ requiredOutcome check_cad2e06e1f75_60 e = .yes ∧
      e.secondRecorded check_cad2e06e1f75_60.next = .yes ∧ ∃ i j, e.position check_cad2e06e1f75_60.before = some i ∧
        e.position check_cad2e06e1f75_60.next = some j ∧ i < j :=
  order_iff check_cad2e06e1f75_60 e
example : tests check_cad2e06e1f75_60 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
