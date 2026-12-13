import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十三条（节选）　矿产企业应当按照环境影响评价文件、水土保持方案等要求，处置矿渣、废水等污染物，县级人民政府生态环境、水行政、自然资源等有关部门应当依法进行监督。
义务和义务分句分别核对
-/
def check_045539edf29e_33 : Rule :=
  ⟨⟨"矿产企业", .duty, "按照环境影响评价文件、水土保持方案等要求，处置矿渣、废水等污染物"⟩, ⟨"县级人民政府生态环境、水行政、自然资源等有关部门", .duty, "依法进行监督"⟩⟩
theorem rule_045539edf29e_33 (a b : Evidence) :
    verified check_045539edf29e_33.first a (review check_045539edf29e_33 a b).1 ∧
    verified check_045539edf29e_33.second b (review check_045539edf29e_33 a b).2 :=
  verified_pair check_045539edf29e_33 a b
example : tests check_045539edf29e_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
