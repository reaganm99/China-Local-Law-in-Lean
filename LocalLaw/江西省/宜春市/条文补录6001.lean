import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二十二条（节选）　明月山管委会应当推广地热水智慧水务和节能节水技术，加强节约用水宣传。
并列行动分别核对
-/
def check_5d64c4002b64_22 : Rule :=
  ⟨"明月山管委会应当", "推广地热水智慧水务和节能节水技术", "", "加强节约用水宣传", .must⟩
theorem rule_5d64c4002b64_22 (e : Evidence) :
    review check_5d64c4002b64_22 e = .met ↔ complete check_5d64c4002b64_22 e :=
  met_iff check_5d64c4002b64_22 e
example : tests check_5d64c4002b64_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三十一条（节选）　意见不一致的，市人民政府和宜春明月山管委会应当通过协调机制沟通研究，并向省人民政府报告有关情况。
同案两步履行核对
-/
def check_18a097ee3813_31 : Rule :=
  ⟨"意见不一致的，市人民政府和宜春明月山管委会应当", "通过协调机制沟通研究", "并", "向省人民政府报告有关情况", .must⟩
theorem rule_18a097ee3813_31 (e : Evidence) :
    review check_18a097ee3813_31 e = .met ↔ complete check_18a097ee3813_31 e :=
  met_iff check_18a097ee3813_31 e
example : tests check_18a097ee3813_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
