import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十一条（节选）　用人单位应当按照劳动合同的约定和国家有关规定，按时足额向劳动者支付工资，不得以实物代替货币支付。
义务和禁令分句分别核对
-/
def check_7eb5d47f2ead_21 : Rule :=
  ⟨⟨"用人单位", .duty, "按照劳动合同的约定和国家有关规定，按时足额向劳动者支付工资"⟩, ⟨"", .ban, "以实物代替货币支付"⟩⟩
theorem rule_7eb5d47f2ead_21 (a b : Evidence) :
    verified check_7eb5d47f2ead_21.first a (review check_7eb5d47f2ead_21 a b).1 ∧
    verified check_7eb5d47f2ead_21.second b (review check_7eb5d47f2ead_21 a b).2 :=
  verified_pair check_7eb5d47f2ead_21 a b
example : tests check_7eb5d47f2ead_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
