import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十三条（节选）　焦溪古镇保护范围临近的自然山体应当严格保护，禁止开山采石、毁坏绿化。
义务和禁令分句分别核对
-/
def check_26eddc1a7457_13 : Rule :=
  ⟨⟨"焦溪古镇保护范围临近的自然山体", .duty, "严格保护"⟩, ⟨"", .ban, "开山采石、毁坏绿化"⟩⟩
theorem rule_26eddc1a7457_13 (a b : Evidence) :
    verified check_26eddc1a7457_13.first a (review check_26eddc1a7457_13 a b).1 ∧
    verified check_26eddc1a7457_13.second b (review check_26eddc1a7457_13 a b).2 :=
  verified_pair check_26eddc1a7457_13 a b
example : tests check_26eddc1a7457_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
