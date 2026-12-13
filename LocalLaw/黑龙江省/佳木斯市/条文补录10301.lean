import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十九条（节选）　修缮人依法对不可移动红色文化资源进行修缮，应当遵循不改变原状的原则，市、县（市、区）人民政府相应红色文化资源管理部门应当加强对修缮活动的指导和监督。
义务和义务分句分别核对
-/
def check_1215724c5a0a_19 : Rule :=
  ⟨⟨"修缮人依法对不可移动红色文化资源进行修缮，", .duty, "遵循不改变原状的原则"⟩, ⟨"市、县（市、区）人民政府相应红色文化资源管理部门", .duty, "加强对修缮活动的指导和监督"⟩⟩
theorem rule_1215724c5a0a_19 (a b : Evidence) :
    verified check_1215724c5a0a_19.first a (review check_1215724c5a0a_19 a b).1 ∧
    verified check_1215724c5a0a_19.second b (review check_1215724c5a0a_19 a b).2 :=
  verified_pair check_1215724c5a0a_19 a b
example : tests check_1215724c5a0a_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
