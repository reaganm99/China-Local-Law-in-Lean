import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第六条（节选）　除法律、行政法规或者国务院另有规定外，不得将中介服务事项作为行政审批、许可、备案的前置条件。
禁止事项明示除外核对
-/
def check_f4e1f81339bd_6 : Rule :=
  ⟨"", .ban, "将中介服务事项作为行政审批、许可、备案的前置条件", "法律、行政法规或者国务院另有规定"⟩
theorem rule_f4e1f81339bd_6 (e : Evidence) :
    (review check_f4e1f81339bd_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f4e1f81339bd_6.exception = .yes) ∧
    (review check_f4e1f81339bd_6 e = ordinary check_f4e1f81339bd_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f4e1f81339bd_6.exception = .no ∧ e.happened check_f4e1f81339bd_6.action = .yes) :=
  ⟨exception_iff check_f4e1f81339bd_6 e, main_iff check_f4e1f81339bd_6 e⟩
example : tests check_f4e1f81339bd_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
