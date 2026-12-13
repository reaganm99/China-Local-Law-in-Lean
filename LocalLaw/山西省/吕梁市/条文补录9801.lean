import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十六条（节选）　尚未出售或者尚未交付给业主的房屋，物业费由建设单位承担。
办理事项与权限核对
-/
def check_704841aea4cf_36 : Rule :=
  ⟨"尚未出售或者尚未交付给业主的房屋，物业费", "建设单位", none, "承担", false⟩
theorem rule_704841aea4cf_36 (e : Evidence) :
    review check_704841aea4cf_36 e = seen check_704841aea4cf_36 ↔
    e.scope check_704841aea4cf_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_704841aea4cf_36.principal = .yes ∧ e.competent check_704841aea4cf_36.principal check_704841aea4cf_36.act = .yes ∧
    partnerStatus check_704841aea4cf_36 e = .yes ∧ e.recorded check_704841aea4cf_36.act = .yes :=
  seen_iff check_704841aea4cf_36 e
example : tests check_704841aea4cf_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十九条（节选）　古树名木死亡的，由相应古树名木主管部门予以注销。
办理事项与权限核对
-/
def check_b1187f136563_29 : Rule :=
  ⟨"古树名木死亡的，", "相应古树名木主管部门", none, "予以注销", false⟩
theorem rule_b1187f136563_29 (e : Evidence) :
    review check_b1187f136563_29 e = seen check_b1187f136563_29 ↔
    e.scope check_b1187f136563_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b1187f136563_29.principal = .yes ∧ e.competent check_b1187f136563_29.principal check_b1187f136563_29.act = .yes ∧
    partnerStatus check_b1187f136563_29 e = .yes ∧ e.recorded check_b1187f136563_29.act = .yes :=
  seen_iff check_b1187f136563_29 e
example : tests check_b1187f136563_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
