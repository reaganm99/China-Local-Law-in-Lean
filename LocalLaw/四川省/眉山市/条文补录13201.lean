import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三十八条（节选）　有关行政机关、三苏遗址遗迹保护管理机构及其工作人员，违反本条例规定滥用职权、玩忽职守、徇私舞弊的，由监察机关或者有管理权限的部门对负有责任的主管人员和其他直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_75ab04cb9e41_38 : Rule :=
  ⟨"有关行政机关、三苏遗址遗迹保护管理机构及其工作人员，违反本条例规定滥用职权、玩忽职守、徇私舞弊的", "由监察机关或者有管理权限的部门对负有责任的主管人员和其他直接责任人员依法给予处理", .assignment⟩
theorem rule_75ab04cb9e41_38 (e : Evidence) :
    applyRule check_75ab04cb9e41_38 e = result check_75ab04cb9e41_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75ab04cb9e41_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75ab04cb9e41_38.response = .yes :=
  triggered_iff check_75ab04cb9e41_38 e
example : tests check_75ab04cb9e41_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六十九条（节选）　公职人员在农村人居环境治理工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的，由有权机关对负有责任的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_e94d9ca5beb4_69 : Rule :=
  ⟨"公职人员在农村人居环境治理工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的", "由有权机关对负有责任的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_e94d9ca5beb4_69 (e : Evidence) :
    applyRule check_e94d9ca5beb4_69 e = result check_e94d9ca5beb4_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e94d9ca5beb4_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e94d9ca5beb4_69.response = .yes :=
  triggered_iff check_e94d9ca5beb4_69 e
example : tests check_e94d9ca5beb4_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
