import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第六条（节选）　市、自治县（区）人民政府应当对促进中小企业发展作出突出贡献的单位和个人予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_3f46e00aabba_6 : Rule :=
  ⟨"市、自治县（区）人民政府应当对", "促进中小企业发展作出突出贡献的", true, true, "予以", .both⟩
theorem rule_3f46e00aabba_6 (e : Evidence) :
    review check_3f46e00aabba_6 e = .both ↔ ready check_3f46e00aabba_6 e :=
  ready_iff check_3f46e00aabba_6 e
example : tests check_3f46e00aabba_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第八条（节选）　市人民政府对在太子河景区建设、保护和管理中作出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a96037fe70b4_8 : Rule :=
  ⟨"市人民政府对", "在太子河景区建设、保护和管理中作出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_a96037fe70b4_8 (e : Evidence) :
    review check_a96037fe70b4_8 e = .both ↔ ready check_a96037fe70b4_8 e :=
  ready_iff check_a96037fe70b4_8 e
example : tests check_a96037fe70b4_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第七条（节选）　市、县（区）人民政府对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面做出显著成绩或者重大贡献的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_65ffe5cd980a_7 : Rule :=
  ⟨"市、县（区）人民政府对", "在改善安全生产条件、防止生产安全事故、参加抢险救护等方面做出显著成绩或者重大贡献的", true, true, "，给予", .either⟩
theorem rule_65ffe5cd980a_7 (e : Evidence) :
    review check_65ffe5cd980a_7 e = .either ↔ ready check_65ffe5cd980a_7 e :=
  ready_iff check_65ffe5cd980a_7 e
example : tests check_65ffe5cd980a_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十六条（节选）　对生态立市工作成绩显著的单位和个人予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bc8565d3c73d_56 : Rule :=
  ⟨"对", "生态立市工作成绩显著的", true, true, "予以", .both⟩
theorem rule_bc8565d3c73d_56 (e : Evidence) :
    review check_bc8565d3c73d_56 e = .both ↔ ready check_bc8565d3c73d_56 e :=
  ready_iff check_bc8565d3c73d_56 e
example : tests check_bc8565d3c73d_56 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第九条（节选）　对环城森林公园建设、保护和管理做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_98ce71ba8d75_9 : Rule :=
  ⟨"对", "环城森林公园建设、保护和管理做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_98ce71ba8d75_9 (e : Evidence) :
    review check_98ce71ba8d75_9 e = .both ↔ ready check_98ce71ba8d75_9 e :=
  ready_iff check_98ce71ba8d75_9 e
example : tests check_98ce71ba8d75_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
