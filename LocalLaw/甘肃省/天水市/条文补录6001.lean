import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十九条（节选）　拟提请市人民代表大会常务委员会会议审议的地方性法规案，提案人应当在会议举行的三十日前提出议案，并提交草案说明等相关资料。
同案两步履行核对
-/
def check_ff11cf0aafc1_29 : Rule :=
  ⟨"拟提请市人民代表大会常务委员会会议审议的地方性法规案，提案人应当", "在会议举行的三十日前提出议案", "并", "提交草案说明等相关资料", .must⟩
theorem rule_ff11cf0aafc1_29 (e : Evidence) :
    review check_ff11cf0aafc1_29 e = .met ↔ complete check_ff11cf0aafc1_29 e :=
  met_iff check_ff11cf0aafc1_29 e
example : tests check_ff11cf0aafc1_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十四条（节选）　在伏羲文化文物保护单位的建设控制地带内进行工程建设，应当确保建设规模、体量、风格、色调与伏羲文化文物保护单位历史风貌相协调，不得破坏伏羲文化文物保护单位历史风貌。
同案履行及禁止核对
-/
def check_ca3df2e419b8_14 : Rule :=
  ⟨"在伏羲文化文物保护单位的建设控制地带内进行工程建设，应当", "确保建设规模、体量、风格、色调与伏羲文化文物保护单位历史风貌相协调", "不得", "破坏伏羲文化文物保护单位历史风貌", .mustNot⟩
theorem rule_ca3df2e419b8_14 (e : Evidence) :
    review check_ca3df2e419b8_14 e = .met ↔ complete check_ca3df2e419b8_14 e :=
  met_iff check_ca3df2e419b8_14 e
example : tests check_ca3df2e419b8_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第十三条（节选）　广播、电视、网络、报刊等媒体应当做好养犬管理法律法规及狂犬病防治知识的宣传教育工作，引导养犬人形成良好的养犬习惯。
并列行动分别核对
-/
def check_00d8551127d1_13 : Rule :=
  ⟨"广播、电视、网络、报刊等媒体应当", "做好养犬管理法律法规及狂犬病防治知识的宣传教育工作", "", "引导养犬人形成良好的养犬习惯", .must⟩
theorem rule_00d8551127d1_13 (e : Evidence) :
    review check_00d8551127d1_13 e = .met ↔ complete check_00d8551127d1_13 e :=
  met_iff check_00d8551127d1_13 e
example : tests check_00d8551127d1_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
