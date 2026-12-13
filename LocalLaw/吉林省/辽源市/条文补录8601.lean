import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十六条（节选）　屠宰梅花鹿必须在依法取得畜禽屠宰许可证的畜禽屠宰厂（场）内进行。但是，不以生产经营为目的自宰自食除外。
义务事项明示除外核对
-/
def check_4376fc22870e_16 : Rule :=
  ⟨"屠宰梅花鹿", .duty, "在依法取得畜禽屠宰许可证的畜禽屠宰厂（场）内进行", "不以生产经营为目的自宰自食"⟩
theorem rule_4376fc22870e_16 (e : Evidence) :
    (review check_4376fc22870e_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4376fc22870e_16.exception = .yes) ∧
    (review check_4376fc22870e_16 e = ordinary check_4376fc22870e_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4376fc22870e_16.exception = .no ∧ e.happened check_4376fc22870e_16.action = .yes) :=
  ⟨exception_iff check_4376fc22870e_16 e, main_iff check_4376fc22870e_16 e⟩
example : tests check_4376fc22870e_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
