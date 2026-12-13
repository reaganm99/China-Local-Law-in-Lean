import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十四条（节选）　经自然资源主管部门确定为闲置土地的，土地使用权人应当进行临时绿化并满足覆盖土地、防治扬尘污染的要求，所需费用由土地使用权人承担。
条件与规范方向核对
-/
def check_31bcd5be220a_14 : Rule :=
  ⟨"经自然资源主管部门确定为闲置土地", .condition, "土地使用权人", .duty, "进行临时绿化并满足覆盖土地、防治扬尘污染的要求，所需费用由土地使用权人承担"⟩
theorem rule_31bcd5be220a_14 (e : Evidence) :
    (review check_31bcd5be220a_14 e = .missing ∨ review check_31bcd5be220a_14 e = .prohibited) ↔
    conflict check_31bcd5be220a_14 e := conflict_iff check_31bcd5be220a_14 e
example : tests check_31bcd5be220a_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十六条（节选）　在导盲犬、导听犬等工作犬执行任务时，单位和个人应当提供方便，不对其进行干扰，不拒绝或者附加条件限制其出入公共场所、搭乘公共交通工具。
事项发生阶段核对
-/
def check_94ed7415319b_26 : Rule :=
  ⟨"在导盲犬、导听犬等工作犬执行任务", .during, "单位和个人", .duty, "提供方便，不对其进行干扰，不拒绝或者附加条件限制其出入公共场所、搭乘公共交通工具"⟩
theorem rule_94ed7415319b_26 (e : Evidence) :
    (review check_94ed7415319b_26 e = .missing ∨ review check_94ed7415319b_26 e = .prohibited) ↔
    conflict check_94ed7415319b_26 e := conflict_iff check_94ed7415319b_26 e
example : tests check_94ed7415319b_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十八条（节选）　单位在招录人员时，同等条件下可以优先录用或者聘用获得各级文明实践行为表彰奖励的个人。
事项发生阶段核对
-/
def check_94ed7415319b_28 : Rule :=
  ⟨"单位在招录人员", .during, "同等条件下", .option, "优先录用或者聘用获得各级文明实践行为表彰奖励的个人"⟩
theorem rule_94ed7415319b_28 (e : Evidence) :
    (review check_94ed7415319b_28 e = .missing ∨ review check_94ed7415319b_28 e = .prohibited) ↔
    conflict check_94ed7415319b_28 e := conflict_iff check_94ed7415319b_28 e
example : tests check_94ed7415319b_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

end LocalLaw.Supplement
