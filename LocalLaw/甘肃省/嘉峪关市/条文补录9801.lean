import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第六十五条（节选）　建筑区划内，规划用于停放汽车的车位、车库的归属，由当事人通过出售、附赠或者出租等方式约定。
办理事项与权限核对
-/
def check_7aabbf2f887c_65 : Rule :=
  ⟨"建筑区划内，规划用于停放汽车的车位、车库的归属，", "当事人", none, "通过出售、附赠或者出租等方式约定", false⟩
theorem rule_7aabbf2f887c_65 (e : Evidence) :
    review check_7aabbf2f887c_65 e = seen check_7aabbf2f887c_65 ↔
    e.scope check_7aabbf2f887c_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7aabbf2f887c_65.principal = .yes ∧ e.competent check_7aabbf2f887c_65.principal check_7aabbf2f887c_65.act = .yes ∧
    partnerStatus check_7aabbf2f887c_65 e = .yes ∧ e.recorded check_7aabbf2f887c_65.act = .yes :=
  seen_iff check_7aabbf2f887c_65 e
example : tests check_7aabbf2f887c_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十条（节选）　对在黑山岩画保护、研究和文化创意产品开发等工作中作出突出贡献的公民、法人和其他组织，由市人民政府给予表彰、奖励。
办理事项与权限核对
-/
def check_15c215a38152_10 : Rule :=
  ⟨"对在黑山岩画保护、研究和文化创意产品开发等工作中作出突出贡献的公民、法人和其他组织，", "市人民政府", none, "给予表彰、奖励", false⟩
theorem rule_15c215a38152_10 (e : Evidence) :
    review check_15c215a38152_10 e = seen check_15c215a38152_10 ↔
    e.scope check_15c215a38152_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_15c215a38152_10.principal = .yes ∧ e.competent check_15c215a38152_10.principal check_15c215a38152_10.act = .yes ∧
    partnerStatus check_15c215a38152_10 e = .yes ∧ e.recorded check_15c215a38152_10.act = .yes :=
  seen_iff check_15c215a38152_10 e
example : tests check_15c215a38152_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
