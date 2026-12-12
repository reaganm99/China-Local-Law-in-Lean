import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十六条（节选）　城市管理综合执法人员开展执法活动，应当按照国家规定统一着装，佩戴统一标志标识，做到仪容严整、举止端庄、语言文明、行为规范。
单类引用要求核对
-/
def check_510eb21a9bfa_16 : Rule :=
  ⟨"城市管理综合执法人员开展执法活动，应当", "按照国家规定", .national, none, "统一着装，佩戴统一标志标识，做到仪容严整、举止端庄、语言文明、行为规范"⟩
theorem rule_510eb21a9bfa_16 (e : Evidence) :
    review check_510eb21a9bfa_16 e = .conforms ↔ aligned check_510eb21a9bfa_16 e :=
  aligned_iff check_510eb21a9bfa_16 e
example : tests check_510eb21a9bfa_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
