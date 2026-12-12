import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十条（节选）　对壮族天琴艺术传承发展作出突出贡献的组织和个人，由市、县级人民政府按照国家和自治区的有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_5f4d92354701_10 : Rule :=
  ⟨"对壮族天琴艺术传承发展作出突出贡献的组织和个人，由市、县级人民政府", "按照国家和自治区的有关规定", .national, (some .regional), "予以表彰、奖励"⟩
theorem rule_5f4d92354701_10 (e : Evidence) :
    review check_5f4d92354701_10 e = .conforms ↔ aligned check_5f4d92354701_10 e :=
  aligned_iff check_5f4d92354701_10 e
example : tests check_5f4d92354701_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
