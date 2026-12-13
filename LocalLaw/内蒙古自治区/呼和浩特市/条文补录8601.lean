import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十条（节选）　禁止出售寿穴，但为无子女的老年人、高龄老年人或者有其他特殊情况者购买的寿穴除外。
禁止事项明示除外核对
-/
def check_8804e5c6d0ff_40 : Rule :=
  ⟨"", .ban, "出售寿穴", "为无子女的老年人、高龄老年人或者有其他特殊情况者购买的寿穴"⟩
theorem rule_8804e5c6d0ff_40 (e : Evidence) :
    (review check_8804e5c6d0ff_40 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8804e5c6d0ff_40.exception = .yes) ∧
    (review check_8804e5c6d0ff_40 e = ordinary check_8804e5c6d0ff_40.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8804e5c6d0ff_40.exception = .no ∧ e.happened check_8804e5c6d0ff_40.action = .yes) :=
  ⟨exception_iff check_8804e5c6d0ff_40 e, main_iff check_8804e5c6d0ff_40 e⟩
example : tests check_8804e5c6d0ff_40 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
