import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十三条（节选）　自治州辖区内的行政区划、城乡街道、开发区等地理名称，应当沿用藏族的习惯称谓，使用反映相应历史文化特征的名称，同时使用藏文和国家通用文字，禁止随意更改传统地名。
义务和禁令分句分别核对
-/
def check_13bff76714e9_23 : Rule :=
  ⟨⟨"自治州辖区内的行政区划、城乡街道、开发区等地理名称，", .duty, "沿用藏族的习惯称谓，使用反映相应历史文化特征的名称，同时使用藏文和国家通用文字"⟩, ⟨"", .ban, "随意更改传统地名"⟩⟩
theorem rule_13bff76714e9_23 (a b : Evidence) :
    verified check_13bff76714e9_23.first a (review check_13bff76714e9_23 a b).1 ∧
    verified check_13bff76714e9_23.second b (review check_13bff76714e9_23 a b).2 :=
  verified_pair check_13bff76714e9_23 a b
example : tests check_13bff76714e9_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
