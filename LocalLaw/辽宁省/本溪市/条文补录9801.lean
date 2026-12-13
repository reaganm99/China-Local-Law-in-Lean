import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十六条（节选）　擅自设立殡仪服务单位或擅自从事遗体运送业务的，由县以上民政部门予以取缔。
办理事项与权限核对
-/
def check_8e4aec44149c_46 : Rule :=
  ⟨"擅自设立殡仪服务单位或擅自从事遗体运送业务的，", "县以上民政部门", none, "予以取缔", false⟩
theorem rule_8e4aec44149c_46 (e : Evidence) :
    review check_8e4aec44149c_46 e = seen check_8e4aec44149c_46 ↔
    e.scope check_8e4aec44149c_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8e4aec44149c_46.principal = .yes ∧ e.competent check_8e4aec44149c_46.principal check_8e4aec44149c_46.act = .yes ∧
    partnerStatus check_8e4aec44149c_46 e = .yes ∧ e.recorded check_8e4aec44149c_46.act = .yes :=
  seen_iff check_8e4aec44149c_46 e
example : tests check_8e4aec44149c_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
