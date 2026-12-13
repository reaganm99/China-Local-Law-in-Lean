import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十一条（节选）　禁止采伐古枣树。
禁止行为与对象同案核对
-/
def check_44f21b9e8bee_11 : Rule :=
  ⟨"", .ban, none, "采伐", "古枣树"⟩
theorem rule_44f21b9e8bee_11 (e : Evidence) :
    review check_44f21b9e8bee_11 e = .fulfilled ∨ review check_44f21b9e8bee_11 e = .exercised ∨
      review check_44f21b9e8bee_11 e = .prohibited ↔ occurred check_44f21b9e8bee_11 e :=
  event_iff check_44f21b9e8bee_11 e
example : tests check_44f21b9e8bee_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
