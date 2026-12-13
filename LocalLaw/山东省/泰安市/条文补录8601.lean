import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十条（节选）　除泰山景区管委会指定场所外，在泰山景区内禁止焚烧纸、香、烛等祭祀用品。
禁止事项明示除外核对
-/
def check_5d28ef99fd9b_20 : Rule :=
  ⟨"在泰山景区内", .ban, "焚烧纸、香、烛等祭祀用品", "泰山景区管委会指定场所"⟩
theorem rule_5d28ef99fd9b_20 (e : Evidence) :
    (review check_5d28ef99fd9b_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5d28ef99fd9b_20.exception = .yes) ∧
    (review check_5d28ef99fd9b_20 e = ordinary check_5d28ef99fd9b_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5d28ef99fd9b_20.exception = .no ∧ e.happened check_5d28ef99fd9b_20.action = .yes) :=
  ⟨exception_iff check_5d28ef99fd9b_20 e, main_iff check_5d28ef99fd9b_20 e⟩
example : tests check_5d28ef99fd9b_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
