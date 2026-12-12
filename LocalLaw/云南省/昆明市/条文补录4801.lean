import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第五条（节选）　对在学生体质健康促进工作中做出显著成绩的单位和个人，由县级以上人民政府及其有关部门给予表彰奖励。
表彰奖励适用对象核对
-/
def check_72f7661f52a4_5 : Rule :=
  ⟨"对", "在学生体质健康促进工作中做出显著成绩的", true, true, "，由县级以上人民政府及其有关部门给予", .combined⟩
theorem rule_72f7661f52a4_5 (e : Evidence) :
    review check_72f7661f52a4_5 e = .combined ↔ ready check_72f7661f52a4_5 e :=
  ready_iff check_72f7661f52a4_5 e
example : tests check_72f7661f52a4_5 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第七条（节选）　对保护水源有显著成绩和贡献的单位和个人，由县级以上人民政府和市级有关行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_846d07661d62_7 : Rule :=
  ⟨"对", "保护水源有显著成绩和贡献的", true, true, "，由县级以上人民政府和市级有关行政主管部门给予", .both⟩
theorem rule_846d07661d62_7 (e : Evidence) :
    review check_846d07661d62_7 e = .both ↔ ready check_846d07661d62_7 e :=
  ready_iff check_846d07661d62_7 e
example : tests check_846d07661d62_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第七条（节选）　对爱国卫生工作中做出突出贡献的单位和个人，按照国家和省的规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_52a38d29d67c_7 : Rule :=
  ⟨"对", "爱国卫生工作中做出突出贡献的", true, true, "，按照国家和省的规定给予", .listed⟩
theorem rule_52a38d29d67c_7 (e : Evidence) :
    review check_52a38d29d67c_7 e = .listed ↔ ready check_52a38d29d67c_7 e :=
  ready_iff check_52a38d29d67c_7 e
example : tests check_52a38d29d67c_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第九条（节选）　对石寨山大遗址保护作出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f78206499c73_9 : Rule :=
  ⟨"对", "石寨山大遗址保护作出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_f78206499c73_9 (e : Evidence) :
    review check_f78206499c73_9 e = .listed ↔ ready check_f78206499c73_9 e :=
  ready_iff check_f78206499c73_9 e
example : tests check_f78206499c73_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十六条（节选）　市、县（市、区）人民政府对在节能管理、节能技术研究和推广应用中成绩显著的单位及个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_961704906fb9_36 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在节能管理、节能技术研究和推广应用中成绩显著的", true, true, "，给予", .both⟩
theorem rule_961704906fb9_36 (e : Evidence) :
    review check_961704906fb9_36 e = .both ↔ ready check_961704906fb9_36 e :=
  ready_iff check_961704906fb9_36 e
example : tests check_961704906fb9_36 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
