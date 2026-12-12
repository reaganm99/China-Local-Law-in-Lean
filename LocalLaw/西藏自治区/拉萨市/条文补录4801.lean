import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第九条（节选）　市、县（区）人民政府对在全域旅游工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f15b0f499e32_9 : Rule :=
  ⟨"市、县（区）人民政府对", "在全域旅游工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_f15b0f499e32_9 (e : Evidence) :
    review check_f15b0f499e32_9 e = .listed ↔ ready check_f15b0f499e32_9 e :=
  ready_iff check_f15b0f499e32_9 e
example : tests check_f15b0f499e32_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第六条（节选）　对南北山绿化建设和管理中做出突出成绩的单位和个人，由市、县（区）人民政府予以表彰。
表彰适用对象核对
-/
def check_3a6084630615_6 : Rule :=
  ⟨"对", "南北山绿化建设和管理中做出突出成绩的", true, true, "，由市、县（区）人民政府予以", .praise⟩
theorem rule_3a6084630615_6 (e : Evidence) :
    review check_3a6084630615_6 e = .praise ↔ ready check_3a6084630615_6 e :=
  ready_iff check_3a6084630615_6 e
example : tests check_3a6084630615_6 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十条（节选）　市、县（区）人民政府及有关部门对在古村落保护工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_726544264685_10 : Rule :=
  ⟨"市、县（区）人民政府及有关部门对", "在古村落保护工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_726544264685_10 (e : Evidence) :
    review check_726544264685_10 e = .both ↔ ready check_726544264685_10 e :=
  ready_iff check_726544264685_10 e
example : tests check_726544264685_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十二条（节选）　对在市容环境卫生方面作出突出贡献的单位和个人，由市、县（区）人民政府或市政市容主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bd5b83cfad63_12 : Rule :=
  ⟨"对", "在市容环境卫生方面作出突出贡献的", true, true, "，由市、县（区）人民政府或市政市容主管部门给予", .both⟩
theorem rule_bd5b83cfad63_12 (e : Evidence) :
    review check_bd5b83cfad63_12 e = .both ↔ ready check_bd5b83cfad63_12 e :=
  ready_iff check_bd5b83cfad63_12 e
example : tests check_bd5b83cfad63_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第八条（节选）　对在水利工程管理，开发利用水资源，保护水利工程及设施等方面成绩显著的单位和个人，由各级人民政府或水行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f6f1d07f3e52_8 : Rule :=
  ⟨"对", "在水利工程管理，开发利用水资源，保护水利工程及设施等方面成绩显著的", true, true, "，由各级人民政府或水行政主管部门给予", .listed⟩
theorem rule_f6f1d07f3e52_8 (e : Evidence) :
    review check_f6f1d07f3e52_8 e = .listed ↔ ready check_f6f1d07f3e52_8 e :=
  ready_iff check_f6f1d07f3e52_8 e
example : tests check_f6f1d07f3e52_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
