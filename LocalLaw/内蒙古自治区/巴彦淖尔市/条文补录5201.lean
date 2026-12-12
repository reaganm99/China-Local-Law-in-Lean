import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十一条（节选）　跨旗县区饮用水水源保护区的划定，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_53f7e8d3f7b3_11 : Rule :=
  ⟨"跨旗县区饮用水水源保护区的划定，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_53f7e8d3f7b3_11 (e : Evidence) :
    review check_53f7e8d3f7b3_11 e = .conforms ↔ aligned check_53f7e8d3f7b3_11 e :=
  aligned_iff check_53f7e8d3f7b3_11 e
example : tests check_53f7e8d3f7b3_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
