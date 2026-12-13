import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十八条（节选）　禁止破坏其植被和地貌，不得改变其用途。
禁令和禁令分句分别核对
-/
def check_d27e3fa95473_18 : Rule :=
  ⟨⟨"", .ban, "破坏其植被和地貌"⟩, ⟨"", .ban, "改变其用途"⟩⟩
theorem rule_d27e3fa95473_18 (a b : Evidence) :
    verified check_d27e3fa95473_18.first a (review check_d27e3fa95473_18 a b).1 ∧
    verified check_d27e3fa95473_18.second b (review check_d27e3fa95473_18 a b).2 :=
  verified_pair check_d27e3fa95473_18 a b
example : tests check_d27e3fa95473_18 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十三条（节选）　对生活不能自理的老年人，赡养人应当履行照料责任；不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料，并提供所需费用。
义务和选项分句分别核对
-/
def check_74d5716a033c_13 : Rule :=
  ⟨⟨"对生活不能自理的老年人，赡养人", .duty, "履行照料责任"⟩, ⟨"不能亲自照料的，", .option, "按照老年人的意愿委托他人或者养老机构等照料，并提供所需费用"⟩⟩
theorem rule_74d5716a033c_13 (a b : Evidence) :
    verified check_74d5716a033c_13.first a (review check_74d5716a033c_13 a b).1 ∧
    verified check_74d5716a033c_13.second b (review check_74d5716a033c_13 a b).2 :=
  verified_pair check_74d5716a033c_13 a b
example : tests check_74d5716a033c_13 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
