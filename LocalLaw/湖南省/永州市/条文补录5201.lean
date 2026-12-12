import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第一条（节选）　为了规范全市网格化服务管理工作，根据有关法律、法规规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_1fbc785466e6_1 : Rule :=
  ⟨"为了规范全市网格化服务管理工作，", "根据有关法律、法规规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_1fbc785466e6_1 (e : Evidence) :
    review check_1fbc785466e6_1 e = .conforms ↔ aligned check_1fbc785466e6_1 e :=
  aligned_iff check_1fbc785466e6_1 e
example : tests check_1fbc785466e6_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护人民群众身体健康，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_0c2142efe1a9_1 : Rule :=
  ⟨"为了加强饮用水水源地保护，保障饮用水安全，维护人民群众身体健康，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_0c2142efe1a9_1 (e : Evidence) :
    review check_0c2142efe1a9_1 e = .conforms ↔ aligned check_0c2142efe1a9_1 e :=
  aligned_iff check_0c2142efe1a9_1 e
example : tests check_0c2142efe1a9_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
