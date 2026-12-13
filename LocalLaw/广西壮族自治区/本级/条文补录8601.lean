import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第四十二条（节选）　网络食品生产经营者应当依法取得食品生产经营许可或者登记，但是法律、法规规定不需要办理许可或者登记的除外。
义务事项明示除外核对
-/
def check_17b6ffb4d880_42 : Rule :=
  ⟨"网络食品生产经营者", .duty, "依法取得食品生产经营许可或者登记", "法律、法规规定不需要办理许可或者登记的"⟩
theorem rule_17b6ffb4d880_42 (e : Evidence) :
    (review check_17b6ffb4d880_42 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_17b6ffb4d880_42.exception = .yes) ∧
    (review check_17b6ffb4d880_42 e = ordinary check_17b6ffb4d880_42.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_17b6ffb4d880_42.exception = .no ∧ e.happened check_17b6ffb4d880_42.action = .yes) :=
  ⟨exception_iff check_17b6ffb4d880_42 e, main_iff check_17b6ffb4d880_42 e⟩
example : tests check_17b6ffb4d880_42 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
