import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十六条（节选）　确因历史文化街区的保护需要，无法按照标准和规范设置的，由市应急管理部门会同市住房和城乡建设主管部门、市自然资源和规划部门、区人民政府、消防救援机构制定消防安全保障方案，并指导相关单位采取补救措施。
分句明示条件·完整前件与指定办理分支
-/
def check_fdace2a45291_36 : Rule :=
  ⟨"确因历史文化街区的保护需要，无法按照标准和规范设置的", "由市应急管理部门会同市住房和城乡建设主管部门、市自然资源和规划部门、区人民政府、消防救援机构制定消防安全保障方案，并指导相关单位采取补救措施", .assignment⟩
theorem rule_fdace2a45291_36 (e : Evidence) :
    applyRule check_fdace2a45291_36 e = result check_fdace2a45291_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fdace2a45291_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fdace2a45291_36.response = .yes :=
  triggered_iff check_fdace2a45291_36 e
example : tests check_fdace2a45291_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二条（节选）　本条例未作规定的，适用有关法律、法规的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_222aa06450e5_2 : Rule :=
  ⟨"本条例未作规定的", "适用有关法律、法规的规定", .referral⟩
theorem rule_222aa06450e5_2 (e : Evidence) :
    applyRule check_222aa06450e5_2 e = result check_222aa06450e5_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_222aa06450e5_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_222aa06450e5_2.response = .yes :=
  triggered_iff check_222aa06450e5_2 e
example : tests check_222aa06450e5_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
