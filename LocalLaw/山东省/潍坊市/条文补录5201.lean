import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第十五条（节选）　从事燃气燃烧器具安装、维修的单位应当按照国家有关规定取得相应的资质证书，安装、维修应当符合国家有关标准。
单类引用要求核对
-/
def check_bfa8c2f07ff7_15 : Rule :=
  ⟨"从事燃气燃烧器具安装、维修的单位应当", "按照国家有关规定", .national, none, "取得相应的资质证书，安装、维修应当符合国家有关标准"⟩
theorem rule_bfa8c2f07ff7_15 (e : Evidence) :
    review check_bfa8c2f07ff7_15 e = .conforms ↔ aligned check_bfa8c2f07ff7_15 e :=
  aligned_iff check_bfa8c2f07ff7_15 e
example : tests check_bfa8c2f07ff7_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
