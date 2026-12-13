import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十三条（节选）　另行选举的时间由村民选举委员会确定。
办理事项与权限核对
-/
def check_dbf913d3f972_33 : Rule :=
  ⟨"另行选举的时间", "村民", none, "选举委员会确定", false⟩
theorem rule_dbf913d3f972_33 (e : Evidence) :
    review check_dbf913d3f972_33 e = seen check_dbf913d3f972_33 ↔
    e.scope check_dbf913d3f972_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dbf913d3f972_33.principal = .yes ∧ e.competent check_dbf913d3f972_33.principal check_dbf913d3f972_33.act = .yes ∧
    partnerStatus check_dbf913d3f972_33 e = .yes ∧ e.recorded check_dbf913d3f972_33.act = .yes :=
  seen_iff check_dbf913d3f972_33 e
example : tests check_dbf913d3f972_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
