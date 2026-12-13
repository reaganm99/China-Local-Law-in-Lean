import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
正向行为及其限定核对
-/
def check_b9ee649dd88f_2 : Rule :=
  ⟨"优化营商环境", .duty, none, "遵循", "市场化、法治化、国际化原则"⟩
theorem rule_b9ee649dd88f_2 (e : Evidence) :
    review check_b9ee649dd88f_2 e = .fulfilled ∨ review check_b9ee649dd88f_2 e = .exercised ∨
      review check_b9ee649dd88f_2 e = .prohibited ↔ occurred check_b9ee649dd88f_2 e :=
  event_iff check_b9ee649dd88f_2 e
example : tests check_b9ee649dd88f_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
