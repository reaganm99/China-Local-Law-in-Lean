import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第二十四条（节选）　对在藤县狮舞传承发展工作中作出显著贡献的组织和个人，按照国家和自治区有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_e83b47643908_24 : Rule :=
  ⟨"对在藤县狮舞传承发展工作中作出显著贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "予以表彰、奖励"⟩
theorem rule_e83b47643908_24 (e : Evidence) :
    review check_e83b47643908_24 e = .conforms ↔ aligned check_e83b47643908_24 e :=
  aligned_iff check_e83b47643908_24 e
example : tests check_e83b47643908_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
