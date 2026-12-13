import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十七条（节选）　珠海港各港区及规划港区的港界由市规划国土部门根据珠海港港口总体规划和港区规划划定界线报市政府审定并正式对外公布后，由港口主管部门设定界标。
前一环节结束后的事项时序
-/
def check_4ad8bd349c7e_17 : Rule :=
  ⟨"珠海港各港区及规划港区的港界由市规划国土部门根据珠海港港口总体规划和港区规划划定界线报市政府审定并正式对外公布后", .done, "，由港口主管部门设定界标"⟩
theorem rule_4ad8bd349c7e_17 (e : Evidence) :
    review check_4ad8bd349c7e_17 e = .inOrder ↔ e.scope check_4ad8bd349c7e_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4ad8bd349c7e_17.before = .yes ∧ requiredOutcome check_4ad8bd349c7e_17 e = .yes ∧
      e.secondRecorded check_4ad8bd349c7e_17.next = .yes ∧ ∃ i j, e.position check_4ad8bd349c7e_17.before = some i ∧
        e.position check_4ad8bd349c7e_17.next = some j ∧ i < j :=
  order_iff check_4ad8bd349c7e_17 e
example : tests check_4ad8bd349c7e_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十九条（节选）　申请从事港口经营性业务的企业，应当经港口主管部门审核后，按法定程序办理有关手续。
前一环节结束后的事项时序
-/
def check_4ad8bd349c7e_29 : Rule :=
  ⟨"申请从事港口经营性业务的企业，应当经港口主管部门审核后", .done, "，按法定程序办理有关手续"⟩
theorem rule_4ad8bd349c7e_29 (e : Evidence) :
    review check_4ad8bd349c7e_29 e = .inOrder ↔ e.scope check_4ad8bd349c7e_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4ad8bd349c7e_29.before = .yes ∧ requiredOutcome check_4ad8bd349c7e_29 e = .yes ∧
      e.secondRecorded check_4ad8bd349c7e_29.next = .yes ∧ ∃ i j, e.position check_4ad8bd349c7e_29.before = some i ∧
        e.position check_4ad8bd349c7e_29.next = some j ∧ i < j :=
  order_iff check_4ad8bd349c7e_29 e
example : tests check_4ad8bd349c7e_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
