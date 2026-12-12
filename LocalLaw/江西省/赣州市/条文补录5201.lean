import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十九条（节选）　市人民代表大会会议选举和通过人选的具体办法，由主席团依照有关法律法规的规定提出，大会全体会议通过。
两类引用要求核对
-/
def check_f0f6c9e5c15a_49 : Rule :=
  ⟨"市人民代表大会会议选举和通过人选的具体办法，由主席团", "依照有关法律法规的规定", .laws, (some .regulations), "提出，大会全体会议通过"⟩
theorem rule_f0f6c9e5c15a_49 (e : Evidence) :
    review check_f0f6c9e5c15a_49 e = .conforms ↔ aligned check_f0f6c9e5c15a_49 e :=
  aligned_iff check_f0f6c9e5c15a_49 e
example : tests check_f0f6c9e5c15a_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十三条（节选）　鼓励单位和个人参与崩岗治理、生态清洁小流域治理和水土保持示范园建设等水土流失综合治理，各级人民政府可以根据国家有关规定在资金、技术、税收等方面予以扶持。
单类引用要求核对
-/
def check_184970c0b804_23 : Rule :=
  ⟨"鼓励单位和个人参与崩岗治理、生态清洁小流域治理和水土保持示范园建设等水土流失综合治理，各级人民政府可以", "根据国家有关规定", .national, none, "在资金、技术、税收等方面予以扶持"⟩
theorem rule_184970c0b804_23 (e : Evidence) :
    review check_184970c0b804_23 e = .conforms ↔ aligned check_184970c0b804_23 e :=
  aligned_iff check_184970c0b804_23 e
example : tests check_184970c0b804_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
