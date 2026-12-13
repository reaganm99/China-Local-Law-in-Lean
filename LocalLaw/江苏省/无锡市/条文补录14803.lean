import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十四条（节选）　涉嫌犯罪事实未经核实的，不得泄露。
条件与规范方向核对
-/
def check_814abf84965b_24 : Rule :=
  ⟨"涉嫌犯罪事实未经核实", .condition, "", .ban, "泄露"⟩
theorem rule_814abf84965b_24 (e : Evidence) :
    (review check_814abf84965b_24 e = .missing ∨ review check_814abf84965b_24 e = .prohibited) ↔
    conflict check_814abf84965b_24 e := conflict_iff check_814abf84965b_24 e
example : tests check_814abf84965b_24 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
