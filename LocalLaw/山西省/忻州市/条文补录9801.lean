import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十五条（节选）　代表在代表大会各种会议上的发言，经本人同意，由大会秘书处通过简报印发代表。
办理事项与权限核对
-/
def check_7984eee300de_65 : Rule :=
  ⟨"代表在代表大会各种会议上的发言，经本人同意，", "大会秘书处", none, "通过简报印发代表", false⟩
theorem rule_7984eee300de_65 (e : Evidence) :
    review check_7984eee300de_65 e = seen check_7984eee300de_65 ↔
    e.scope check_7984eee300de_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7984eee300de_65.principal = .yes ∧ e.competent check_7984eee300de_65.principal check_7984eee300de_65.act = .yes ∧
    partnerStatus check_7984eee300de_65 e = .yes ∧ e.recorded check_7984eee300de_65.act = .yes :=
  seen_iff check_7984eee300de_65 e
example : tests check_7984eee300de_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十九条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_d7404f1a78c8_39 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_d7404f1a78c8_39 (e : Evidence) :
    review check_d7404f1a78c8_39 e = seen check_d7404f1a78c8_39 ↔
    e.scope check_d7404f1a78c8_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d7404f1a78c8_39.principal = .yes ∧ e.competent check_d7404f1a78c8_39.principal check_d7404f1a78c8_39.act = .yes ∧
    partnerStatus check_d7404f1a78c8_39 e = .yes ∧ e.recorded check_d7404f1a78c8_39.act = .yes :=
  seen_iff check_d7404f1a78c8_39 e
example : tests check_d7404f1a78c8_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会制定的法规，由市人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_d7404f1a78c8_67 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", "市人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_d7404f1a78c8_67 (e : Evidence) :
    review check_d7404f1a78c8_67 e = seen check_d7404f1a78c8_67 ↔
    e.scope check_d7404f1a78c8_67.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d7404f1a78c8_67.principal = .yes ∧ e.competent check_d7404f1a78c8_67.principal check_d7404f1a78c8_67.act = .yes ∧
    partnerStatus check_d7404f1a78c8_67 e = .yes ∧ e.recorded check_d7404f1a78c8_67.act = .yes :=
  seen_iff check_d7404f1a78c8_67 e
example : tests check_d7404f1a78c8_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
