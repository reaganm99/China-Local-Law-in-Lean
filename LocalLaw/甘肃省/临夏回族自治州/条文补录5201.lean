import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十九条（节选）　建筑物及其附属设施的维修资金的缴存、归集、使用、管理、审计和监督，严格按照国家规定执行。
单类引用要求核对
-/
def check_964f80f2700f_49 : Rule :=
  ⟨"建筑物及其附属设施的维修资金的缴存、归集、使用、管理、审计和监督，严格", "按照国家规定", .national, none, "执行"⟩
theorem rule_964f80f2700f_49 (e : Evidence) :
    review check_964f80f2700f_49 e = .conforms ↔ aligned check_964f80f2700f_49 e :=
  aligned_iff check_964f80f2700f_49 e
example : tests check_964f80f2700f_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
