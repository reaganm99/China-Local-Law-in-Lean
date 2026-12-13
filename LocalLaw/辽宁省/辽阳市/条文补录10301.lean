import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十五条（节选）　对市场机制能够调节、企业能够自主管理并可以通过事中事后监管达到原设定涉企证照事项目的的各类证照，应当按照规定逐步取消或者改为备案管理。
选项和义务分句分别核对
-/
def check_f0533ce8fba7_15 : Rule :=
  ⟨⟨"对市场机制能够调节、企业能够自主管理并", .option, "通过事中事后监管达到原设定涉企证照事项目的的各类证照"⟩, ⟨"", .duty, "按照规定逐步取消或者改为备案管理"⟩⟩
theorem rule_f0533ce8fba7_15 (a b : Evidence) :
    verified check_f0533ce8fba7_15.first a (review check_f0533ce8fba7_15 a b).1 ∧
    verified check_f0533ce8fba7_15.second b (review check_f0533ce8fba7_15 a b).2 :=
  verified_pair check_f0533ce8fba7_15 a b
example : tests check_f0533ce8fba7_15 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十条（节选）　市、县（市）人民代表大会常务委员会或者镇（乡）人民代表大会应当通过执法检查、听取专项工作报告等形式对城乡规划的实施情况进行监督，必要时可以作出决议或者决定。
义务和选项分句分别核对
-/
def check_bfe44ea86808_50 : Rule :=
  ⟨⟨"市、县（市）人民代表大会常务委员会或者镇（乡）人民代表大会", .duty, "通过执法检查、听取专项工作报告等形式对城乡规划的实施情况进行监督"⟩, ⟨"必要时", .option, "作出决议或者决定"⟩⟩
theorem rule_bfe44ea86808_50 (a b : Evidence) :
    verified check_bfe44ea86808_50.first a (review check_bfe44ea86808_50 a b).1 ∧
    verified check_bfe44ea86808_50.second b (review check_bfe44ea86808_50 a b).2 :=
  verified_pair check_bfe44ea86808_50 a b
example : tests check_bfe44ea86808_50 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
