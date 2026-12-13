import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十二条（节选）　被征收房屋及其附属物的价值、用于产权调换房屋的价值、被征收房屋室内装饰装修的价值，由评估机构按照《国有土地上房屋征收评估办法》评估确定。
办理事项与权限核对
-/
def check_8504fb5c92d5_22 : Rule :=
  ⟨"被征收房屋及其附属物的价值、用于产权调换房屋的价值、被征收房屋室内装饰装修的价值，", "评估机构", none, "按照《国有土地上房屋征收评估办法》评估确定", false⟩
theorem rule_8504fb5c92d5_22 (e : Evidence) :
    review check_8504fb5c92d5_22 e = seen check_8504fb5c92d5_22 ↔
    e.scope check_8504fb5c92d5_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8504fb5c92d5_22.principal = .yes ∧ e.competent check_8504fb5c92d5_22.principal check_8504fb5c92d5_22.act = .yes ∧
    partnerStatus check_8504fb5c92d5_22 e = .yes ∧ e.recorded check_8504fb5c92d5_22.act = .yes :=
  seen_iff check_8504fb5c92d5_22 e
example : tests check_8504fb5c92d5_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十四条（节选）　征收补偿协议示范文本由市房屋征收部门统一印制。
办理事项与权限核对
-/
def check_8504fb5c92d5_54 : Rule :=
  ⟨"征收补偿协议示范文本", "市房屋征收部门", none, "统一印制", false⟩
theorem rule_8504fb5c92d5_54 (e : Evidence) :
    review check_8504fb5c92d5_54 e = seen check_8504fb5c92d5_54 ↔
    e.scope check_8504fb5c92d5_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8504fb5c92d5_54.principal = .yes ∧ e.competent check_8504fb5c92d5_54.principal check_8504fb5c92d5_54.act = .yes ∧
    partnerStatus check_8504fb5c92d5_54 e = .yes ∧ e.recorded check_8504fb5c92d5_54.act = .yes :=
  seen_iff check_8504fb5c92d5_54 e
example : tests check_8504fb5c92d5_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十条（节选）　划定的护堤地由河道主管部门统一规划、使用和管理。
办理事项与权限核对
-/
def check_1730cf77969b_20 : Rule :=
  ⟨"划定的护堤地", "河道主管部门", none, "统一规划、使用和管理", false⟩
theorem rule_1730cf77969b_20 (e : Evidence) :
    review check_1730cf77969b_20 e = seen check_1730cf77969b_20 ↔
    e.scope check_1730cf77969b_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1730cf77969b_20.principal = .yes ∧ e.competent check_1730cf77969b_20.principal check_1730cf77969b_20.act = .yes ∧
    partnerStatus check_1730cf77969b_20 e = .yes ∧ e.recorded check_1730cf77969b_20.act = .yes :=
  seen_iff check_1730cf77969b_20 e
example : tests check_1730cf77969b_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
