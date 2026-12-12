import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十一条（节选）　风景区和风景协调区内的建设活动，应当符合风景区规划，并经风景区管理机构审核后，依照有关法律、法规的规定办理审批手续方可实施。
两类引用要求核对
-/
def check_44669932dc69_11 : Rule :=
  ⟨"风景区和风景协调区内的建设活动，应当符合风景区规划，并经风景区管理机构审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理审批手续方可实施"⟩
theorem rule_44669932dc69_11 (e : Evidence) :
    review check_44669932dc69_11 e = .conforms ↔ aligned check_44669932dc69_11 e :=
  aligned_iff check_44669932dc69_11 e
example : tests check_44669932dc69_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十二条（节选）　在风景区内设置、张贴商业广告，举办大型游乐及其他影响生态和景观的活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准。
两类引用要求核对
-/
def check_44669932dc69_22 : Rule :=
  ⟨"在风景区内设置、张贴商业广告，举办大型游乐及其他影响生态和景观的活动，应当经风景区管理机构审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "报有关主管部门批准"⟩
theorem rule_44669932dc69_22 (e : Evidence) :
    review check_44669932dc69_22 e = .conforms ↔ aligned check_44669932dc69_22 e :=
  aligned_iff check_44669932dc69_22 e
example : tests check_44669932dc69_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
