import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第九条（节选）　本市禁止饲养烈性犬。
禁止行为与对象同案核对
-/
def check_c36c09a03563_9 : Rule :=
  ⟨"本市", .ban, none, "饲养", "烈性犬"⟩
theorem rule_c36c09a03563_9 (e : Evidence) :
    review check_c36c09a03563_9 e = .fulfilled ∨ review check_c36c09a03563_9 e = .exercised ∨
      review check_c36c09a03563_9 e = .prohibited ↔ occurred check_c36c09a03563_9 e :=
  event_iff check_c36c09a03563_9 e
example : tests check_c36c09a03563_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
