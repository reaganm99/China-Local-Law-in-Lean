import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十八条（节选）　列席会议人员因病或者其他原因不能列席会议的，会前应当向自治州人民代表大会常务委员会办事机构办理书面请假手续；
条件与规范方向核对
-/
def check_e565cc57b887_18 : Rule :=
  ⟨"列席会议人员因病或者其他原因不能列席会议", .condition, "会前", .duty, "向自治州人民代表大会常务委员会办事机构办理书面请假手续"⟩
theorem rule_e565cc57b887_18 (e : Evidence) :
    (review check_e565cc57b887_18 e = .missing ∨ review check_e565cc57b887_18 e = .prohibited) ↔
    conflict check_e565cc57b887_18 e := conflict_iff check_e565cc57b887_18 e
example : tests check_e565cc57b887_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
