import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十四条（节选）　有关部门开展数据安全监督检查，应当合理确定检查频次和检查方式，不得重复检查、多头检查。
义务和禁令分句分别核对
-/
def check_6bd4072b5580_34 : Rule :=
  ⟨⟨"有关部门开展数据安全监督检查，", .duty, "合理确定检查频次和检查方式"⟩, ⟨"", .ban, "重复检查、多头检查"⟩⟩
theorem rule_6bd4072b5580_34 (a b : Evidence) :
    verified check_6bd4072b5580_34.first a (review check_6bd4072b5580_34 a b).1 ∧
    verified check_6bd4072b5580_34.second b (review check_6bd4072b5580_34 a b).2 :=
  verified_pair check_6bd4072b5580_34 a b
example : tests check_6bd4072b5580_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
