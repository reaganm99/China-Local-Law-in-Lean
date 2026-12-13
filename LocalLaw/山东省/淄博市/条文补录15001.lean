import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十三条（节选）　禁止采伐珍贵树木和名胜古迹、革命纪念地、自然保护区的树木。
禁止行为与对象同案核对
-/
def check_bba5986f57b5_13 : Rule :=
  ⟨"", .ban, none, "采伐", "珍贵树木和名胜古迹、革命纪念地、自然保护区的树木"⟩
theorem rule_bba5986f57b5_13 (e : Evidence) :
    review check_bba5986f57b5_13 e = .fulfilled ∨ review check_bba5986f57b5_13 e = .exercised ∨
      review check_bba5986f57b5_13 e = .prohibited ↔ occurred check_bba5986f57b5_13 e :=
  event_iff check_bba5986f57b5_13 e
example : tests check_bba5986f57b5_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
