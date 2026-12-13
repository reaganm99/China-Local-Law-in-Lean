import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十五条（节选）　禁止建设有损自然景观、人文景观的低水平人造景观。
禁止行为与对象同案核对
-/
def check_14146639e4df_15 : Rule :=
  ⟨"", .ban, none, "建设", "有损自然景观、人文景观的低水平人造景观"⟩
theorem rule_14146639e4df_15 (e : Evidence) :
    review check_14146639e4df_15 e = .fulfilled ∨ review check_14146639e4df_15 e = .exercised ∨
      review check_14146639e4df_15 e = .prohibited ↔ occurred check_14146639e4df_15 e :=
  event_iff check_14146639e4df_15 e
example : tests check_14146639e4df_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
