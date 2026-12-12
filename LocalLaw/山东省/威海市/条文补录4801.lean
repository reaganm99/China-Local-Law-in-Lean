import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第六条（节选）　对在刘公岛保护工作中做出突出贡献的单位和个人，市人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c4c35e0d212c_6 : Rule :=
  ⟨"对", "在刘公岛保护工作中做出突出贡献的", true, true, "，市人民政府按照国家和省有关规定给予", .both⟩
theorem rule_c4c35e0d212c_6 (e : Evidence) :
    review check_c4c35e0d212c_6 e = .both ↔ ready check_c4c35e0d212c_6 e :=
  ready_iff check_c4c35e0d212c_6 e
example : tests check_c4c35e0d212c_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十九条（节选）　对城市国际化促进工作有突出贡献的单位和个人，市人民政府按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7ab13944d29f_49 : Rule :=
  ⟨"对", "城市国际化促进工作有突出贡献的", true, true, "，市人民政府按照有关规定给予", .listed⟩
theorem rule_7ab13944d29f_49 (e : Evidence) :
    review check_7ab13944d29f_49 e = .listed ↔ ready check_7ab13944d29f_49 e :=
  ready_iff check_7ab13944d29f_49 e
example : tests check_7ab13944d29f_49 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第八条（节选）　市、文登区人民政府对在文登西洋参种植、加工、销售、科技研发、品牌建设以及产业发展等方面做出显著贡献的单位和个人，按照国家和省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f1b72052fde5_8 : Rule :=
  ⟨"市、文登区人民政府对", "在文登西洋参种植、加工、销售、科技研发、品牌建设以及产业发展等方面做出显著贡献的", true, true, "，按照国家和省的有关规定给予", .both⟩
theorem rule_f1b72052fde5_8 (e : Evidence) :
    review check_f1b72052fde5_8 e = .both ↔ ready check_f1b72052fde5_8 e :=
  ready_iff check_f1b72052fde5_8 e
example : tests check_f1b72052fde5_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十条（节选）　市、区（县级市）人民政府应当鼓励、扶持社会海上搜救力量的建设发展，对在搜寻救助工作中作出突出贡献的单位和个人应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8fc48d1f0467_40 : Rule :=
  ⟨"市、区（县级市）人民政府应当鼓励、扶持社会海上搜救力量的建设发展，对", "在搜寻救助工作中作出突出贡献的", true, true, "应当予以", .both⟩
theorem rule_8fc48d1f0467_40 (e : Evidence) :
    review check_8fc48d1f0467_40 e = .both ↔ ready check_8fc48d1f0467_40 e :=
  ready_iff check_8fc48d1f0467_40 e
example : tests check_8fc48d1f0467_40 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十九条（节选）　对在节水工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_96c2df1d4fe3_39 : Rule :=
  ⟨"对", "在节水工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_96c2df1d4fe3_39 (e : Evidence) :
    review check_96c2df1d4fe3_39 e = .listed ↔ ready check_96c2df1d4fe3_39 e :=
  ready_iff check_96c2df1d4fe3_39 e
example : tests check_96c2df1d4fe3_39 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第九条（节选）　市、区（县级市）人民政府按照国家和省有关规定，对在饮用水水源地保护方面做出显著成绩的单位、个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ccbaa8488601_9 : Rule :=
  ⟨"市、区（县级市）人民政府按照国家和省有关规定，对", "在饮用水水源地保护方面做出显著成绩的", true, true, "给予", .both⟩
theorem rule_ccbaa8488601_9 (e : Evidence) :
    review check_ccbaa8488601_9 e = .both ↔ ready check_ccbaa8488601_9 e :=
  ready_iff check_ccbaa8488601_9 e
example : tests check_ccbaa8488601_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
