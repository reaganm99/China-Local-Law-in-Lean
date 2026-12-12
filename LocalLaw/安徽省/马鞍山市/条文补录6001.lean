import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十四条（节选）　进行娱乐、商业展销等活动，应当选择合适时间、控制音量，不得干扰居民正常工作、学习和生活。
同案履行及禁止核对
-/
def check_7a374cbff06e_24 : Rule :=
  ⟨"进行娱乐、商业展销等活动，应当", "选择合适时间、控制音量", "不得", "干扰居民正常工作、学习和生活", .mustNot⟩
theorem rule_7a374cbff06e_24 (e : Evidence) :
    review check_7a374cbff06e_24 e = .met ↔ complete check_7a374cbff06e_24 e :=
  met_iff check_7a374cbff06e_24 e
example : tests check_7a374cbff06e_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第七条（节选）　编制或者修编详细规划，应当落实海绵城市指标要求，建立控制性规划与海绵城市指标管理体系。
并列行动分别核对
-/
def check_b3a2da714978_7 : Rule :=
  ⟨"编制或者修编详细规划，应当", "落实海绵城市指标要求", "", "建立控制性规划与海绵城市指标管理体系", .must⟩
theorem rule_b3a2da714978_7 (e : Evidence) :
    review check_b3a2da714978_7 e = .met ↔ complete check_b3a2da714978_7 e :=
  met_iff check_b3a2da714978_7 e
example : tests check_b3a2da714978_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十二条（节选）　建设项目的海绵城市设计应当与建设项目方案设计同步审查，并纳入施工图设计审查范围。
同案两步履行核对
-/
def check_b3a2da714978_12 : Rule :=
  ⟨"建设项目的海绵城市设计应当", "与建设项目方案设计同步审查", "并", "纳入施工图设计审查范围", .must⟩
theorem rule_b3a2da714978_12 (e : Evidence) :
    review check_b3a2da714978_12 e = .met ↔ complete check_b3a2da714978_12 e :=
  met_iff check_b3a2da714978_12 e
example : tests check_b3a2da714978_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十四条（节选）　在风景名胜区内从事经营活动的单位和个人，应当在规定地点、区域和规定的经营范围内依法经营、文明经商，不得擅自摆摊设点、扩面经营、店外经营。
同案履行及禁止核对
-/
def check_0d0b2a2ed124_24 : Rule :=
  ⟨"在风景名胜区内从事经营活动的单位和个人，应当", "在规定地点、区域和规定的经营范围内依法经营、文明经商", "不得", "擅自摆摊设点、扩面经营、店外经营", .mustNot⟩
theorem rule_0d0b2a2ed124_24 (e : Evidence) :
    review check_0d0b2a2ed124_24 e = .met ↔ complete check_0d0b2a2ed124_24 e :=
  met_iff check_0d0b2a2ed124_24 e
example : tests check_0d0b2a2ed124_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
