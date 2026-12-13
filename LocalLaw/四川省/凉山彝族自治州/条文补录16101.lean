import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十一条（节选）　住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门查处违反本条例的行为，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的，相关部门、机构应当予以协助。
分句明示条件·完整前件与应办分支
-/
def check_5fbb5c80a713_51 : Rule :=
  ⟨"住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门查处违反本条例的行为，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的", "相关部门、机构应当予以协助", .duty⟩
theorem rule_5fbb5c80a713_51 (e : Evidence) :
    applyRule check_5fbb5c80a713_51 e = result check_5fbb5c80a713_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fbb5c80a713_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fbb5c80a713_51.response = .yes :=
  triggered_iff check_5fbb5c80a713_51 e
example : tests check_5fbb5c80a713_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
