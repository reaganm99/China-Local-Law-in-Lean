import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十五条（节选）　常务委员会举行会议前，市人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当围绕议题开展调查研究，并邀请市人民代表大会代表参加。
同案两步履行核对
-/
def check_a5cd4a92aa86_15 : Rule :=
  ⟨"常务委员会举行会议前，市人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当", "围绕议题开展调查研究", "并", "邀请市人民代表大会代表参加", .must⟩
theorem rule_a5cd4a92aa86_15 (e : Evidence) :
    review check_a5cd4a92aa86_15 e = .met ↔ complete check_a5cd4a92aa86_15 e :=
  met_iff check_a5cd4a92aa86_15 e
example : tests check_a5cd4a92aa86_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十八条（节选）　消防、电力、通信、邮政、供水、供气、供氧、有线电视等公共设施，应当按照有关规定设置，并符合城市容貌标准。
同案两步履行核对
-/
def check_758078a36296_18 : Rule :=
  ⟨"消防、电力、通信、邮政、供水、供气、供氧、有线电视等公共设施，应当", "按照有关规定设置", "并", "符合城市容貌标准", .must⟩
theorem rule_758078a36296_18 (e : Evidence) :
    review check_758078a36296_18 e = .met ↔ complete check_758078a36296_18 e :=
  met_iff check_758078a36296_18 e
example : tests check_758078a36296_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十八条（节选）　货运车辆运输的液体、散装货物，应当密封、包扎、覆盖，不得泄漏、遗撒。
同案履行及禁止核对
-/
def check_758078a36296_38 : Rule :=
  ⟨"货运车辆运输的液体、散装货物，应当", "密封、包扎、覆盖", "不得", "泄漏、遗撒", .mustNot⟩
theorem rule_758078a36296_38 (e : Evidence) :
    review check_758078a36296_38 e = .met ↔ complete check_758078a36296_38 e :=
  met_iff check_758078a36296_38 e
example : tests check_758078a36296_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
