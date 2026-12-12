import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第五条（节选）　河（湖）长的具体设立和调整，按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_cff69a0b8181_5 : Rule :=
  ⟨"河（湖）长的具体设立和调整，", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_cff69a0b8181_5 (e : Evidence) :
    review check_cff69a0b8181_5 e = .conforms ↔ aligned check_cff69a0b8181_5 e :=
  aligned_iff check_cff69a0b8181_5 e
example : tests check_cff69a0b8181_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二条（节选）　本市政府规章的制定、修改和废止，依照国家有关规定执行。
单类引用要求核对
-/
def check_c9885e79679d_2 : Rule :=
  ⟨"本市政府规章的制定、修改和废止，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_c9885e79679d_2 (e : Evidence) :
    review check_c9885e79679d_2 e = .conforms ↔ aligned check_c9885e79679d_2 e :=
  aligned_iff check_c9885e79679d_2 e
example : tests check_c9885e79679d_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
