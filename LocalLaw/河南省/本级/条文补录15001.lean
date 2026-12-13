import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十九条（节选）　除法律、法规、规章及省人民政府有明文规定外，任何部门和单位不得对台湾同胞投资企业收取费用、进行检查；
禁止事项明示除外核对
-/
def check_2ff30bc3e53e_19 : Rule :=
  ⟨"任何部门和单位", .ban, "对台湾同胞投资企业收取费用、进行检查", "法律、法规、规章及省人民政府有明文规定"⟩
theorem rule_2ff30bc3e53e_19 (e : Evidence) :
    (review check_2ff30bc3e53e_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2ff30bc3e53e_19.exception = .yes) ∧
    (review check_2ff30bc3e53e_19 e = ordinary check_2ff30bc3e53e_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2ff30bc3e53e_19.exception = .no ∧ e.happened check_2ff30bc3e53e_19.action = .yes) :=
  ⟨exception_iff check_2ff30bc3e53e_19 e, main_iff check_2ff30bc3e53e_19 e⟩
example : tests check_2ff30bc3e53e_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
