import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十五条（节选）　新建、改建、扩建供热工程应当按照国家规定采用节能环保新技术、新工艺、新材料、新设备，严禁使用国家明令淘汰的材料和设备。
单类引用要求核对
-/
def check_6b3f4aedbbce_15 : Rule :=
  ⟨"新建、改建、扩建供热工程应当", "按照国家规定", .national, none, "采用节能环保新技术、新工艺、新材料、新设备，严禁使用国家明令淘汰的材料和设备"⟩
theorem rule_6b3f4aedbbce_15 (e : Evidence) :
    review check_6b3f4aedbbce_15 e = .conforms ↔ aligned check_6b3f4aedbbce_15 e :=
  aligned_iff check_6b3f4aedbbce_15 e
example : tests check_6b3f4aedbbce_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
