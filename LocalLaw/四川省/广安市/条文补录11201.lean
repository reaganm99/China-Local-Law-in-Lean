import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十二条（节选）　因红色资源损毁灭失以及按照法律、法规和省有关规定需要退出红色资源名录的，经市、县（市、区）人民政府红色资源主管部门调查核实，拟定意见提交同级红色资源保护传承联席会议审议，依照规定由同级人民政府核定后退出红色资源名录，并向社会公布。
前一环节结束后的事项时序
-/
def check_f9e301db3516_12 : Rule :=
  ⟨"因红色资源损毁灭失以及按照法律、法规和省有关规定需要退出红色资源名录的，经市、县（市、区）人民政府红色资源主管部门调查核实，拟定意见提交同级红色资源保护传承联席会议审议，依照规定由同级人民政府核定后", .done, "退出红色资源名录，并向社会公布"⟩
theorem rule_f9e301db3516_12 (e : Evidence) :
    review check_f9e301db3516_12 e = .inOrder ↔ e.scope check_f9e301db3516_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f9e301db3516_12.before = .yes ∧ requiredOutcome check_f9e301db3516_12 e = .yes ∧
      e.secondRecorded check_f9e301db3516_12.next = .yes ∧ ∃ i j, e.position check_f9e301db3516_12.before = some i ∧
        e.position check_f9e301db3516_12.next = some j ∧ i < j :=
  order_iff check_f9e301db3516_12 e
set_option maxRecDepth 4096 in
example : tests check_f9e301db3516_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
