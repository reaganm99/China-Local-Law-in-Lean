import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十条（节选）　居民委员会设若干居民小组，小组长由本组居民推选。
办理事项与权限核对
-/
def check_caba268d0afc_20 : Rule :=
  ⟨"居民委员会设若干居民小组，小组长", "本组居民", none, "推选", false⟩
theorem rule_caba268d0afc_20 (e : Evidence) :
    review check_caba268d0afc_20 e = seen check_caba268d0afc_20 ↔
    e.scope check_caba268d0afc_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_caba268d0afc_20.principal = .yes ∧ e.competent check_caba268d0afc_20.principal check_caba268d0afc_20.act = .yes ∧
    partnerStatus check_caba268d0afc_20 e = .yes ∧ e.recorded check_caba268d0afc_20.act = .yes :=
  seen_iff check_caba268d0afc_20 e
example : tests check_caba268d0afc_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第五条（节选）　具体办法由油气田所在地县级以上人民政府制定。
办理事项与权限核对
-/
def check_99e94f673fd2_5 : Rule :=
  ⟨"具体办法", "油气田所在地县级以上人民政府", none, "制定", false⟩
theorem rule_99e94f673fd2_5 (e : Evidence) :
    review check_99e94f673fd2_5 e = seen check_99e94f673fd2_5 ↔
    e.scope check_99e94f673fd2_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_99e94f673fd2_5.principal = .yes ∧ e.competent check_99e94f673fd2_5.principal check_99e94f673fd2_5.act = .yes ∧
    partnerStatus check_99e94f673fd2_5 e = .yes ∧ e.recorded check_99e94f673fd2_5.act = .yes :=
  seen_iff check_99e94f673fd2_5 e
example : tests check_99e94f673fd2_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
