import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十九条（节选）　垃圾的投放、收集、贮存、运输、处理等环节应当采取有效措施防止扬散、流失和渗漏，避免造成二次污染，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物。
义务和禁令分句分别核对
-/
def check_1b92b0c33d88_19 : Rule :=
  ⟨⟨"垃圾的投放、收集、贮存、运输、处理等环节", .duty, "采取有效措施防止扬散、流失和渗漏，避免造成二次污染"⟩, ⟨"", .ban, "擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物"⟩⟩
theorem rule_1b92b0c33d88_19 (a b : Evidence) :
    verified check_1b92b0c33d88_19.first a (review check_1b92b0c33d88_19 a b).1 ∧
    verified check_1b92b0c33d88_19.second b (review check_1b92b0c33d88_19 a b).2 :=
  verified_pair check_1b92b0c33d88_19 a b
example : tests check_1b92b0c33d88_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
