import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十七条（节选）　归德府古城内开展大型群众性活动，其组织者应当事先制定保护方案，经市商丘古城保护主管部门同意，并依照有关法律、法规的规定办理相关手续。
两类引用要求核对
-/
def check_a385226236e7_27 : Rule :=
  ⟨"归德府古城内开展大型群众性活动，其组织者应当事先制定保护方案，经市商丘古城保护主管部门同意，并", "依照有关法律、法规的规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_a385226236e7_27 (e : Evidence) :
    review check_a385226236e7_27 e = .conforms ↔ aligned check_a385226236e7_27 e :=
  aligned_iff check_a385226236e7_27 e
example : tests check_a385226236e7_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第四十二条（节选）　情节严重的，依照有关法律、法规的规定，予以处罚。
两类引用要求核对
-/
def check_a385226236e7_42 : Rule :=
  ⟨"情节严重的，", "依照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_a385226236e7_42 (e : Evidence) :
    review check_a385226236e7_42 e = .conforms ↔ aligned check_a385226236e7_42 e :=
  aligned_iff check_a385226236e7_42 e
example : tests check_a385226236e7_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
