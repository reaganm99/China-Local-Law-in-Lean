import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十八条（节选）　单位和个人从事道路、管道、供电、供水维修，园林施工，车辆清洁或者维修等活动产生的杂物、渣土、污水、污泥等废弃物，由作业单位及时清理。
办理事项与权限核对
-/
def check_b10c271d7b12_38 : Rule :=
  ⟨"单位和个人从事道路、管道、供电、供水维修，园林施工，车辆清洁或者维修等活动产生的杂物、渣土、污水、污泥等废弃物，", "作业单位", none, "及时清理", false⟩
theorem rule_b10c271d7b12_38 (e : Evidence) :
    review check_b10c271d7b12_38 e = seen check_b10c271d7b12_38 ↔
    e.scope check_b10c271d7b12_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b10c271d7b12_38.principal = .yes ∧ e.competent check_b10c271d7b12_38.principal check_b10c271d7b12_38.act = .yes ∧
    partnerStatus check_b10c271d7b12_38 e = .yes ∧ e.recorded check_b10c271d7b12_38.act = .yes :=
  seen_iff check_b10c271d7b12_38 e
example : tests check_b10c271d7b12_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
