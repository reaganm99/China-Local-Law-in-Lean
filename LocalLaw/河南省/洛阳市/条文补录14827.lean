import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第十九条（节选）　矿山企业和个体采矿在采矿终止时，必须按照国家有关规定及时闭坑，在闭坑前向原颁发采矿许可证的机关或其委托机关提交闭坑报告，由地质矿产行政主管部门会同有关部门对储量消耗、回填复垦、植树种草等验收合格后，方可办理闭坑手续。
经准许或通过后的事项时序
-/
def check_5a6081d19124_19 : Rule :=
  ⟨"矿山企业和个体采矿在采矿终止时，必须按照国家有关规定及时闭坑，在闭坑前向原颁发采矿许可证的机关或其委托机关提交闭坑报告，由地质矿产行政主管部门会同有关部门对储量消耗、回填复垦、植树种草等验收合格后", .positive, "，方可办理闭坑手续"⟩
theorem rule_5a6081d19124_19 (e : Evidence) :
    review check_5a6081d19124_19 e = .inOrder ↔ e.scope check_5a6081d19124_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5a6081d19124_19.before = .yes ∧ requiredOutcome check_5a6081d19124_19 e = .yes ∧
      e.secondRecorded check_5a6081d19124_19.next = .yes ∧ ∃ i j, e.position check_5a6081d19124_19.before = some i ∧
        e.position check_5a6081d19124_19.next = some j ∧ i < j :=
  order_iff check_5a6081d19124_19 e
set_option maxRecDepth 4096 in
example : tests check_5a6081d19124_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
