import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二条（节选）　古树名木和城市规划区内有关法律、法规规定由林业行政主管部门等管理的绿化工作，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_118ab32d3244_2 : Rule :=
  ⟨"古树名木和城市规划区内有关法律、法规规定由林业行政主管部门等管理的绿化工作，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_118ab32d3244_2 (e : Evidence) :
    review check_118ab32d3244_2 e = .conforms ↔ aligned check_118ab32d3244_2 e :=
  aligned_iff check_118ab32d3244_2 e
example : tests check_118ab32d3244_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
