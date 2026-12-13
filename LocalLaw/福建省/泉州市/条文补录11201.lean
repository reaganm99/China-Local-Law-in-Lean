import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十四条（节选）　因保护等级、类型发生变化等事由需要对保护名录进行调整的，由市住房和城乡建设主管部门会同文化旅游等相关主管部门提出调整方案，报市人民政府批准后予以调整。
经准许或通过后的事项时序
-/
def check_5233eeaf1b03_14 : Rule :=
  ⟨"因保护等级、类型发生变化等事由需要对保护名录进行调整的，由市住房和城乡建设主管部门会同文化旅游等相关主管部门提出调整方案，报市人民政府批准后", .positive, "予以调整"⟩
theorem rule_5233eeaf1b03_14 (e : Evidence) :
    review check_5233eeaf1b03_14 e = .inOrder ↔ e.scope check_5233eeaf1b03_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5233eeaf1b03_14.before = .yes ∧ requiredOutcome check_5233eeaf1b03_14 e = .yes ∧
      e.secondRecorded check_5233eeaf1b03_14.next = .yes ∧ ∃ i j, e.position check_5233eeaf1b03_14.before = some i ∧
        e.position check_5233eeaf1b03_14.next = some j ∧ i < j :=
  order_iff check_5233eeaf1b03_14 e
example : tests check_5233eeaf1b03_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
