import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二十三条（节选）　任何单位或者个人不得扰乱快递正常生产经营秩序，
禁止行为与对象同案核对
-/
def check_34e1cbc683f0_23 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "扰乱", "快递正常生产经营秩序"⟩
theorem rule_34e1cbc683f0_23 (e : Evidence) :
    review check_34e1cbc683f0_23 e = .fulfilled ∨ review check_34e1cbc683f0_23 e = .exercised ∨
      review check_34e1cbc683f0_23 e = .prohibited ↔ occurred check_34e1cbc683f0_23 e :=
  event_iff check_34e1cbc683f0_23 e
example : tests check_34e1cbc683f0_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
