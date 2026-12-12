import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十三条（节选）　居民饲养犬、猫等宠物应当遵守有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_1a2c3b94b74e_33 : Rule :=
  ⟨"居民饲养犬、猫等宠物应当", "遵守有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_1a2c3b94b74e_33 (e : Evidence) :
    review check_1a2c3b94b74e_33 e = .met ↔ complete check_1a2c3b94b74e_33 e :=
  met_iff check_1a2c3b94b74e_33 e
example : tests check_1a2c3b94b74e_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十六条（节选）　餐饮服务经营人和国家机关、企业事业单位食堂等应当将厨余垃圾交由具备相应资质条件的单位收集、运输和处置，不得随意倾倒或者与其他垃圾混倒。
同案履行及禁止核对
-/
def check_1a2c3b94b74e_36 : Rule :=
  ⟨"餐饮服务经营人和国家机关、企业事业单位食堂等应当", "将厨余垃圾交由具备相应资质条件的单位收集、运输和处置", "不得", "随意倾倒或者与其他垃圾混倒", .mustNot⟩
theorem rule_1a2c3b94b74e_36 (e : Evidence) :
    review check_1a2c3b94b74e_36 e = .met ↔ complete check_1a2c3b94b74e_36 e :=
  met_iff check_1a2c3b94b74e_36 e
example : tests check_1a2c3b94b74e_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十七条（节选）　在涠洲岛历史文化街区、历史文化名村范围内依法新建、改建、扩建建（构）筑物的，其体量、造型和色彩应当体现古镇古村的建筑风格和特色，并与周边生态景观相协调。
同案两步履行核对
-/
def check_f3bf2095b7ad_37 : Rule :=
  ⟨"在涠洲岛历史文化街区、历史文化名村范围内依法新建、改建、扩建建（构）筑物的，其体量、造型和色彩应当", "体现古镇古村的建筑风格和特色", "并", "与周边生态景观相协调", .must⟩
theorem rule_f3bf2095b7ad_37 (e : Evidence) :
    review check_f3bf2095b7ad_37 e = .met ↔ complete check_f3bf2095b7ad_37 e :=
  met_iff check_f3bf2095b7ad_37 e
example : tests check_f3bf2095b7ad_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
