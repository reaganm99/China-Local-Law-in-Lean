import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七十四条（节选）　市地方性法规、市人民政府规章不得溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定除外。
禁止事项明示除外核对
-/
def check_b74a5cc24ea3_74 : Rule :=
  ⟨"市地方性法规、市人民政府规章", .ban, "溯及既往", "为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定"⟩
theorem rule_b74a5cc24ea3_74 (e : Evidence) :
    (review check_b74a5cc24ea3_74 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b74a5cc24ea3_74.exception = .yes) ∧
    (review check_b74a5cc24ea3_74 e = ordinary check_b74a5cc24ea3_74.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b74a5cc24ea3_74.exception = .no ∧ e.happened check_b74a5cc24ea3_74.action = .yes) :=
  ⟨exception_iff check_b74a5cc24ea3_74 e, main_iff check_b74a5cc24ea3_74 e⟩
example : tests check_b74a5cc24ea3_74 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
