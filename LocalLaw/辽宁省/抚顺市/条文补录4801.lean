import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第六条（节选）　对在城市市容管理工作中成绩显著的单位和个人，市、区城市市容行政主管部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f03b27fc5762_6 : Rule :=
  ⟨"对", "在城市市容管理工作中成绩显著的", true, true, "，市、区城市市容行政主管部门应当给予", .both⟩
theorem rule_f03b27fc5762_6 (e : Evidence) :
    review check_f03b27fc5762_6 e = .both ↔ ready check_f03b27fc5762_6 e :=
  ready_iff check_f03b27fc5762_6 e
example : tests check_f03b27fc5762_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十九条（节选）　对法治宣传教育工作成绩显著的单位和个人，由法治宣传教育领导机构或者有关单位给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_f7b888c6c7c2_19 : Rule :=
  ⟨"对", "法治宣传教育工作成绩显著的", true, true, "，由法治宣传教育领导机构或者有关单位给予", .both⟩
theorem rule_f7b888c6c7c2_19 (e : Evidence) :
    review check_f7b888c6c7c2_19 e = .both ↔ ready check_f7b888c6c7c2_19 e :=
  ready_iff check_f7b888c6c7c2_19 e
example : tests check_f7b888c6c7c2_19 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十四条（节选）　对在红色资源保护利用工作中做出显著成绩的单位和个人，各级人民政府和有关部门应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b828ce1a951d_34 : Rule :=
  ⟨"对", "在红色资源保护利用工作中做出显著成绩的", true, true, "，各级人民政府和有关部门应当给予", .listed⟩
theorem rule_b828ce1a951d_34 (e : Evidence) :
    review check_b828ce1a951d_34 e = .listed ↔ ready check_b828ce1a951d_34 e :=
  ready_iff check_b828ce1a951d_34 e
example : tests check_b828ce1a951d_34 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
