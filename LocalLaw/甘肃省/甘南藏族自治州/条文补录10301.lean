import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十八条（节选）　对涉及自治州立法权限范围内的重要法规草案，可以由自治州人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草；对个别综合性、全局性、专业性较强的法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
选项和选项分句分别核对
-/
def check_e170ceb835b4_18 : Rule :=
  ⟨⟨"对涉及自治州立法权限范围内的重要法规草案，", .option, "由自治州人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草"⟩, ⟨"对个别综合性、全局性、专业性较强的法规草案，", .option, "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草"⟩⟩
theorem rule_e170ceb835b4_18 (a b : Evidence) :
    verified check_e170ceb835b4_18.first a (review check_e170ceb835b4_18 a b).1 ∧
    verified check_e170ceb835b4_18.second b (review check_e170ceb835b4_18 a b).2 :=
  verified_pair check_e170ceb835b4_18 a b
example : tests check_e170ceb835b4_18 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
