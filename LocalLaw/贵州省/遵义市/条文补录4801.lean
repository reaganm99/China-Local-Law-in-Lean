import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第九条（节选）　对在城市绿化规划、建设、保护、管理、科学研究等方面作出显著成绩的单位和个人，由市、县级人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1ee5a8e4eebe_9 : Rule :=
  ⟨"对", "在城市绿化规划、建设、保护、管理、科学研究等方面作出显著成绩的", true, true, "，由市、县级人民政府按照国家和省有关规定给予", .both⟩
theorem rule_1ee5a8e4eebe_9 (e : Evidence) :
    review check_1ee5a8e4eebe_9 e = .both ↔ ready check_1ee5a8e4eebe_9 e :=
  ready_iff check_1ee5a8e4eebe_9 e
example : tests check_1ee5a8e4eebe_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第六条（节选）　对在现代山地特色高效农业促进工作中作出突出贡献、取得显著成绩的单位和个人，按照国家和省的有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6e353f3c5383_6 : Rule :=
  ⟨"对", "在现代山地特色高效农业促进工作中作出突出贡献、取得显著成绩的", true, true, "，按照国家和省的有关规定予以", .listed⟩
theorem rule_6e353f3c5383_6 (e : Evidence) :
    review check_6e353f3c5383_6 e = .listed ↔ ready check_6e353f3c5383_6 e :=
  ready_iff check_6e353f3c5383_6 e
example : tests check_6e353f3c5383_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第八条（节选）　对在红高粱生产环境保护工作中做出突出贡献的单位和个人，按照国家和省的有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_784c67c78cf2_8 : Rule :=
  ⟨"对", "在红高粱生产环境保护工作中做出突出贡献的", true, true, "，按照国家和省的有关规定给予", .combined⟩
theorem rule_784c67c78cf2_8 (e : Evidence) :
    review check_784c67c78cf2_8 e = .combined ↔ ready check_784c67c78cf2_8 e :=
  ready_iff check_784c67c78cf2_8 e
example : tests check_784c67c78cf2_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
