import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十三条（节选）　未按时提请审议的，提案人应当向主任会议作出说明。
条件与规范方向核对
-/
def check_d7c735d0cee7_13 : Rule :=
  ⟨"未按时提请审议", .condition, "提案人", .duty, "向主任会议作出说明"⟩
theorem rule_d7c735d0cee7_13 (e : Evidence) :
    (review check_d7c735d0cee7_13 e = .missing ∨ review check_d7c735d0cee7_13 e = .prohibited) ↔
    conflict check_d7c735d0cee7_13 e := conflict_iff check_d7c735d0cee7_13 e
example : tests check_d7c735d0cee7_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十八条（节选）　市人民政府拟提出的地方性法规案，存在主管部门之间职责不清，或者意见分歧较大等问题的，市人民政府应当负责协调，形成统一意见或者作出决定后再依法提出。
条件与规范方向核对
-/
def check_d7c735d0cee7_18 : Rule :=
  ⟨"市人民政府拟提出的地方性法规案，存在主管部门之间职责不清，或者意见分歧较大等问题", .condition, "市人民政府", .duty, "负责协调，形成统一意见或者作出决定后再依法提出"⟩
theorem rule_d7c735d0cee7_18 (e : Evidence) :
    (review check_d7c735d0cee7_18 e = .missing ∨ review check_d7c735d0cee7_18 e = .prohibited) ↔
    conflict check_d7c735d0cee7_18 e := conflict_iff check_d7c735d0cee7_18 e
example : tests check_d7c735d0cee7_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十八条（节选）　违反本条例规定，破坏茶马古道文化遗产，损害国家利益或者社会公共利益的，人民检察院可以依法提起公益诉讼。
条件与规范方向核对
-/
def check_a6f9c0e63912_18 : Rule :=
  ⟨"违反本条例规定，破坏茶马古道文化遗产，损害国家利益或者社会公共利益", .condition, "人民检察院", .option, "依法提起公益诉讼"⟩
theorem rule_a6f9c0e63912_18 (e : Evidence) :
    (review check_a6f9c0e63912_18 e = .missing ∨ review check_a6f9c0e63912_18 e = .prohibited) ↔
    conflict check_a6f9c0e63912_18 e := conflict_iff check_a6f9c0e63912_18 e
example : tests check_a6f9c0e63912_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
