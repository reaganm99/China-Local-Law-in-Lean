import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十四条（节选）　在锦江流域取用地表水和地下水的单位或者个人应当在取水口安装取水计量设施，年度取水总量超过取水许可量时，水行政主管部门应当责令停止取水。
按条内指引核对完整前件与应办分支
-/
def check_93fc3bbf704f_14 : Rule :=
  ⟨"在锦江流域取用地表水和地下水的单位或者个人应当在取水口安装取水计量设施，年度取水总量超过取水许可量时", "水行政主管部门应当责令停止取水", .duty⟩
theorem rule_93fc3bbf704f_14 (e : Evidence) :
    applyRule check_93fc3bbf704f_14 e = result check_93fc3bbf704f_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_93fc3bbf704f_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_93fc3bbf704f_14.response = .yes :=
  triggered_iff check_93fc3bbf704f_14 e
example : tests check_93fc3bbf704f_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
