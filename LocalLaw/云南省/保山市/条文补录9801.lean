import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第四条（节选）　核心保护区、建设控制区、风貌协调区的具体范围由腾冲市人民政府划定、公布并设立统一的标志牌。
办理事项与权限核对
-/
def check_28c0b26859f3_4 : Rule :=
  ⟨"核心保护区、建设控制区、风貌协调区的具体范围", "腾冲市人民政府", none, "划定、公布并设立统一的标志牌", false⟩
theorem rule_28c0b26859f3_4 (e : Evidence) :
    review check_28c0b26859f3_4 e = seen check_28c0b26859f3_4 ↔
    e.scope check_28c0b26859f3_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_28c0b26859f3_4.principal = .yes ∧ e.competent check_28c0b26859f3_4.principal check_28c0b26859f3_4.act = .yes ∧
    partnerStatus check_28c0b26859f3_4 e = .yes ∧ e.recorded check_28c0b26859f3_4.act = .yes :=
  seen_iff check_28c0b26859f3_4 e
example : tests check_28c0b26859f3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第八条（节选）　对在遗址保护工作中做出突出贡献的，由市、县人民政府及其文物行政主管部门给予精神鼓励或者物质奖励。
办理事项与权限核对
-/
def check_43f55ebdc6cc_8 : Rule :=
  ⟨"对在遗址保护工作中做出突出贡献的，", "市、县人民政府及其文物行政主管部门", none, "给予精神鼓励或者物质奖励", false⟩
theorem rule_43f55ebdc6cc_8 (e : Evidence) :
    review check_43f55ebdc6cc_8 e = seen check_43f55ebdc6cc_8 ↔
    e.scope check_43f55ebdc6cc_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_43f55ebdc6cc_8.principal = .yes ∧ e.competent check_43f55ebdc6cc_8.principal check_43f55ebdc6cc_8.act = .yes ∧
    partnerStatus check_43f55ebdc6cc_8 e = .yes ∧ e.recorded check_43f55ebdc6cc_8.act = .yes :=
  seen_iff check_43f55ebdc6cc_8 e
example : tests check_43f55ebdc6cc_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
