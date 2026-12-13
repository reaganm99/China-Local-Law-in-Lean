import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十一条（节选）　实行政府定价、政府指导价停车收费标准由市、县（区）价格行政主管部门会同城市管理行政主管部门，根据不同区域、不同时段，按照差别化收费的原则制定，报本级人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_75c11ec3df8f_31 : Rule :=
  ⟨"实行政府定价、政府指导价停车收费标准由市、县（区）价格行政主管部门会同城市管理行政主管部门，根据不同区域、不同时段，按照差别化收费的原则制定，报本级人民政府批准后", .positive, "实施"⟩
theorem rule_75c11ec3df8f_31 (e : Evidence) :
    review check_75c11ec3df8f_31 e = .inOrder ↔ e.scope check_75c11ec3df8f_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_75c11ec3df8f_31.before = .yes ∧ requiredOutcome check_75c11ec3df8f_31 e = .yes ∧
      e.secondRecorded check_75c11ec3df8f_31.next = .yes ∧ ∃ i j, e.position check_75c11ec3df8f_31.before = some i ∧
        e.position check_75c11ec3df8f_31.next = some j ∧ i < j :=
  order_iff check_75c11ec3df8f_31 e
example : tests check_75c11ec3df8f_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
