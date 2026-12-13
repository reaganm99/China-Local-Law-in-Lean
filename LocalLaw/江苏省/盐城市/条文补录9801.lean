import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十五条（节选）　养犬管理的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_cee220edd7db_15 : Rule :=
  ⟨"养犬管理的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_cee220edd7db_15 (e : Evidence) :
    review check_cee220edd7db_15 e = seen check_cee220edd7db_15 ↔
    e.scope check_cee220edd7db_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cee220edd7db_15.principal = .yes ∧ e.competent check_cee220edd7db_15.principal check_cee220edd7db_15.act = .yes ∧
    partnerStatus check_cee220edd7db_15 e = .yes ∧ e.recorded check_cee220edd7db_15.act = .yes :=
  seen_iff check_cee220edd7db_15 e
example : tests check_cee220edd7db_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四十二条（节选）　本市行政区域内的海岸线由市人民政府根据国家有关标准和规定依法划定并公布。
办理事项与权限核对
-/
def check_621d53efe274_42 : Rule :=
  ⟨"本市行政区域内的海岸线", "市人民政府", none, "根据国家有关标准和规定依法划定并公布", false⟩
theorem rule_621d53efe274_42 (e : Evidence) :
    review check_621d53efe274_42 e = seen check_621d53efe274_42 ↔
    e.scope check_621d53efe274_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_621d53efe274_42.principal = .yes ∧ e.competent check_621d53efe274_42.principal check_621d53efe274_42.act = .yes ∧
    partnerStatus check_621d53efe274_42 e = .yes ∧ e.recorded check_621d53efe274_42.act = .yes :=
  seen_iff check_621d53efe274_42 e
example : tests check_621d53efe274_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
