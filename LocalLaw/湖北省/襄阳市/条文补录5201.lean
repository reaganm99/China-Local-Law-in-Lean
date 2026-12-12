import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第三十一条（节选）　襄阳古城保护范围内开展影视拍摄、大型公益活动、群众文化活动以及户外商业活动等，应当在活动方案中明确消防安全、环境卫生等保护措施，经襄阳古城管理委员会会同有关部门批准，并依照有关法律、法规规定办理相关手续；
两类引用要求核对
-/
def check_afa446c5bbe6_31 : Rule :=
  ⟨"襄阳古城保护范围内开展影视拍摄、大型公益活动、群众文化活动以及户外商业活动等，应当在活动方案中明确消防安全、环境卫生等保护措施，经襄阳古城管理委员会会同有关部门批准，并", "依照有关法律、法规规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_afa446c5bbe6_31 (e : Evidence) :
    review check_afa446c5bbe6_31 e = .conforms ↔ aligned check_afa446c5bbe6_31 e :=
  aligned_iff check_afa446c5bbe6_31 e
example : tests check_afa446c5bbe6_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第二十三条（节选）　向污水集中处理设施排放工业废水的，应当按照国家规定进行预处理，达到集中处理设施处理工艺要求后，方可排放。
单类引用要求核对
-/
def check_44290cc1c61a_23 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "按照国家规定", .national, none, "进行预处理，达到集中处理设施处理工艺要求后，方可排放"⟩
theorem rule_44290cc1c61a_23 (e : Evidence) :
    review check_44290cc1c61a_23 e = .conforms ↔ aligned check_44290cc1c61a_23 e :=
  aligned_iff check_44290cc1c61a_23 e
example : tests check_44290cc1c61a_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
