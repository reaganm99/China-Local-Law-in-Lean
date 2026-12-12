import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第七条（节选）　对在乡村环境卫生管理工作中作出突出贡献的单位和个人，由县级以上人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a2992bc77491_7 : Rule :=
  ⟨"对", "在乡村环境卫生管理工作中作出突出贡献的", true, true, "，由县级以上人民政府按照国家和省有关规定给予", .both⟩
theorem rule_a2992bc77491_7 (e : Evidence) :
    review check_a2992bc77491_7 e = .both ↔ ready check_a2992bc77491_7 e :=
  ready_iff check_a2992bc77491_7 e
example : tests check_a2992bc77491_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第八条（节选）　对城市园林绿化工作中成绩显著的单位和个人，由县级以上人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5ffff0f50957_8 : Rule :=
  ⟨"对", "城市园林绿化工作中成绩显著的", true, true, "，由县级以上人民政府按照国家和省有关规定给予", .both⟩
theorem rule_5ffff0f50957_8 (e : Evidence) :
    review check_5ffff0f50957_8 e = .both ↔ ready check_5ffff0f50957_8 e :=
  ready_iff check_5ffff0f50957_8 e
example : tests check_5ffff0f50957_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第九条（节选）　对在文明行为促进工作中作出突出贡献的单位和个人，按照国家和省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4000e221409e_9 : Rule :=
  ⟨"对", "在文明行为促进工作中作出突出贡献的", true, true, "，按照国家和省的有关规定给予", .both⟩
theorem rule_4000e221409e_9 (e : Evidence) :
    review check_4000e221409e_9 e = .both ↔ ready check_4000e221409e_9 e :=
  ready_iff check_4000e221409e_9 e
example : tests check_4000e221409e_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第九条（节选）　对在景区的规划管理、保护利用、区域协作等活动中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_cf28c853c3ef_9 : Rule :=
  ⟨"对", "在景区的规划管理、保护利用、区域协作等活动中作出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_cf28c853c3ef_9 (e : Evidence) :
    review check_cf28c853c3ef_9 e = .listed ↔ ready check_cf28c853c3ef_9 e :=
  ready_iff check_cf28c853c3ef_9 e
example : tests check_cf28c853c3ef_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
