import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十四条（节选）　居民居住区内的锅炉及其配套除尘器的更新应当经环保部门对锅炉除尘方式及除尘效率审查批准后，方可到有关部门办理其他审批手续。
经准许或通过后的事项时序
-/
def check_bc0254bd9d34_14 : Rule :=
  ⟨"居民居住区内的锅炉及其配套除尘器的更新应当经环保部门对锅炉除尘方式及除尘效率审查批准后", .positive, "，方可到有关部门办理其他审批手续"⟩
theorem rule_bc0254bd9d34_14 (e : Evidence) :
    review check_bc0254bd9d34_14 e = .inOrder ↔ e.scope check_bc0254bd9d34_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bc0254bd9d34_14.before = .yes ∧ requiredOutcome check_bc0254bd9d34_14 e = .yes ∧
      e.secondRecorded check_bc0254bd9d34_14.next = .yes ∧ ∃ i j, e.position check_bc0254bd9d34_14.before = some i ∧
        e.position check_bc0254bd9d34_14.next = some j ∧ i < j :=
  order_iff check_bc0254bd9d34_14 e
example : tests check_bc0254bd9d34_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
