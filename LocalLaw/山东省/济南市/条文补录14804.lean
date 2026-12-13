import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第四十二条（节选）　在城市、县城、镇规划区内确需临时使用建设用地的，应当依法取得城乡规划主管部门核发的临时建设用地规划许可证，并向国土资源主管部门申请办理临时建设用地批准手续。
完整前件与应办分支
-/
def check_e171b07aa5df_42 : Rule :=
  ⟨"在城市、县城、镇规划区内确需临时使用建设用地的", "应当依法取得城乡规划主管部门核发的临时建设用地规划许可证，并向国土资源主管部门申请办理临时建设用地批准手续", .duty⟩
theorem rule_e171b07aa5df_42 (e : Evidence) :
    applyRule check_e171b07aa5df_42 e = result check_e171b07aa5df_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e171b07aa5df_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e171b07aa5df_42.response = .yes :=
  triggered_iff check_e171b07aa5df_42 e
example : tests check_e171b07aa5df_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十条（节选）　获得许可的，由市人民政府发布公告。
完整前件与指定办理分支
-/
def check_ce7f697be9e7_10 : Rule :=
  ⟨"获得许可的", "由市人民政府发布公告", .assignment⟩
theorem rule_ce7f697be9e7_10 (e : Evidence) :
    applyRule check_ce7f697be9e7_10 e = result check_ce7f697be9e7_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce7f697be9e7_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce7f697be9e7_10.response = .yes :=
  triggered_iff check_ce7f697be9e7_10 e
example : tests check_ce7f697be9e7_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
