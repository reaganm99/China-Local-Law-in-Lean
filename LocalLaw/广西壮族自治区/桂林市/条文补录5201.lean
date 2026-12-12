import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第十八条（节选）　具体程序由市人民政府依照有关法律、法规的规定制定并公布实施。
两类引用要求核对
-/
def check_fdd725fcc9f1_18 : Rule :=
  ⟨"具体程序由市人民政府", "依照有关法律、法规的规定", .laws, (some .regulations), "制定并公布实施"⟩
theorem rule_fdd725fcc9f1_18 (e : Evidence) :
    review check_fdd725fcc9f1_18 e = .conforms ↔ aligned check_fdd725fcc9f1_18 e :=
  aligned_iff check_fdd725fcc9f1_18 e
example : tests check_fdd725fcc9f1_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
