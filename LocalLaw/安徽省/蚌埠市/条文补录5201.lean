import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十六条（节选）　居家养老服务机构按照国家和省有关规定享受税收优惠、行政事业性收费减免和建设补助、运营补贴。
两类引用要求核对
-/
def check_6bc60f43a4a2_26 : Rule :=
  ⟨"居家养老服务机构", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠、行政事业性收费减免和建设补助、运营补贴"⟩
theorem rule_6bc60f43a4a2_26 (e : Evidence) :
    review check_6bc60f43a4a2_26 e = .conforms ↔ aligned check_6bc60f43a4a2_26 e :=
  aligned_iff check_6bc60f43a4a2_26 e
example : tests check_6bc60f43a4a2_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第三条（节选）　景区内文物、宗教活动场所、烈士陵园的管理依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_71a5902281b4_3 : Rule :=
  ⟨"景区内文物、宗教活动场所、烈士陵园的管理", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_71a5902281b4_3 (e : Evidence) :
    review check_71a5902281b4_3 e = .conforms ↔ aligned check_71a5902281b4_3 e :=
  aligned_iff check_71a5902281b4_3 e
example : tests check_71a5902281b4_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
