import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第七条（节选）　对保护风景名胜资源成绩突出的单位和个人，按照国家、省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_b07c18552faf_7 : Rule :=
  ⟨"对", "保护风景名胜资源成绩突出的", true, true, "，按照国家、省有关规定给予", .either⟩
theorem rule_b07c18552faf_7 (e : Evidence) :
    review check_b07c18552faf_7 e = .either ↔ ready check_b07c18552faf_7 e :=
  ready_iff check_b07c18552faf_7 e
example : tests check_b07c18552faf_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第十一条（节选）　对大围山区域生态和人文资源保护作出重要贡献的单位和个人，按照国家、省的有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_23dc8af0ed94_11 : Rule :=
  ⟨"对", "大围山区域生态和人文资源保护作出重要贡献的", true, true, "，按照国家、省的有关规定给予", .either⟩
theorem rule_23dc8af0ed94_11 (e : Evidence) :
    review check_23dc8af0ed94_11 e = .either ↔ ready check_23dc8af0ed94_11 e :=
  ready_iff check_23dc8af0ed94_11 e
example : tests check_23dc8af0ed94_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十条（节选）　开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，对表现突出、成效显著的单位按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_e183ce488332_20 : Rule :=
  ⟨"开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，对", "表现突出、成效显著的", false, true, "按照有关规定予以", .listed⟩
theorem rule_e183ce488332_20 (e : Evidence) :
    review check_e183ce488332_20 e = .listed ↔ ready check_e183ce488332_20 e :=
  ready_iff check_e183ce488332_20 e
example : tests check_e183ce488332_20 =
    [.otherRecipient, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第九条（节选）　长沙市人民政府、宁乡市人民政府和有关部门对在炭河里遗址保护工作中有突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_fe561022b93d_9 : Rule :=
  ⟨"长沙市人民政府、宁乡市人民政府和有关部门对", "在炭河里遗址保护工作中有突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_fe561022b93d_9 (e : Evidence) :
    review check_fe561022b93d_9 e = .either ↔ ready check_fe561022b93d_9 e :=
  ready_iff check_fe561022b93d_9 e
example : tests check_fe561022b93d_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
