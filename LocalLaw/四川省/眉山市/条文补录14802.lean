import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十五条（节选）　镇、乡人民政府作出责令停止建设、限期改正的决定后，当事人逾期不改正的，镇、乡人民政府可以依法组织拆除。
条件与规范方向核对
-/
def check_adfa622165bf_65 : Rule :=
  ⟨"镇、乡人民政府作出责令停止建设、限期改正的决定后，当事人逾期不改正", .condition, "镇、乡人民政府", .option, "依法组织拆除"⟩
theorem rule_adfa622165bf_65 (e : Evidence) :
    (review check_adfa622165bf_65 e = .missing ∨ review check_adfa622165bf_65 e = .prohibited) ↔
    conflict check_adfa622165bf_65 e := conflict_iff check_adfa622165bf_65 e
example : tests check_adfa622165bf_65 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
