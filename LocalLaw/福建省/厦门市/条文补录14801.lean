import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十二条（节选）　获得厦门老字号称号的商事主体不得改变核定的使用范围，
禁止行为与对象同案核对
-/
def check_43d34c56fa59_12 : Rule :=
  ⟨"获得厦门老字号称号的商事主体", .ban, none, "改变", "核定的使用范围"⟩
theorem rule_43d34c56fa59_12 (e : Evidence) :
    review check_43d34c56fa59_12 e = .fulfilled ∨ review check_43d34c56fa59_12 e = .exercised ∨
      review check_43d34c56fa59_12 e = .prohibited ↔ occurred check_43d34c56fa59_12 e :=
  event_iff check_43d34c56fa59_12 e
example : tests check_43d34c56fa59_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
