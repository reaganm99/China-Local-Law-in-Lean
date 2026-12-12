import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第四十六条（节选）　高速公路、国道、省道、县道、乡道两侧一定范围内的户外广告设施规划与管理，依照有关法律法规规定执行。
两类引用要求核对
-/
def check_4b2525276af1_46 : Rule :=
  ⟨"高速公路、国道、省道、县道、乡道两侧一定范围内的户外广告设施规划与管理，", "依照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_4b2525276af1_46 (e : Evidence) :
    review check_4b2525276af1_46 e = .conforms ↔ aligned check_4b2525276af1_46 e :=
  aligned_iff check_4b2525276af1_46 e
example : tests check_4b2525276af1_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
