import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第三十九条（节选）　违反本条例第三十六条、第三十七条、第三十八条规定，逾期不履行拆除或者恢复原状义务的，可以依法代为履行，履行费用由责任人承担。
完整前件与可选分支
-/
def check_a7603b28a18e_39 : Rule :=
  ⟨"违反本条例第三十六条、第三十七条、第三十八条规定，逾期不履行拆除或者恢复原状义务的", "可以依法代为履行，履行费用由责任人承担", .option⟩
theorem rule_a7603b28a18e_39 (e : Evidence) :
    applyRule check_a7603b28a18e_39 e = result check_a7603b28a18e_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7603b28a18e_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7603b28a18e_39.response = .yes :=
  triggered_iff check_a7603b28a18e_39 e
example : tests check_a7603b28a18e_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十三条（节选）　对已建成并投入使用的房屋，进行改建、扩建或者改变外立面，需要依法办理规划和施工许可手续的，不适用本条例第十一条、第十二条规定。
完整前件与排除分支
-/
def check_6d2f56e34b06_13 : Rule :=
  ⟨"对已建成并投入使用的房屋，进行改建、扩建或者改变外立面，需要依法办理规划和施工许可手续的", "不适用本条例第十一条、第十二条规定", .exclusion⟩
theorem rule_6d2f56e34b06_13 (e : Evidence) :
    applyRule check_6d2f56e34b06_13 e = result check_6d2f56e34b06_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d2f56e34b06_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d2f56e34b06_13.response = .yes :=
  triggered_iff check_6d2f56e34b06_13 e
example : tests check_6d2f56e34b06_13 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
