import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第五条（节选）　省人民政府和各片区所在地设区的市的人民政府对在自贸试验区制度创新中取得突出成绩的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_113d7b3ae463_5 : Rule :=
  ⟨"省人民政府和各片区所在地设区的市的人民政府对", "在自贸试验区制度创新中取得突出成绩的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_113d7b3ae463_5 (e : Evidence) :
    review check_113d7b3ae463_5 e = .reward ↔ ready check_113d7b3ae463_5 e :=
  ready_iff check_113d7b3ae463_5 e
example : tests check_113d7b3ae463_5 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第七条（节选）　各级人民政府对在农村可再生能源科研开发、推广应用工作中做出显著成绩的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_fbffbd5cd8bd_7 : Rule :=
  ⟨"各级人民政府对", "在农村可再生能源科研开发、推广应用工作中做出显著成绩的", true, true, "，应当给予", .combined⟩
theorem rule_fbffbd5cd8bd_7 (e : Evidence) :
    review check_fbffbd5cd8bd_7 e = .combined ↔ ready check_fbffbd5cd8bd_7 e :=
  ready_iff check_fbffbd5cd8bd_7 e
example : tests check_fbffbd5cd8bd_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第五条（节选）　各级人民政府对发展乡镇企业做出显著贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_be3312706a53_5 : Rule :=
  ⟨"各级人民政府对", "发展乡镇企业做出显著贡献的", true, true, "，应当给予", .both⟩
theorem rule_be3312706a53_5 (e : Evidence) :
    review check_be3312706a53_5 e = .both ↔ ready check_be3312706a53_5 e :=
  ready_iff check_be3312706a53_5 e
example : tests check_be3312706a53_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第七条（节选）　对在母婴保健工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2faecfb8e650_7 : Rule :=
  ⟨"对", "在母婴保健工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_2faecfb8e650_7 (e : Evidence) :
    review check_2faecfb8e650_7 e = .both ↔ ready check_2faecfb8e650_7 e :=
  ready_iff check_2faecfb8e650_7 e
example : tests check_2faecfb8e650_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第七条（节选）　对在水利工程管理、用水管理和抢险救灾等方面做出显著成绩的单位和个人，由县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8db6c6f9919e_7 : Rule :=
  ⟨"对", "在水利工程管理、用水管理和抢险救灾等方面做出显著成绩的", true, true, "，由县级以上人民政府给予", .both⟩
theorem rule_8db6c6f9919e_7 (e : Evidence) :
    review check_8db6c6f9919e_7 e = .both ↔ ready check_8db6c6f9919e_7 e :=
  ready_iff check_8db6c6f9919e_7 e
example : tests check_8db6c6f9919e_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第六条（节选）　各级人民政府对在绿色食品生产、经营和管理中取得显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b37d833d52df_6 : Rule :=
  ⟨"各级人民政府对", "在绿色食品生产、经营和管理中取得显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_b37d833d52df_6 (e : Evidence) :
    review check_b37d833d52df_6 e = .both ↔ ready check_b37d833d52df_6 e :=
  ready_iff check_b37d833d52df_6 e
example : tests check_b37d833d52df_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十一条（节选）　对在防沙治沙工作及其科学研究、技术推广中成绩突出的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f772b2d3d01d_11 : Rule :=
  ⟨"对", "在防沙治沙工作及其科学研究、技术推广中成绩突出的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_f772b2d3d01d_11 (e : Evidence) :
    review check_f772b2d3d01d_11 e = .both ↔ ready check_f772b2d3d01d_11 e :=
  ready_iff check_f772b2d3d01d_11 e
example : tests check_f772b2d3d01d_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
