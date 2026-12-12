import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第六条（节选）　农业农村主管部门负责指导本行政区域内的农业清洁生产工作，依照有关法律、法规规定对农业投入品的使用、农业废弃物的利用和处置实施监督管理。
两类引用要求核对
-/
def check_ffefa8f52340_6 : Rule :=
  ⟨"农业农村主管部门负责指导本行政区域内的农业清洁生产工作，", "依照有关法律、法规规定", .laws, (some .regulations), "对农业投入品的使用、农业废弃物的利用和处置实施监督管理"⟩
theorem rule_ffefa8f52340_6 (e : Evidence) :
    review check_ffefa8f52340_6 e = .conforms ↔ aligned check_ffefa8f52340_6 e :=
  aligned_iff check_ffefa8f52340_6 e
example : tests check_ffefa8f52340_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
