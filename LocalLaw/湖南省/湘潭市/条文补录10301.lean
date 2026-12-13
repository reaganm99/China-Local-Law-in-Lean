import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织开展无烟场所建设，国家机关、企事业单位、社会团体应当积极参与无烟场所建设。
义务和义务分句分别核对
-/
def check_5665a8b31a23_21 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "组织开展无烟场所建设"⟩, ⟨"国家机关、企事业单位、社会团体", .duty, "积极参与无烟场所建设"⟩⟩
theorem rule_5665a8b31a23_21 (a b : Evidence) :
    verified check_5665a8b31a23_21.first a (review check_5665a8b31a23_21 a b).1 ∧
    verified check_5665a8b31a23_21.second b (review check_5665a8b31a23_21 a b).2 :=
  verified_pair check_5665a8b31a23_21 a b
example : tests check_5665a8b31a23_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
