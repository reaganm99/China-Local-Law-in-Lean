import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十四条（节选）　除法律法规规定外，禁止在戈壁区域挖掘戈壁石。
禁止事项明示除外核对
-/
def check_5fe796f193c5_14 : Rule :=
  ⟨"", .ban, "在戈壁区域挖掘戈壁石", "法律法规规定"⟩
theorem rule_5fe796f193c5_14 (e : Evidence) :
    (review check_5fe796f193c5_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5fe796f193c5_14.exception = .yes) ∧
    (review check_5fe796f193c5_14 e = ordinary check_5fe796f193c5_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5fe796f193c5_14.exception = .no ∧ e.happened check_5fe796f193c5_14.action = .yes) :=
  ⟨exception_iff check_5fe796f193c5_14 e, main_iff check_5fe796f193c5_14 e⟩
example : tests check_5fe796f193c5_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
