import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二十二条（节选）　青木川名镇保护范围内开展影视拍摄、大型公益活动、群众文化活动以及户外商业活动等，应当在活动方案中明确消防安全、环境卫生等保护措施，经青木川镇人民政府会同有关部门批准，并依照有关法律法规规定办理相关手续；
两类引用要求核对
-/
def check_eba5f5834ae0_22 : Rule :=
  ⟨"青木川名镇保护范围内开展影视拍摄、大型公益活动、群众文化活动以及户外商业活动等，应当在活动方案中明确消防安全、环境卫生等保护措施，经青木川镇人民政府会同有关部门批准，并", "依照有关法律法规规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_eba5f5834ae0_22 (e : Evidence) :
    review check_eba5f5834ae0_22 e = .conforms ↔ aligned check_eba5f5834ae0_22 e :=
  aligned_iff check_eba5f5834ae0_22 e
example : tests check_eba5f5834ae0_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
