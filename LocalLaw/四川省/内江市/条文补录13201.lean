import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第三十二条（节选）　城市市容和环境卫生相关职能部门工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人依法给予处理。
完整前件与指定办理分支
-/
def check_3a2a65458642_32 : Rule :=
  ⟨"城市市容和环境卫生相关职能部门工作人员玩忽职守、滥用职权、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人依法给予处理", .assignment⟩
theorem rule_3a2a65458642_32 (e : Evidence) :
    applyRule check_3a2a65458642_32 e = result check_3a2a65458642_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a2a65458642_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a2a65458642_32.response = .yes :=
  triggered_iff check_3a2a65458642_32 e
example : tests check_3a2a65458642_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第三十条（节选）　市人民政府授权内江经济技术开发区管理委员会、内江高新技术产业园区管理委员会在辖区内行使违法建设治理权的，按授权决定执行。
完整前件与适用依据分支
-/
def check_ba3efecb2ba9_30 : Rule :=
  ⟨"市人民政府授权内江经济技术开发区管理委员会、内江高新技术产业园区管理委员会在辖区内行使违法建设治理权的", "按授权决定执行", .referral⟩
theorem rule_ba3efecb2ba9_30 (e : Evidence) :
    applyRule check_ba3efecb2ba9_30 e = result check_ba3efecb2ba9_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba3efecb2ba9_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba3efecb2ba9_30.response = .yes :=
  triggered_iff check_ba3efecb2ba9_30 e
example : tests check_ba3efecb2ba9_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
