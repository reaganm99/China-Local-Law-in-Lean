import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十五条（节选）　镇人民政府、街道办事处应当组织和指导村民委员会、居民委员会开展饮用水水源地保护巡查工作，发现问题，应当及时采取措施并向有关主管部门报告。
义务和义务分句分别核对
-/
def check_a51a1a7c7a97_15 : Rule :=
  ⟨⟨"镇人民政府、街道办事处", .duty, "组织和指导村民委员会、居民委员会开展饮用水水源地保护巡查工作，发现问题"⟩, ⟨"", .duty, "及时采取措施并向有关主管部门报告"⟩⟩
theorem rule_a51a1a7c7a97_15 (a b : Evidence) :
    verified check_a51a1a7c7a97_15.first a (review check_a51a1a7c7a97_15 a b).1 ∧
    verified check_a51a1a7c7a97_15.second b (review check_a51a1a7c7a97_15 a b).2 :=
  verified_pair check_a51a1a7c7a97_15 a b
example : tests check_a51a1a7c7a97_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
