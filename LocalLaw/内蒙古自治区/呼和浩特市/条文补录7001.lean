import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十四条（节选）　在专门委员会会议或者代表团会议上答复的，有关专门委员会或者代表团应当将答复质询案的情况向主席团报告。
条件与规范方向核对
-/
def check_c55ad1cb84af_54 : Rule :=
  ⟨"在专门委员会会议或者代表团会议上答复", .condition, "有关专门委员会或者代表团", .duty, "将答复质询案的情况向主席团报告"⟩
theorem rule_c55ad1cb84af_54 (e : Evidence) :
    (review check_c55ad1cb84af_54 e = .missing ∨ review check_c55ad1cb84af_54 e = .prohibited) ↔
    conflict check_c55ad1cb84af_54 e := conflict_iff check_c55ad1cb84af_54 e
example : tests check_c55ad1cb84af_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十条（节选）　代表在大会全体会议上发言的，每人可以发言两次。
条件与规范方向核对
-/
def check_c55ad1cb84af_60 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次"⟩
theorem rule_c55ad1cb84af_60 (e : Evidence) :
    (review check_c55ad1cb84af_60 e = .missing ∨ review check_c55ad1cb84af_60 e = .prohibited) ↔
    conflict check_c55ad1cb84af_60 e := conflict_iff check_c55ad1cb84af_60 e
example : tests check_c55ad1cb84af_60 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十七条（节选）　以拍卖、招标等方式依法处置不动产的，负责处置的机构应当事先向城乡规划主管部门核实标的物所附着地块的相关规划要求。
条件与规范方向核对
-/
def check_24cb41f81f3e_37 : Rule :=
  ⟨"以拍卖、招标等方式依法处置不动产", .condition, "负责处置的机构", .duty, "事先向城乡规划主管部门核实标的物所附着地块的相关规划要求"⟩
theorem rule_24cb41f81f3e_37 (e : Evidence) :
    (review check_24cb41f81f3e_37 e = .missing ∨ review check_24cb41f81f3e_37 e = .prohibited) ↔
    conflict check_24cb41f81f3e_37 e := conflict_iff check_24cb41f81f3e_37 e
example : tests check_24cb41f81f3e_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第七条（节选）　自愿改革殡葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_8804e5c6d0ff_7 : Rule :=
  ⟨"自愿改革殡葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_8804e5c6d0ff_7 (e : Evidence) :
    (review check_8804e5c6d0ff_7 e = .missing ∨ review check_8804e5c6d0ff_7 e = .prohibited) ↔
    conflict check_8804e5c6d0ff_7 e := conflict_iff check_8804e5c6d0ff_7 e
example : tests check_8804e5c6d0ff_7 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
