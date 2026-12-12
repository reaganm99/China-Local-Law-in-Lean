import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第十条（节选）　市、旗（市、区）人民政府应当对在历史建筑保护工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_52afc730ab25_10 : Rule :=
  ⟨"市、旗（市、区）人民政府应当对在历史建筑保护工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_52afc730ab25_10 (e : Evidence) :
    review check_52afc730ab25_10 e = .conforms ↔ aligned check_52afc730ab25_10 e :=
  aligned_iff check_52afc730ab25_10 e
example : tests check_52afc730ab25_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
