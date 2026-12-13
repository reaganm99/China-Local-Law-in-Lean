import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十六条（节选）　除必要的施工或维护车辆外，禁止大型机动车辆在景区内道路通行。
禁止事项明示除外核对
-/
def check_a96037fe70b4_16 : Rule :=
  ⟨"", .ban, "大型机动车辆在景区内道路通行", "必要的施工或维护车辆"⟩
theorem rule_a96037fe70b4_16 (e : Evidence) :
    (review check_a96037fe70b4_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a96037fe70b4_16.exception = .yes) ∧
    (review check_a96037fe70b4_16 e = ordinary check_a96037fe70b4_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a96037fe70b4_16.exception = .no ∧ e.happened check_a96037fe70b4_16.action = .yes) :=
  ⟨exception_iff check_a96037fe70b4_16 e, main_iff check_a96037fe70b4_16 e⟩
example : tests check_a96037fe70b4_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
