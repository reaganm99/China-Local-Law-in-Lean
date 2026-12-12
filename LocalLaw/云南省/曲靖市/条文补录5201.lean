import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处按照有关法律、法规的规定做好河湖岸线保护管理相关工作。
两类引用要求核对
-/
def check_619024c77c1d_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "按照有关法律、法规的规定", .laws, (some .regulations), "做好河湖岸线保护管理相关工作"⟩
theorem rule_619024c77c1d_6 (e : Evidence) :
    review check_619024c77c1d_6 e = .conforms ↔ aligned check_619024c77c1d_6 e :=
  aligned_iff check_619024c77c1d_6 e
example : tests check_619024c77c1d_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十五条（节选）　临水边界线、外缘边界线，以及河湖岸线保护区、保留区、控制利用区，由市、县（市、区）水行政主管部门按照国家相关规定予以划定，并向社会公布。
单类引用要求核对
-/
def check_619024c77c1d_15 : Rule :=
  ⟨"临水边界线、外缘边界线，以及河湖岸线保护区、保留区、控制利用区，由市、县（市、区）水行政主管部门", "按照国家相关规定", .national, none, "予以划定，并向社会公布"⟩
theorem rule_619024c77c1d_15 (e : Evidence) :
    review check_619024c77c1d_15 e = .conforms ↔ aligned check_619024c77c1d_15 e :=
  aligned_iff check_619024c77c1d_15 e
example : tests check_619024c77c1d_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
