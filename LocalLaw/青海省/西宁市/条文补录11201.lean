import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案经有关专门委员会审议后，向主席团提出审议意见，并印发会议。
前一环节结束后的事项时序
-/
def check_7e740532c39c_17 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经有关专门委员会审议后", .done, "，向主席团提出审议意见，并印发会议"⟩
theorem rule_7e740532c39c_17 (e : Evidence) :
    review check_7e740532c39c_17 e = .inOrder ↔ e.scope check_7e740532c39c_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7e740532c39c_17.before = .yes ∧ requiredOutcome check_7e740532c39c_17 e = .yes ∧
      e.secondRecorded check_7e740532c39c_17.next = .yes ∧ ∃ i j, e.position check_7e740532c39c_17.before = some i ∧
        e.position check_7e740532c39c_17.next = some j ∧ i < j :=
  order_iff check_7e740532c39c_17 e
example : tests check_7e740532c39c_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第九条（节选）　西宁经济技术开发区管委会依据城市总体规划负责编制园区总体规划，经市自然资源规划主管部门审核后，报市人民政府审批。
前一环节结束后的事项时序
-/
def check_162beafa22b5_9 : Rule :=
  ⟨"西宁经济技术开发区管委会依据城市总体规划负责编制园区总体规划，经市自然资源规划主管部门审核后", .done, "，报市人民政府审批"⟩
theorem rule_162beafa22b5_9 (e : Evidence) :
    review check_162beafa22b5_9 e = .inOrder ↔ e.scope check_162beafa22b5_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_162beafa22b5_9.before = .yes ∧ requiredOutcome check_162beafa22b5_9 e = .yes ∧
      e.secondRecorded check_162beafa22b5_9.next = .yes ∧ ∃ i j, e.position check_162beafa22b5_9.before = some i ∧
        e.position check_162beafa22b5_9.next = some j ∧ i < j :=
  order_iff check_162beafa22b5_9 e
example : tests check_162beafa22b5_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十八条（节选）　依法批准的建设项目需要占用墓地的，建设项目批准后，在开工前三十日由县级以上人民政府对需要迁移的坟墓向社会公告限期迁移。
经准许或通过后的事项时序
-/
def check_907ec1880fad_28 : Rule :=
  ⟨"依法批准的建设项目需要占用墓地的，建设项目批准后", .positive, "，在开工前三十日由县级以上人民政府对需要迁移的坟墓向社会公告限期迁移"⟩
theorem rule_907ec1880fad_28 (e : Evidence) :
    review check_907ec1880fad_28 e = .inOrder ↔ e.scope check_907ec1880fad_28.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_907ec1880fad_28.before = .yes ∧ requiredOutcome check_907ec1880fad_28 e = .yes ∧
      e.secondRecorded check_907ec1880fad_28.next = .yes ∧ ∃ i j, e.position check_907ec1880fad_28.before = some i ∧
        e.position check_907ec1880fad_28.next = some j ∧ i < j :=
  order_iff check_907ec1880fad_28 e
example : tests check_907ec1880fad_28 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
