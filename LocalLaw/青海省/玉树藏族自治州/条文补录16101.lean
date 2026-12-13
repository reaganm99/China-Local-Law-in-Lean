import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十六条（节选）　违反本条例规定，县（市）人民政府因保护不力使已批准公布的传统村落被列入濒危名单并给予警示的，由州人民政府通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_2523b0ec3d4b_46 : Rule :=
  ⟨"违反本条例规定，县（市）人民政府因保护不力使已批准公布的传统村落被列入濒危名单并给予警示的", "由州人民政府通报批评", .assignment⟩
theorem rule_2523b0ec3d4b_46 (e : Evidence) :
    applyRule check_2523b0ec3d4b_46 e = result check_2523b0ec3d4b_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2523b0ec3d4b_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2523b0ec3d4b_46.response = .yes :=
  triggered_iff check_2523b0ec3d4b_46 e
example : tests check_2523b0ec3d4b_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十二条（节选）　违反本条例规定，以收藏等名义藏匿或者非法侵占国有石刻文物，尚不构成犯罪的，由县（市）人民政府文化主管部门会同公安机关给予批评教育并追缴石刻文物；
分句明示条件·完整前件与指定办理分支
-/
def check_1d3a9db63382_22 : Rule :=
  ⟨"违反本条例规定，以收藏等名义藏匿或者非法侵占国有石刻文物，尚不构成犯罪的", "由县（市）人民政府文化主管部门会同公安机关给予批评教育并追缴石刻文物", .assignment⟩
theorem rule_1d3a9db63382_22 (e : Evidence) :
    applyRule check_1d3a9db63382_22 e = result check_1d3a9db63382_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3a9db63382_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3a9db63382_22.response = .yes :=
  triggered_iff check_1d3a9db63382_22 e
example : tests check_1d3a9db63382_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
