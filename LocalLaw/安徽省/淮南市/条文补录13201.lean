import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第二十七条（节选）　公共资源交易项目竞争主体、中介机构及其从业人员失信的，由公共资源交易监督管理机构计入不良信用档案。
完整前件与指定办理分支
-/
def check_ce3e65f7da7d_27 : Rule :=
  ⟨"公共资源交易项目竞争主体、中介机构及其从业人员失信的", "由公共资源交易监督管理机构计入不良信用档案", .assignment⟩
theorem rule_ce3e65f7da7d_27 (e : Evidence) :
    applyRule check_ce3e65f7da7d_27 e = result check_ce3e65f7da7d_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce3e65f7da7d_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce3e65f7da7d_27.response = .yes :=
  triggered_iff check_ce3e65f7da7d_27 e
example : tests check_ce3e65f7da7d_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第二条（节选）　文物保护法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_946d9b13395d_2 : Rule :=
  ⟨"文物保护法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_946d9b13395d_2 (e : Evidence) :
    applyRule check_946d9b13395d_2 e = result check_946d9b13395d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_946d9b13395d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_946d9b13395d_2.response = .yes :=
  triggered_iff check_946d9b13395d_2 e
example : tests check_946d9b13395d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五十一条（节选）　因产权所有人、管理人管护不善造成市政设施损坏的，由所在单位或者其上级主管部门对责任人员给予处分。
完整前件与指定办理分支
-/
def check_060a05c4725d_51 : Rule :=
  ⟨"因产权所有人、管理人管护不善造成市政设施损坏的", "由所在单位或者其上级主管部门对责任人员给予处分", .assignment⟩
theorem rule_060a05c4725d_51 (e : Evidence) :
    applyRule check_060a05c4725d_51 e = result check_060a05c4725d_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_060a05c4725d_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_060a05c4725d_51.response = .yes :=
  triggered_iff check_060a05c4725d_51 e
example : tests check_060a05c4725d_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
