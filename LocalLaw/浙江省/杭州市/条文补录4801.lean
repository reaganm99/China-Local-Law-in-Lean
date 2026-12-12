import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第七条（节选）　各级人民政府及其体育行政部门对组织、开展全民健身活动成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_30e8f663053d_7 : Rule :=
  ⟨"各级人民政府及其体育行政部门对", "组织、开展全民健身活动成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_30e8f663053d_7 (e : Evidence) :
    review check_30e8f663053d_7 e = .both ↔ ready check_30e8f663053d_7 e :=
  ready_iff check_30e8f663053d_7 e
example : tests check_30e8f663053d_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第二十条（节选）　对开展工会劳动法律监督工作成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b19ab68d1b0c_20 : Rule :=
  ⟨"对", "开展工会劳动法律监督工作成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_b19ab68d1b0c_20 (e : Evidence) :
    review check_b19ab68d1b0c_20 e = .both ↔ ready check_b19ab68d1b0c_20 e :=
  ready_iff check_b19ab68d1b0c_20 e
example : tests check_b19ab68d1b0c_20 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第二十条（节选）　对保护文物成绩显著的单位和个人，由各级人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a32a112b6f94_20 : Rule :=
  ⟨"对", "保护文物成绩显著的", true, true, "，由各级人民政府给予", .both⟩
theorem rule_a32a112b6f94_20 (e : Evidence) :
    review check_a32a112b6f94_20 e = .both ↔ ready check_a32a112b6f94_20 e :=
  ready_iff check_a32a112b6f94_20 e
example : tests check_a32a112b6f94_20 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第八条（节选）　各级人民政府或者爱国卫生运动委员会对爱国卫生工作成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e7f66d2f8b24_8 : Rule :=
  ⟨"各级人民政府或者爱国卫生运动委员会对", "爱国卫生工作成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_e7f66d2f8b24_8 (e : Evidence) :
    review check_e7f66d2f8b24_8 e = .both ↔ ready check_e7f66d2f8b24_8 e :=
  ready_iff check_e7f66d2f8b24_8 e
example : tests check_e7f66d2f8b24_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第四条（节选）　对保护西湖水域有突出成绩的单位和个人，应当予以表彰或奖励。
表彰或奖励适用对象核对
-/
def check_e397102dc86f_4 : Rule :=
  ⟨"对", "保护西湖水域有突出成绩的", true, true, "，应当予以", .either⟩
theorem rule_e397102dc86f_4 (e : Evidence) :
    review check_e397102dc86f_4 e = .either ↔ ready check_e397102dc86f_4 e :=
  ready_iff check_e397102dc86f_4 e
example : tests check_e397102dc86f_4 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
