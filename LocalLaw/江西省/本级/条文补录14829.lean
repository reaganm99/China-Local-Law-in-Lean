import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第二十三条（节选）　鉴定机构、鉴定人不得编造、传播虚假信息或者误导性信息，损害其他鉴定机构、鉴定人信誉、声誉，不得对自身进行虚假或者引人误解的宣传，以及采用财物或者其他手段进行贿赂等不正当竞争手段招揽业务。
禁令和禁令分句分别核对
-/
def check_f31bf9506cb9_23 : Rule :=
  ⟨⟨"鉴定机构、鉴定人", .ban, "编造、传播虚假信息或者误导性信息，损害其他鉴定机构、鉴定人信誉、声誉"⟩, ⟨"", .ban, "对自身进行虚假或者引人误解的宣传，以及采用财物或者其他手段进行贿赂等不正当竞争手段招揽业务"⟩⟩
theorem rule_f31bf9506cb9_23 (a b : Evidence) :
    verified check_f31bf9506cb9_23.first a (review check_f31bf9506cb9_23 a b).1 ∧
    verified check_f31bf9506cb9_23.second b (review check_f31bf9506cb9_23 a b).2 :=
  verified_pair check_f31bf9506cb9_23 a b
example : tests check_f31bf9506cb9_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
