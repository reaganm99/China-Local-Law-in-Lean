import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第二十条（节选）　市、县（市、区）人民政府对在孝文化资源保护传承工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表扬、奖励。
两类引用要求核对
-/
def check_14dd5fec70dc_20 : Rule :=
  ⟨"市、县（市、区）人民政府对在孝文化资源保护传承工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表扬、奖励"⟩
theorem rule_14dd5fec70dc_20 (e : Evidence) :
    review check_14dd5fec70dc_20 e = .conforms ↔ aligned check_14dd5fec70dc_20 e :=
  aligned_iff check_14dd5fec70dc_20 e
example : tests check_14dd5fec70dc_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
