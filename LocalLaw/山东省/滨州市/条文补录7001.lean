import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十一条（节选）　以拍卖、招标等方式依法处置不动产的，负责处置的机构应当事先向城乡规划主管部门核实标的物所附着地块的相关规划要求。
条件与规范方向核对
-/
def check_0c9ba6bfcf7f_21 : Rule :=
  ⟨"以拍卖、招标等方式依法处置不动产", .condition, "负责处置的机构", .duty, "事先向城乡规划主管部门核实标的物所附着地块的相关规划要求"⟩
theorem rule_0c9ba6bfcf7f_21 (e : Evidence) :
    (review check_0c9ba6bfcf7f_21 e = .missing ∨ review check_0c9ba6bfcf7f_21 e = .prohibited) ↔
    conflict check_0c9ba6bfcf7f_21 e := conflict_iff check_0c9ba6bfcf7f_21 e
example : tests check_0c9ba6bfcf7f_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
