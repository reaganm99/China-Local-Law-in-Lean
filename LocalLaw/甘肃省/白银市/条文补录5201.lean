import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十三条（节选）　城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，依照有关法律规定办理。
单类引用要求核对
-/
def check_096385870b5a_13 : Rule :=
  ⟨"城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，", "依照有关法律规定", .laws, none, "办理"⟩
theorem rule_096385870b5a_13 (e : Evidence) :
    review check_096385870b5a_13 e = .conforms ↔ aligned check_096385870b5a_13 e :=
  aligned_iff check_096385870b5a_13 e
example : tests check_096385870b5a_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
