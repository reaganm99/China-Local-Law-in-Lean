import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第九条（节选）　市、区县人民政府及其有关部门，对在养老服务工作中成绩突出的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9d9c457ca49c_9 : Rule :=
  ⟨"市、区县人民政府及其有关部门，对", "在养老服务工作中成绩突出的", true, true, "，应当给予", .both⟩
theorem rule_9d9c457ca49c_9 (e : Evidence) :
    review check_9d9c457ca49c_9 e = .both ↔ ready check_9d9c457ca49c_9 e :=
  ready_iff check_9d9c457ca49c_9 e
example : tests check_9d9c457ca49c_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第七条（节选）　对在保护古树名木工作中成绩显著的单位和个人，由古树名木保护行政管理部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_61d81efdf0f2_7 : Rule :=
  ⟨"对", "在保护古树名木工作中成绩显著的", true, true, "，由古树名木保护行政管理部门给予", .listed⟩
theorem rule_61d81efdf0f2_7 (e : Evidence) :
    review check_61d81efdf0f2_7 e = .listed ↔ ready check_61d81efdf0f2_7 e :=
  ready_iff check_61d81efdf0f2_7 e
example : tests check_61d81efdf0f2_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第九条（节选）　对在城市污水处理和再生水利用工作中做出突出贡献的单位和个人，由市、区县人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c71cad8116bb_9 : Rule :=
  ⟨"对", "在城市污水处理和再生水利用工作中做出突出贡献的", true, true, "，由市、区县人民政府给予", .both⟩
theorem rule_c71cad8116bb_9 (e : Evidence) :
    review check_c71cad8116bb_9 e = .both ↔ ready check_c71cad8116bb_9 e :=
  ready_iff check_c71cad8116bb_9 e
example : tests check_c71cad8116bb_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十一条（节选）　市、区县人民政府应当对在湿地保护工作中做出突出贡献的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_216763adea20_11 : Rule :=
  ⟨"市、区县人民政府应当对", "在湿地保护工作中做出突出贡献的", true, true, "，给予", .either⟩
theorem rule_216763adea20_11 (e : Evidence) :
    review check_216763adea20_11 e = .either ↔ ready check_216763adea20_11 e :=
  ready_iff check_216763adea20_11 e
example : tests check_216763adea20_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十条（节选）　对在节约用水工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4cd559c5f47e_10 : Rule :=
  ⟨"对", "在节约用水工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .listed⟩
theorem rule_4cd559c5f47e_10 (e : Evidence) :
    review check_4cd559c5f47e_10 e = .listed ↔ ready check_4cd559c5f47e_10 e :=
  ready_iff check_4cd559c5f47e_10 e
example : tests check_4cd559c5f47e_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第六条（节选）　市、区县人民政府和蔬菜行政管理部门对在蔬菜基地及其设施的建设、管理和蔬菜基地内蔬菜的生产、科研工作中做出显著成绩的单位和个人，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3b62a3db8c7f_6 : Rule :=
  ⟨"市、区县人民政府和蔬菜行政管理部门对", "在蔬菜基地及其设施的建设、管理和蔬菜基地内蔬菜的生产、科研工作中做出显著成绩的", true, true, "，给予", .listed⟩
theorem rule_3b62a3db8c7f_6 (e : Evidence) :
    review check_3b62a3db8c7f_6 e = .listed ↔ ready check_3b62a3db8c7f_6 e :=
  ready_iff check_3b62a3db8c7f_6 e
example : tests check_3b62a3db8c7f_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
