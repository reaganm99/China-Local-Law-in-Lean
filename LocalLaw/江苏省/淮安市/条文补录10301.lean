import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十五条（节选）　征收不动产可能涉及文物的，征收实施部门应当事先书面告知同级文物行政部门，文物行政部门应当及时提出书面答复意见。
义务和义务分句分别核对
-/
def check_0cf3cf18efbb_25 : Rule :=
  ⟨⟨"征收不动产可能涉及文物的，征收实施部门", .duty, "事先书面告知同级文物行政部门"⟩, ⟨"文物行政部门", .duty, "及时提出书面答复意见"⟩⟩
theorem rule_0cf3cf18efbb_25 (a b : Evidence) :
    verified check_0cf3cf18efbb_25.first a (review check_0cf3cf18efbb_25 a b).1 ∧
    verified check_0cf3cf18efbb_25.second b (review check_0cf3cf18efbb_25 a b).2 :=
  verified_pair check_0cf3cf18efbb_25 a b
example : tests check_0cf3cf18efbb_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
