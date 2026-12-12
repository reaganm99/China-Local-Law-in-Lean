import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三十条（节选）　车站、码头、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当按照国家规定刊播公益广告。
单类引用要求核对
-/
def check_77715e9478cf_30 : Rule :=
  ⟨"车站、码头、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当", "按照国家规定", .national, none, "刊播公益广告"⟩
theorem rule_77715e9478cf_30 (e : Evidence) :
    review check_77715e9478cf_30 e = .conforms ↔ aligned check_77715e9478cf_30 e :=
  aligned_iff check_77715e9478cf_30 e
example : tests check_77715e9478cf_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
