import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十二条（节选）　养老服务从业人员和从事养老服务的社区工作者定期参加相关技能培训和鉴定的，按照规定享受技能提升培训补贴。
明列依据与办理记录核对
-/
def check_b2f8fe3a0bd9_52 : Rule :=
  ⟨"养老服务从业人员和从事养老服务的社区工作者定期参加相关技能培训和鉴定的，", .record, .rule, "按照规定", "享受技能提升培训补贴"⟩
theorem rule_b2f8fe3a0bd9_52 (e : Evidence) :
    review check_b2f8fe3a0bd9_52 e = .matched ↔ confirmed check_b2f8fe3a0bd9_52 e :=
  matched_iff check_b2f8fe3a0bd9_52 e
example : tests check_b2f8fe3a0bd9_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其文化主管部门应当根据需要，在博物馆、文化馆、群艺馆、图书馆等公共文化机构内设立展室，
实际情况和需要核对
-/
def check_d3e36e1a80fc_23 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化主管部门", .duty, .need, "根据需要", "在博物馆、文化馆、群艺馆、图书馆等公共文化机构内设立展室"⟩
theorem rule_d3e36e1a80fc_23 (e : Evidence) :
    review check_d3e36e1a80fc_23 e = .matched ↔ confirmed check_d3e36e1a80fc_23 e :=
  matched_iff check_d3e36e1a80fc_23 e
example : tests check_d3e36e1a80fc_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
