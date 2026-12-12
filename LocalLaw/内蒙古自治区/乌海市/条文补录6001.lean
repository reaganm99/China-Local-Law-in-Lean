import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第二十四条（节选）　在生态旅游区或者现代农业光伏产业园区进行观赏、采摘、休闲娱乐、农事体验、科普教育等活动，应当实行严格的保护管理措施，不得破坏或者污染生态环境。
同案履行及禁止核对
-/
def check_c28a15f0abe8_24 : Rule :=
  ⟨"在生态旅游区或者现代农业光伏产业园区进行观赏、采摘、休闲娱乐、农事体验、科普教育等活动，应当", "实行严格的保护管理措施", "不得", "破坏或者污染生态环境", .mustNot⟩
theorem rule_c28a15f0abe8_24 (e : Evidence) :
    review check_c28a15f0abe8_24 e = .met ↔ complete check_c28a15f0abe8_24 e :=
  met_iff check_c28a15f0abe8_24 e
example : tests check_c28a15f0abe8_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十七条（节选）　矿区专用道路两侧、工矿企业周边、办公区、生活区等适宜绿化区域应当进行绿化，并科学配置林草种类。
同案两步履行核对
-/
def check_57ba10c74ad3_27 : Rule :=
  ⟨"矿区专用道路两侧、工矿企业周边、办公区、生活区等适宜绿化区域应当", "进行绿化", "并", "科学配置林草种类", .must⟩
theorem rule_57ba10c74ad3_27 (e : Evidence) :
    review check_57ba10c74ad3_27 e = .met ↔ complete check_57ba10c74ad3_27 e :=
  met_iff check_57ba10c74ad3_27 e
example : tests check_57ba10c74ad3_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
