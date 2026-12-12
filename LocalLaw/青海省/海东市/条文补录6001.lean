import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十九条（节选）　单位和个人实施生产性保护，应当保持传统工艺流程的真实性、整体性和传承性，不得擅自改变其传统生产方式、传统工艺流程和核心技艺。
同案履行及禁止核对
-/
def check_1d37096abfea_49 : Rule :=
  ⟨"单位和个人实施生产性保护，应当", "保持传统工艺流程的真实性、整体性和传承性", "不得", "擅自改变其传统生产方式、传统工艺流程和核心技艺", .mustNot⟩
theorem rule_1d37096abfea_49 (e : Evidence) :
    review check_1d37096abfea_49 e = .met ↔ complete check_1d37096abfea_49 e :=
  met_iff check_1d37096abfea_49 e
example : tests check_1d37096abfea_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十六条（节选）　村民饲养家畜家禽应当按照有关规定及时对畜禽尸体、粪便、污水等进行收集、贮存、清运，并进行无害化处理。
同案两步履行核对
-/
def check_8935f8495fab_26 : Rule :=
  ⟨"村民饲养家畜家禽应当", "按照有关规定及时对畜禽尸体、粪便、污水等进行收集、贮存、清运", "并", "进行无害化处理", .must⟩
theorem rule_8935f8495fab_26 (e : Evidence) :
    review check_8935f8495fab_26 e = .met ↔ complete check_8935f8495fab_26 e :=
  met_iff check_8935f8495fab_26 e
example : tests check_8935f8495fab_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
