import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十条（节选）　科技特派员在开展农村科技服务期间，对完成、转化职务科技成果作出重要贡献的，由科技成果完成单位按照《中华人民共和国促进科技成果转化法》和《福建省促进科技成果转化条例》等规定予以奖励。
办理事项与权限核对
-/
def check_1337f75b0e61_30 : Rule :=
  ⟨"科技特派员在开展农村科技服务期间，对完成、转化职务科技成果作出重要贡献的，", "科技成果完成单位", none, "按照《中华人民共和国促进科技成果转化法》和《福建省促进科技成果转化条例》等规定予以奖励", false⟩
theorem rule_1337f75b0e61_30 (e : Evidence) :
    review check_1337f75b0e61_30 e = seen check_1337f75b0e61_30 ↔
    e.scope check_1337f75b0e61_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1337f75b0e61_30.principal = .yes ∧ e.competent check_1337f75b0e61_30.principal check_1337f75b0e61_30.act = .yes ∧
    partnerStatus check_1337f75b0e61_30 e = .yes ∧ e.recorded check_1337f75b0e61_30.act = .yes :=
  seen_iff check_1337f75b0e61_30 e
example : tests check_1337f75b0e61_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
