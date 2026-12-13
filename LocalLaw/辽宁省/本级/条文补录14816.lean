import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十七条（节选）　渔船在渔港内停泊、避风和装卸物资不得损坏港内的设施装备；
禁止行为与对象同案核对
-/
def check_4b4d8eff6f11_27 : Rule :=
  ⟨"渔船在渔港内停泊、避风和装卸物资", .ban, none, "损坏", "港内的设施装备"⟩
theorem rule_4b4d8eff6f11_27 (e : Evidence) :
    review check_4b4d8eff6f11_27 e = .fulfilled ∨ review check_4b4d8eff6f11_27 e = .exercised ∨
      review check_4b4d8eff6f11_27 e = .prohibited ↔ occurred check_4b4d8eff6f11_27 e :=
  event_iff check_4b4d8eff6f11_27 e
example : tests check_4b4d8eff6f11_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
