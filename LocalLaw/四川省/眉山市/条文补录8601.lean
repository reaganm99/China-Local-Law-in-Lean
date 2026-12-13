import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十八条（节选）　除法律、法规、规章规定外，不得增设政务服务事项的办理条件和环节。
禁止事项明示除外核对
-/
def check_3d593e3ad18e_28 : Rule :=
  ⟨"", .ban, "增设政务服务事项的办理条件和环节", "法律、法规、规章规定"⟩
theorem rule_3d593e3ad18e_28 (e : Evidence) :
    (review check_3d593e3ad18e_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3d593e3ad18e_28.exception = .yes) ∧
    (review check_3d593e3ad18e_28 e = ordinary check_3d593e3ad18e_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3d593e3ad18e_28.exception = .no ∧ e.happened check_3d593e3ad18e_28.action = .yes) :=
  ⟨exception_iff check_3d593e3ad18e_28 e, main_iff check_3d593e3ad18e_28 e⟩
example : tests check_3d593e3ad18e_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
