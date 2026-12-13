import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十二条（节选）　生活垃圾应当分类收集、分类运输，禁止将已分类的生活垃圾混合收集、运输。
义务和禁令分句分别核对
-/
def check_bf401be61809_22 : Rule :=
  ⟨⟨"生活垃圾", .duty, "分类收集、分类运输"⟩, ⟨"", .ban, "将已分类的生活垃圾混合收集、运输"⟩⟩
theorem rule_bf401be61809_22 (a b : Evidence) :
    verified check_bf401be61809_22.first a (review check_bf401be61809_22 a b).1 ∧
    verified check_bf401be61809_22.second b (review check_bf401be61809_22 a b).2 :=
  verified_pair check_bf401be61809_22 a b
example : tests check_bf401be61809_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十三条（节选）　政府投资基金应当提升市场化运作效率与专业化管理水平，可以对创新创业企业和社会出资人给予支持，采取协议转让或者其他符合行业特点和发展规律的方式退出。
义务和选项分句分别核对
-/
def check_89dce6e46fe9_43 : Rule :=
  ⟨⟨"政府投资基金", .duty, "提升市场化运作效率与专业化管理水平"⟩, ⟨"", .option, "对创新创业企业和社会出资人给予支持，采取协议转让或者其他符合行业特点和发展规律的方式退出"⟩⟩
theorem rule_89dce6e46fe9_43 (a b : Evidence) :
    verified check_89dce6e46fe9_43.first a (review check_89dce6e46fe9_43 a b).1 ∧
    verified check_89dce6e46fe9_43.second b (review check_89dce6e46fe9_43 a b).2 :=
  verified_pair check_89dce6e46fe9_43 a b
example : tests check_89dce6e46fe9_43 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
