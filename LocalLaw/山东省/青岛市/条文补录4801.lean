import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十二条（节选）　市、区（市）人民政府及其有关部门对在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_95956739203e_12 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门对", "在改善安全生产条件、防止生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_95956739203e_12 (e : Evidence) :
    review check_95956739203e_12 e = .both ↔ ready check_95956739203e_12 e :=
  ready_iff check_95956739203e_12 e
example : tests check_95956739203e_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第八条（节选）　对在市容和环境卫生工作中成绩显著的单位和个人，按照国家规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_eabe4aa2086b_8 : Rule :=
  ⟨"对", "在市容和环境卫生工作中成绩显著的", true, true, "，按照国家规定给予", .both⟩
theorem rule_eabe4aa2086b_8 (e : Evidence) :
    review check_eabe4aa2086b_8 e = .both ↔ ready check_eabe4aa2086b_8 e :=
  ready_iff check_eabe4aa2086b_8 e
example : tests check_eabe4aa2086b_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十二条（节选）　鼓励各单位开展文明单位、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动，对表现突出、成效显著的单位按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4d9f38e8a458_22 : Rule :=
  ⟨"鼓励各单位开展文明单位、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动，对", "表现突出、成效显著的", false, true, "按照有关规定予以", .listed⟩
theorem rule_4d9f38e8a458_22 (e : Evidence) :
    review check_4d9f38e8a458_22 e = .listed ↔ ready check_4d9f38e8a458_22 e :=
  ready_iff check_4d9f38e8a458_22 e
example : tests check_4d9f38e8a458_22 =
    [.otherRecipient, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
