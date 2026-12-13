import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三条（节选）　本市城市建成区的范围，由市人民政府划定和调整，并向社会公布。
办理事项与权限核对
-/
def check_c97512fdbe0e_3 : Rule :=
  ⟨"本市城市建成区的范围，", "市人民政府", none, "划定和调整，并向社会公布", false⟩
theorem rule_c97512fdbe0e_3 (e : Evidence) :
    review check_c97512fdbe0e_3 e = seen check_c97512fdbe0e_3 ↔
    e.scope check_c97512fdbe0e_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c97512fdbe0e_3.principal = .yes ∧ e.competent check_c97512fdbe0e_3.principal check_c97512fdbe0e_3.act = .yes ∧
    partnerStatus check_c97512fdbe0e_3 e = .yes ∧ e.recorded check_c97512fdbe0e_3.act = .yes :=
  seen_iff check_c97512fdbe0e_3 e
example : tests check_c97512fdbe0e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
