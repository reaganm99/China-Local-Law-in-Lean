import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十八条（节选）　列入常务委员会会议审议的地方性法规案，对于法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，并向常务委员会报告；
条件与规范方向核对
-/
def check_8f14e4ea4198_68 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，对于法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程", .condition, "主任会议", .option, "决定终止审议，并向常务委员会报告"⟩
theorem rule_8f14e4ea4198_68 (e : Evidence) :
    (review check_8f14e4ea4198_68 e = .missing ∨ review check_8f14e4ea4198_68 e = .prohibited) ↔
    conflict check_8f14e4ea4198_68 e := conflict_iff check_8f14e4ea4198_68 e
example : tests check_8f14e4ea4198_68 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_80df0ed8ef3c_20 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_80df0ed8ef3c_20 (e : Evidence) :
    (review check_80df0ed8ef3c_20 e = .missing ∨ review check_80df0ed8ef3c_20 e = .prohibited) ↔
    conflict check_80df0ed8ef3c_20 e := conflict_iff check_80df0ed8ef3c_20 e
example : tests check_80df0ed8ef3c_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
