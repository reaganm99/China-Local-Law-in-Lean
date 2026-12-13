import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十九条（节选）　提交业主共同决定的事项，应当尊重社会公德，
正向行为及其限定核对
-/
def check_c3961b007c34_19 : Rule :=
  ⟨"提交业主共同决定的事项，", .duty, none, "尊重", "社会公德"⟩
theorem rule_c3961b007c34_19 (e : Evidence) :
    review check_c3961b007c34_19 e = .fulfilled ∨ review check_c3961b007c34_19 e = .exercised ∨
      review check_c3961b007c34_19 e = .prohibited ↔ occurred check_c3961b007c34_19 e :=
  event_iff check_c3961b007c34_19 e
example : tests check_c3961b007c34_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
