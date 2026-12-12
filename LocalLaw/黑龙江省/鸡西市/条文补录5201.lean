import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第八条（节选）　城市二次供水设施的新建和改造，其规划设计方案、施工验收规程、安全保障措施等，应当严格按照国家相关规定执行。
单类引用要求核对
-/
def check_8bd34c755d81_8 : Rule :=
  ⟨"城市二次供水设施的新建和改造，其规划设计方案、施工验收规程、安全保障措施等，应当严格", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_8bd34c755d81_8 (e : Evidence) :
    review check_8bd34c755d81_8 e = .conforms ↔ aligned check_8bd34c755d81_8 e :=
  aligned_iff check_8bd34c755d81_8 e
example : tests check_8bd34c755d81_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
