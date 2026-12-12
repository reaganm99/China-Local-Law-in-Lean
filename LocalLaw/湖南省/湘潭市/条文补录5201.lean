import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十九条（节选）　灌区工程供水价格按供水对象分为农业用水和非农业用水，用水价格应当按照国家和省有关规定，由有管理权限的价格主管部门依法制定。
两类引用要求核对
-/
def check_21aae30947d7_29 : Rule :=
  ⟨"灌区工程供水价格按供水对象分为农业用水和非农业用水，用水价格应当", "按照国家和省有关规定", .national, (some .provincial), "由有管理权限的价格主管部门依法制定"⟩
theorem rule_21aae30947d7_29 (e : Evidence) :
    review check_21aae30947d7_29 e = .conforms ↔ aligned check_21aae30947d7_29 e :=
  aligned_iff check_21aae30947d7_29 e
example : tests check_21aae30947d7_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
