import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三十六条（节选）　分期建设的建设项目，应当报城乡规划主管部门批准，可以分期核发建设工程规划许可证或者乡村建设规划许可证。
义务和选项分句分别核对
-/
def check_e661935c6fa3_36 : Rule :=
  ⟨⟨"分期建设的建设项目，", .duty, "报城乡规划主管部门批准"⟩, ⟨"", .option, "分期核发建设工程规划许可证或者乡村建设规划许可证"⟩⟩
theorem rule_e661935c6fa3_36 (a b : Evidence) :
    verified check_e661935c6fa3_36.first a (review check_e661935c6fa3_36 a b).1 ∧
    verified check_e661935c6fa3_36.second b (review check_e661935c6fa3_36 a b).2 :=
  verified_pair check_e661935c6fa3_36 a b
example : tests check_e661935c6fa3_36 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
