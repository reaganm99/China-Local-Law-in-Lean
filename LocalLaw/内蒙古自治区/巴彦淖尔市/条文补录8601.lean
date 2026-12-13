import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十八条（节选）　除涉及道路的施工项目外，施工围挡不得占用道路和绿地。
禁止事项明示除外核对
-/
def check_08783636acd4_18 : Rule :=
  ⟨"施工围挡", .ban, "占用道路和绿地", "涉及道路的施工项目"⟩
theorem rule_08783636acd4_18 (e : Evidence) :
    (review check_08783636acd4_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_08783636acd4_18.exception = .yes) ∧
    (review check_08783636acd4_18 e = ordinary check_08783636acd4_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_08783636acd4_18.exception = .no ∧ e.happened check_08783636acd4_18.action = .yes) :=
  ⟨exception_iff check_08783636acd4_18 e, main_iff check_08783636acd4_18 e⟩
example : tests check_08783636acd4_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
