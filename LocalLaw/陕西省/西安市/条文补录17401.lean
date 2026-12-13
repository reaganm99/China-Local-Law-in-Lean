import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十四条（节选）　造成城乡建设档案破损、褪色或者霉变的，由建设行政管理部门责令限期补救，对直接负责的主管人员和其他直接责任人员给予行政处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9c186aef0df5_44 : Rule :=
  ⟨"造成城乡建设档案破损、褪色或者霉变的", "由建设行政管理部门责令限期补救，对直接负责的主管人员和其他直接责任人员给予行政处分", .assignment⟩
theorem rule_9c186aef0df5_44 (e : Evidence) :
    applyRule check_9c186aef0df5_44 e = result check_9c186aef0df5_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c186aef0df5_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c186aef0df5_44.response = .yes :=
  triggered_iff check_9c186aef0df5_44 e
example : tests check_9c186aef0df5_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十条（节选）　城市规划道路、广场、河道、高压走廊、绿化带等公共用地按照有关规定代征后，交由相关行政管理部门统一管理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c9ea1e6622f2_30 : Rule :=
  ⟨"城市规划道路、广场、河道、高压走廊、绿化带等公共用地按照有关规定代征后", "交由相关行政管理部门统一管理", .assignment⟩
theorem rule_c9ea1e6622f2_30 (e : Evidence) :
    applyRule check_c9ea1e6622f2_30 e = result check_c9ea1e6622f2_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9ea1e6622f2_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9ea1e6622f2_30.response = .yes :=
  triggered_iff check_c9ea1e6622f2_30 e
example : tests check_c9ea1e6622f2_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十条（节选）　造成档案破损、褪色、霉变或者散失的，由市或者区县档案主管部门责令限期补救；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_99e3e5a0c876_40 : Rule :=
  ⟨"造成档案破损、褪色、霉变或者散失的", "由市或者区县档案主管部门责令限期补救", .assignment⟩
theorem rule_99e3e5a0c876_40 (e : Evidence) :
    applyRule check_99e3e5a0c876_40 e = result check_99e3e5a0c876_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e3e5a0c876_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e3e5a0c876_40.response = .yes :=
  triggered_iff check_99e3e5a0c876_40 e
example : tests check_99e3e5a0c876_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
