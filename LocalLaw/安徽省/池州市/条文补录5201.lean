import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十条（节选）　依法易地新建住房的，原有住房属于文物、历史建筑、古建筑等保护性建筑的，按照法律、法规有关规定予以保护。
两类引用要求核对
-/
def check_ae117bee136b_30 : Rule :=
  ⟨"依法易地新建住房的，原有住房属于文物、历史建筑、古建筑等保护性建筑的，", "按照法律、法规有关规定", .laws, (some .regulations), "予以保护"⟩
theorem rule_ae117bee136b_30 (e : Evidence) :
    review check_ae117bee136b_30 e = .conforms ↔ aligned check_ae117bee136b_30 e :=
  aligned_iff check_ae117bee136b_30 e
example : tests check_ae117bee136b_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
