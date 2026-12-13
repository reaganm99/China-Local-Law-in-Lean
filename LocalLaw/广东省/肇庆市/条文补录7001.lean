import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十三条（节选）　遇有交通阻塞时，应当依次等候，不强行变道加塞；
事项发生阶段核对
-/
def check_72aa8655c830_13 : Rule :=
  ⟨"遇有交通阻塞", .during, "", .duty, "依次等候，不强行变道加塞"⟩
theorem rule_72aa8655c830_13 (e : Evidence) :
    (review check_72aa8655c830_13 e = .missing ∨ review check_72aa8655c830_13 e = .prohibited) ↔
    conflict check_72aa8655c830_13 e := conflict_iff check_72aa8655c830_13 e
example : tests check_72aa8655c830_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十七条（节选）　单位或者个人违反本条例规定，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，给他人人身、财产造成损害的，应当依法承担法律责任。
条件与规范方向核对
-/
def check_05738ec084b0_47 : Rule :=
  ⟨"单位或者个人违反本条例规定，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，给他人人身、财产造成损害", .condition, "", .duty, "依法承担法律责任"⟩
theorem rule_05738ec084b0_47 (e : Evidence) :
    (review check_05738ec084b0_47 e = .missing ∨ review check_05738ec084b0_47 e = .prohibited) ↔
    conflict check_05738ec084b0_47 e := conflict_iff check_05738ec084b0_47 e
example : tests check_05738ec084b0_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
