import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十条（节选）　历史城区、历史文化街区、名镇名村和传统风貌建筑区及其范围内的文物建筑，以及经市、县人民政府确定的历史建筑，由市人民政府直接纳入保护名录。
办理事项与权限核对
-/
def check_05671ee0ffd9_20 : Rule :=
  ⟨"历史城区、历史文化街区、名镇名村和传统风貌建筑区及其范围内的文物建筑，以及经市、县人民政府确定的历史建筑，", "市人民政府", none, "直接纳入保护名录", false⟩
theorem rule_05671ee0ffd9_20 (e : Evidence) :
    review check_05671ee0ffd9_20 e = seen check_05671ee0ffd9_20 ↔
    e.scope check_05671ee0ffd9_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_05671ee0ffd9_20.principal = .yes ∧ e.competent check_05671ee0ffd9_20.principal check_05671ee0ffd9_20.act = .yes ∧
    partnerStatus check_05671ee0ffd9_20 e = .yes ∧ e.recorded check_05671ee0ffd9_20.act = .yes :=
  seen_iff check_05671ee0ffd9_20 e
example : tests check_05671ee0ffd9_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四十七条（节选）　社会服务的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_7271edafc76c_47 : Rule :=
  ⟨"社会服务的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_7271edafc76c_47 (e : Evidence) :
    review check_7271edafc76c_47 e = seen check_7271edafc76c_47 ↔
    e.scope check_7271edafc76c_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7271edafc76c_47.principal = .yes ∧ e.competent check_7271edafc76c_47.principal check_7271edafc76c_47.act = .yes ∧
    partnerStatus check_7271edafc76c_47 e = .yes ∧ e.recorded check_7271edafc76c_47.act = .yes :=
  seen_iff check_7271edafc76c_47 e
example : tests check_7271edafc76c_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
