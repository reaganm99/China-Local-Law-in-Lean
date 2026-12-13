import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五十七条（节选）　客运经营者应当加强乘车安全宣传，
正向行为及其限定核对
-/
def check_5a4237eca946_57 : Rule :=
  ⟨"客运经营者", .duty, none, "加强", "乘车安全宣传"⟩
theorem rule_5a4237eca946_57 (e : Evidence) :
    review check_5a4237eca946_57 e = .fulfilled ∨ review check_5a4237eca946_57 e = .exercised ∨
      review check_5a4237eca946_57 e = .prohibited ↔ occurred check_5a4237eca946_57 e :=
  event_iff check_5a4237eca946_57 e
example : tests check_5a4237eca946_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
