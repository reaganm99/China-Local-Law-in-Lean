import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十七条（节选）　（二）按照标准分类收集生活垃圾并分类运输至规定的处理场所，不得将已经分类交付的生活垃圾混合收集、运输，不得随意倾倒。
禁令和禁令分句分别核对
-/
def check_4bf8addc7eae_27 : Rule :=
  ⟨⟨"（二）按照标准分类收集生活垃圾并分类运输至规定的处理场所，", .ban, "将已经分类交付的生活垃圾混合收集、运输"⟩, ⟨"", .ban, "随意倾倒"⟩⟩
theorem rule_4bf8addc7eae_27 (a b : Evidence) :
    verified check_4bf8addc7eae_27.first a (review check_4bf8addc7eae_27 a b).1 ∧
    verified check_4bf8addc7eae_27.second b (review check_4bf8addc7eae_27 a b).2 :=
  verified_pair check_4bf8addc7eae_27 a b
example : tests check_4bf8addc7eae_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
