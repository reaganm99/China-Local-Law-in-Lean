import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十三条（节选）　园林绿化工程的勘察、设计和监理应当委托具有相应资质的单位承担，施工应当委托具有专业能力的单位承担，并按照国家有关规定实行公开招投标。
单类引用要求核对
-/
def check_3b4c1bf9b062_13 : Rule :=
  ⟨"园林绿化工程的勘察、设计和监理应当委托具有相应资质的单位承担，施工应当委托具有专业能力的单位承担，并", "按照国家有关规定", .national, none, "实行公开招投标"⟩
theorem rule_3b4c1bf9b062_13 (e : Evidence) :
    review check_3b4c1bf9b062_13 e = .conforms ↔ aligned check_3b4c1bf9b062_13 e :=
  aligned_iff check_3b4c1bf9b062_13 e
example : tests check_3b4c1bf9b062_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
