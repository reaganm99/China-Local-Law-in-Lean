import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十六条（节选）　公共信用综合评价的具体办法，由市人民政府根据国家、省有关规定组织制定并向社会公布。
两类引用要求核对
-/
def check_c3f7e276aea0_16 : Rule :=
  ⟨"公共信用综合评价的具体办法，由市人民政府", "根据国家、省有关规定", .national, (some .provincial), "组织制定并向社会公布"⟩
theorem rule_c3f7e276aea0_16 (e : Evidence) :
    review check_c3f7e276aea0_16 e = .conforms ↔ aligned check_c3f7e276aea0_16 e :=
  aligned_iff check_c3f7e276aea0_16 e
example : tests check_c3f7e276aea0_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十六条（节选）　征信业的监督管理，依照法律、行政法规的有关规定执行。
两类引用要求核对
-/
def check_c3f7e276aea0_46 : Rule :=
  ⟨"征信业的监督管理，", "依照法律、行政法规的有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_c3f7e276aea0_46 (e : Evidence) :
    review check_c3f7e276aea0_46 e = .conforms ↔ aligned check_c3f7e276aea0_46 e :=
  aligned_iff check_c3f7e276aea0_46 e
example : tests check_c3f7e276aea0_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
