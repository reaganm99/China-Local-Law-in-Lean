import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第十六条（节选）　历史文化名城、历史文化街区、历史文化名镇、历史文化名村等保护规划的组织编制、审批、修改等，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_b939f66f4944_16 : Rule :=
  ⟨"历史文化名城、历史文化街区、历史文化名镇、历史文化名村等保护规划的组织编制、审批、修改等，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b939f66f4944_16 (e : Evidence) :
    review check_b939f66f4944_16 e = .conforms ↔ aligned check_b939f66f4944_16 e :=
  aligned_iff check_b939f66f4944_16 e
example : tests check_b939f66f4944_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十六条（节选）　企业开展技术创新活动的研究开发费用，按照国家有关规定在税前列支并加计扣除；
单类引用要求核对
-/
def check_b13862ed2e0b_26 : Rule :=
  ⟨"企业开展技术创新活动的研究开发费用，", "按照国家有关规定", .national, none, "在税前列支并加计扣除"⟩
theorem rule_b13862ed2e0b_26 (e : Evidence) :
    review check_b13862ed2e0b_26 e = .conforms ↔ aligned check_b13862ed2e0b_26 e :=
  aligned_iff check_b13862ed2e0b_26 e
example : tests check_b13862ed2e0b_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十八条（节选）　轨道交通工程验收、不载客试运行、初期运营、正式运营按照国家和省有关规定执行。
两类引用要求核对
-/
def check_29712bb6cde3_18 : Rule :=
  ⟨"轨道交通工程验收、不载客试运行、初期运营、正式运营", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_29712bb6cde3_18 (e : Evidence) :
    review check_29712bb6cde3_18 e = .conforms ↔ aligned check_29712bb6cde3_18 e :=
  aligned_iff check_29712bb6cde3_18 e
example : tests check_29712bb6cde3_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
