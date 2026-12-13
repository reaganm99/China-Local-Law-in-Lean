import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二十一条（节选）　除公园管理单位外，公园不得增加新的驻园单位和住户。
禁止事项明示除外核对
-/
def check_8541475737e4_21 : Rule :=
  ⟨"公园", .ban, "增加新的驻园单位和住户", "公园管理单位"⟩
theorem rule_8541475737e4_21 (e : Evidence) :
    (review check_8541475737e4_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8541475737e4_21.exception = .yes) ∧
    (review check_8541475737e4_21 e = ordinary check_8541475737e4_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8541475737e4_21.exception = .no ∧ e.happened check_8541475737e4_21.action = .yes) :=
  ⟨exception_iff check_8541475737e4_21 e, main_iff check_8541475737e4_21 e⟩
example : tests check_8541475737e4_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
