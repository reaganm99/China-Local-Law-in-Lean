import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第七条（节选）　任何单位和个人都应当维护国界线的清晰稳定，
正向行为及其限定核对
-/
def check_7c834a18e29e_7 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "维护", "国界线的清晰稳定"⟩
theorem rule_7c834a18e29e_7 (e : Evidence) :
    review check_7c834a18e29e_7 e = .fulfilled ∨ review check_7c834a18e29e_7 e = .exercised ∨
      review check_7c834a18e29e_7 e = .prohibited ↔ occurred check_7c834a18e29e_7 e :=
  event_iff check_7c834a18e29e_7 e
example : tests check_7c834a18e29e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第六条（节选）　任何单位和个人不得损毁邮政设施，
禁止行为与对象同案核对
-/
def check_5332dcce0624_6 : Rule :=
  ⟨"任何单位和个人", .ban, none, "损毁", "邮政设施"⟩
theorem rule_5332dcce0624_6 (e : Evidence) :
    review check_5332dcce0624_6 e = .fulfilled ∨ review check_5332dcce0624_6 e = .exercised ∨
      review check_5332dcce0624_6 e = .prohibited ↔ occurred check_5332dcce0624_6 e :=
  event_iff check_5332dcce0624_6 e
example : tests check_5332dcce0624_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
