import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十三条（节选）　国有及国有控股企业在境外设立的独资企业、控股企业或者机构的档案管理依照国家和省有关规定执行。
两类引用要求核对
-/
def check_fe9a5c343e04_23 : Rule :=
  ⟨"国有及国有控股企业在境外设立的独资企业、控股企业或者机构的档案管理", "依照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_fe9a5c343e04_23 (e : Evidence) :
    review check_fe9a5c343e04_23 e = .conforms ↔ aligned check_fe9a5c343e04_23 e :=
  aligned_iff check_fe9a5c343e04_23 e
example : tests check_fe9a5c343e04_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
