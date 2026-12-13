import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十四条（节选）　龙虎山和龟峰风景名胜区的地貌景观和自然环境，应当根据可持续发展的原则，严格保护，不得破坏或者随意改变。
义务和禁令分句分别核对
-/
def check_f49e4e0b1b01_14 : Rule :=
  ⟨⟨"龙虎山和龟峰风景名胜区的地貌景观和自然环境，", .duty, "根据可持续发展的原则，严格保护"⟩, ⟨"", .ban, "破坏或者随意改变"⟩⟩
theorem rule_f49e4e0b1b01_14 (a b : Evidence) :
    verified check_f49e4e0b1b01_14.first a (review check_f49e4e0b1b01_14 a b).1 ∧
    verified check_f49e4e0b1b01_14.second b (review check_f49e4e0b1b01_14 a b).2 :=
  verified_pair check_f49e4e0b1b01_14 a b
example : tests check_f49e4e0b1b01_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
