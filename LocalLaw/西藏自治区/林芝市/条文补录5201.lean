import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第九条（节选）　本市行政区域内的国家级公益林根据国家相关规定实行分级管理，分为一级国家级公益林和二级国家级公益林。
单类引用要求核对
-/
def check_f5e18b26812c_9 : Rule :=
  ⟨"本市行政区域内的国家级公益林", "根据国家相关规定", .national, none, "实行分级管理，分为一级国家级公益林和二级国家级公益林"⟩
theorem rule_f5e18b26812c_9 (e : Evidence) :
    review check_f5e18b26812c_9 e = .conforms ↔ aligned check_f5e18b26812c_9 e :=
  aligned_iff check_f5e18b26812c_9 e
example : tests check_f5e18b26812c_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十五条（节选）　红色文化资源认定标准和认定办法，由市人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_baf2b0814e43_15 : Rule :=
  ⟨"红色文化资源认定标准和认定办法，由市人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_baf2b0814e43_15 (e : Evidence) :
    review check_baf2b0814e43_15 e = .conforms ↔ aligned check_baf2b0814e43_15 e :=
  aligned_iff check_baf2b0814e43_15 e
example : tests check_baf2b0814e43_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
