import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十四条（节选）　市人民政府应当在市区重点公共区域建设无线网络向居民免费开放，县（市）人民政府应当在城区重点公共区域建设无线网络向居民免费开放。
义务和义务分句分别核对
-/
def check_9749cb09df81_14 : Rule :=
  ⟨⟨"市人民政府", .duty, "在市区重点公共区域建设无线网络向居民免费开放"⟩, ⟨"县（市）人民政府", .duty, "在城区重点公共区域建设无线网络向居民免费开放"⟩⟩
theorem rule_9749cb09df81_14 (a b : Evidence) :
    verified check_9749cb09df81_14.first a (review check_9749cb09df81_14 a b).1 ∧
    verified check_9749cb09df81_14.second b (review check_9749cb09df81_14 a b).2 :=
  verified_pair check_9749cb09df81_14 a b
example : tests check_9749cb09df81_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
