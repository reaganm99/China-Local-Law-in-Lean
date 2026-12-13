import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第十条（节选）　在城市交通枢纽、大型公交场站、客流集散地等可以实现停车换乘公共交通的区域，应当规划建设独立停车场。
选项和义务分句分别核对
-/
def check_cf3157517ad5_10 : Rule :=
  ⟨⟨"在城市交通枢纽、大型公交场站、客流集散地等", .option, "实现停车换乘公共交通的区域"⟩, ⟨"", .duty, "规划建设独立停车场"⟩⟩
theorem rule_cf3157517ad5_10 (a b : Evidence) :
    verified check_cf3157517ad5_10.first a (review check_cf3157517ad5_10 a b).1 ∧
    verified check_cf3157517ad5_10.second b (review check_cf3157517ad5_10 a b).2 :=
  verified_pair check_cf3157517ad5_10 a b
example : tests check_cf3157517ad5_10 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
