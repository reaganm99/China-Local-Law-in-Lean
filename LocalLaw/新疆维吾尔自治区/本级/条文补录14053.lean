import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十二条（节选）　除法律、法规另有规定外，行业协会商会不得强制经营主体入会或者阻碍其退会；
禁止事项明示除外核对
-/
def check_a23cba3fdac8_22 : Rule :=
  ⟨"行业协会商会", .ban, "强制经营主体入会或者阻碍其退会", "法律、法规另有规定"⟩
theorem rule_a23cba3fdac8_22 (e : Evidence) :
    (review check_a23cba3fdac8_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a23cba3fdac8_22.exception = .yes) ∧
    (review check_a23cba3fdac8_22 e = ordinary check_a23cba3fdac8_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a23cba3fdac8_22.exception = .no ∧ e.happened check_a23cba3fdac8_22.action = .yes) :=
  ⟨exception_iff check_a23cba3fdac8_22 e, main_iff check_a23cba3fdac8_22 e⟩
example : tests check_a23cba3fdac8_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
