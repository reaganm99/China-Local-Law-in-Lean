import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第十条（节选）　对在历史风貌建筑保护工作中做出突出贡献的单位和个人，由市、县（区）人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_05671ee0ffd9_10 : Rule :=
  ⟨"对", "在历史风貌建筑保护工作中做出突出贡献的", true, true, "，由市、县（区）人民政府按照国家和省有关规定给予", .both⟩
theorem rule_05671ee0ffd9_10 (e : Evidence) :
    review check_05671ee0ffd9_10 e = .both ↔ ready check_05671ee0ffd9_10 e :=
  ready_iff check_05671ee0ffd9_10 e
example : tests check_05671ee0ffd9_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第九条（节选）　市、县（区）人民政府对在泸州白酒历史文化遗产保护和发展中作出突出贡献的单位和个人，依照国家和省的相关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_98c468a8704c_9 : Rule :=
  ⟨"市、县（区）人民政府对", "在泸州白酒历史文化遗产保护和发展中作出突出贡献的", true, true, "，依照国家和省的相关规定给予", .either⟩
theorem rule_98c468a8704c_9 (e : Evidence) :
    review check_98c468a8704c_9 e = .either ↔ ready check_98c468a8704c_9 e :=
  ready_iff check_98c468a8704c_9 e
example : tests check_98c468a8704c_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
