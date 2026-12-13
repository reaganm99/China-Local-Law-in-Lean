import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十五条（节选）　在自然保护区的核心区和缓冲区内，由于历史原因存续的设施和项目，不得擅自改变用途，
禁止行为明示修饰语核对
-/
def check_402e035083e1_15 : Rule :=
  ⟨"在自然保护区的核心区和缓冲区内，由于历史原因存续的设施和项目，", .ban, (some "擅自"), "改变", "用途"⟩
theorem rule_402e035083e1_15 (e : Evidence) :
    review check_402e035083e1_15 e = .fulfilled ∨ review check_402e035083e1_15 e = .exercised ∨
      review check_402e035083e1_15 e = .prohibited ↔ occurred check_402e035083e1_15 e :=
  event_iff check_402e035083e1_15 e
example : tests check_402e035083e1_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
