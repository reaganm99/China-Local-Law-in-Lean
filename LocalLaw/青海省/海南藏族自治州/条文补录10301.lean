import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十七条（节选）　自治州、县人民政府对禁止生产、销售、使用不可降解塑料制品工作中做出突出成绩的单位和个人，应当依据有关规定给予表彰、奖励。
禁令和义务分句分别核对
-/
def check_91f41f89ee51_27 : Rule :=
  ⟨⟨"自治州、县人民政府对", .ban, "生产、销售、使用不可降解塑料制品工作中做出突出成绩的单位和个人"⟩, ⟨"", .duty, "依据有关规定给予表彰、奖励"⟩⟩
theorem rule_91f41f89ee51_27 (a b : Evidence) :
    verified check_91f41f89ee51_27.first a (review check_91f41f89ee51_27 a b).1 ∧
    verified check_91f41f89ee51_27.second b (review check_91f41f89ee51_27 a b).2 :=
  verified_pair check_91f41f89ee51_27 a b
example : tests check_91f41f89ee51_27 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
