import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第六十条（节选）　审判、检察机关办理环境诉讼案件或者参与处理环境事件，可以向行政机关或者有关单位提出司法建议、检察建议，有关行政机关和单位应当及时回复。
选项和义务分句分别核对
-/
def check_bc8565d3c73d_60 : Rule :=
  ⟨⟨"审判、检察机关办理环境诉讼案件或者参与处理环境事件，", .option, "向行政机关或者有关单位提出司法建议、检察建议"⟩, ⟨"有关行政机关和单位", .duty, "及时回复"⟩⟩
theorem rule_bc8565d3c73d_60 (a b : Evidence) :
    verified check_bc8565d3c73d_60.first a (review check_bc8565d3c73d_60 a b).1 ∧
    verified check_bc8565d3c73d_60.second b (review check_bc8565d3c73d_60 a b).2 :=
  verified_pair check_bc8565d3c73d_60 a b
example : tests check_bc8565d3c73d_60 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十七条（节选）　生活垃圾应当分类收集、分类运输，禁止将已分类的生活垃圾混合收集、运输。
义务和禁令分句分别核对
-/
def check_b347e2929cd9_17 : Rule :=
  ⟨⟨"生活垃圾", .duty, "分类收集、分类运输"⟩, ⟨"", .ban, "将已分类的生活垃圾混合收集、运输"⟩⟩
theorem rule_b347e2929cd9_17 (a b : Evidence) :
    verified check_b347e2929cd9_17.first a (review check_b347e2929cd9_17 a b).1 ∧
    verified check_b347e2929cd9_17.second b (review check_b347e2929cd9_17 a b).2 :=
  verified_pair check_b347e2929cd9_17 a b
example : tests check_b347e2929cd9_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十五条（节选）　一般保护对象修缮、改造工程，应当遵循保持外观风貌的原则，修缮、改造时本溪湖工业遗产群保护管理机构应当给予指导。
义务和义务分句分别核对
-/
def check_316188302870_15 : Rule :=
  ⟨⟨"一般保护对象修缮、改造工程，", .duty, "遵循保持外观风貌的原则"⟩, ⟨"修缮、改造时本溪湖工业遗产群保护管理机构", .duty, "给予指导"⟩⟩
theorem rule_316188302870_15 (a b : Evidence) :
    verified check_316188302870_15.first a (review check_316188302870_15 a b).1 ∧
    verified check_316188302870_15.second b (review check_316188302870_15 a b).2 :=
  verified_pair check_316188302870_15 a b
example : tests check_316188302870_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
