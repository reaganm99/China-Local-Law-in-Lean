import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第七十三条（节选）　市人民政府制定的规章的备案审查，按照相关法律、法规的规定执行。
两类引用要求核对
-/
def check_66e50e816a9c_73 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", "按照相关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_66e50e816a9c_73 (e : Evidence) :
    review check_66e50e816a9c_73 e = .conforms ↔ aligned check_66e50e816a9c_73 e :=
  aligned_iff check_66e50e816a9c_73 e
example : tests check_66e50e816a9c_73 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
