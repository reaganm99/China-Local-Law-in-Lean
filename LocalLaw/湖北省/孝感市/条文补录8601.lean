import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十六条（节选）　新建、改建、扩建城市道路应当实行管线入地，但按照设计施工规范不能入地或者现场不具备入地条件的除外。
义务事项明示除外核对
-/
def check_43dd72750018_16 : Rule :=
  ⟨"新建、改建、扩建城市道路", .duty, "实行管线入地", "按照设计施工规范不能入地或者现场不具备入地条件的"⟩
theorem rule_43dd72750018_16 (e : Evidence) :
    (review check_43dd72750018_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_43dd72750018_16.exception = .yes) ∧
    (review check_43dd72750018_16 e = ordinary check_43dd72750018_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_43dd72750018_16.exception = .no ∧ e.happened check_43dd72750018_16.action = .yes) :=
  ⟨exception_iff check_43dd72750018_16 e, main_iff check_43dd72750018_16 e⟩
example : tests check_43dd72750018_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
