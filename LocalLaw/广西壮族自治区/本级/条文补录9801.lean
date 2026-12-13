import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十一条（节选）　自治区人民代表大会常务委员会组成人员，自治区主席、副主席，自治区监察委员会主任，自治区高级人民法院院长和自治区人民检察院检察长，由自治区人民代表大会依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规规定提名和选举。
办理事项与权限核对
-/
def check_b0c84ee8f95e_41 : Rule :=
  ⟨"自治区人民代表大会常务委员会组成人员，自治区主席、副主席，自治区监察委员会主任，自治区高级人民法院院长和自治区人民检察院检察长，", "自治区人民代表大会", none, "依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规规定提名和选举", false⟩
theorem rule_b0c84ee8f95e_41 (e : Evidence) :
    review check_b0c84ee8f95e_41 e = seen check_b0c84ee8f95e_41 ↔
    e.scope check_b0c84ee8f95e_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b0c84ee8f95e_41.principal = .yes ∧ e.competent check_b0c84ee8f95e_41.principal check_b0c84ee8f95e_41.act = .yes ∧
    partnerStatus check_b0c84ee8f95e_41 e = .yes ∧ e.recorded check_b0c84ee8f95e_41.act = .yes :=
  seen_iff check_b0c84ee8f95e_41 e
example : tests check_b0c84ee8f95e_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
