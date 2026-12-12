import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十四条（节选）　市人大常委会、市人民政府应当对办理代表建议、批评和意见工作成绩显著的单位予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_254a9fbecb2d_34 : Rule :=
  ⟨"市人大常委会、市人民政府应当对", "办理代表建议、批评和意见工作成绩显著的", false, true, "予以", .both⟩
theorem rule_254a9fbecb2d_34 (e : Evidence) :
    review check_254a9fbecb2d_34 e = .both ↔ ready check_254a9fbecb2d_34 e :=
  ready_iff check_254a9fbecb2d_34 e
example : tests check_254a9fbecb2d_34 =
    [.otherRecipient, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第六条（节选）　对完成农村绿化任务和保护农村绿化作出显著成绩的单位和个人，由市和县（市）、区人民政府或林业行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c6b6ef9adba5_6 : Rule :=
  ⟨"对", "完成农村绿化任务和保护农村绿化作出显著成绩的", true, true, "，由市和县（市）、区人民政府或林业行政主管部门给予", .listed⟩
theorem rule_c6b6ef9adba5_6 (e : Evidence) :
    review check_c6b6ef9adba5_6 e = .listed ↔ ready check_c6b6ef9adba5_6 e :=
  ready_iff check_c6b6ef9adba5_6 e
example : tests check_c6b6ef9adba5_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第七条（节选）　各级人民政府和有关部门对维护学校安全有显著成绩或者有特殊贡献的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_d0bbd11e06a9_7 : Rule :=
  ⟨"各级人民政府和有关部门对", "维护学校安全有显著成绩或者有特殊贡献的", true, true, "，应当给予", .reward⟩
theorem rule_d0bbd11e06a9_7 (e : Evidence) :
    review check_d0bbd11e06a9_7 e = .reward ↔ ready check_d0bbd11e06a9_7 e :=
  ready_iff check_d0bbd11e06a9_7 e
example : tests check_d0bbd11e06a9_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第七条（节选）　市和县（市）、区人民政府应当对保护无居民海岛作出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f9bcf2b6665a_7 : Rule :=
  ⟨"市和县（市）、区人民政府应当对", "保护无居民海岛作出显著成绩的", true, true, "给予", .both⟩
theorem rule_f9bcf2b6665a_7 (e : Evidence) :
    review check_f9bcf2b6665a_7 e = .both ↔ ready check_f9bcf2b6665a_7 e :=
  ready_iff check_f9bcf2b6665a_7 e
example : tests check_f9bcf2b6665a_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第五条（节选）　市和区县（市）人民政府或者档案行政管理部门和有关单位，对向国家捐赠重要、珍贵档案或者在档案工作中做出显著成绩的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3cae32e0732e_5 : Rule :=
  ⟨"市和区县（市）人民政府或者档案行政管理部门和有关单位，对", "向国家捐赠重要、珍贵档案或者在档案工作中做出显著成绩的", true, true, "，应当给予", .listed⟩
theorem rule_3cae32e0732e_5 (e : Evidence) :
    review check_3cae32e0732e_5 e = .listed ↔ ready check_3cae32e0732e_5 e :=
  ready_iff check_3cae32e0732e_5 e
example : tests check_3cae32e0732e_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十七条（节选）　对法制宣传教育工作成绩显著和做出突出贡献的单位、个人，各级人民政府应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_ad434c1bc0a2_27 : Rule :=
  ⟨"对", "法制宣传教育工作成绩显著和做出突出贡献的", true, true, "，各级人民政府应当给予", .combined⟩
theorem rule_ad434c1bc0a2_27 (e : Evidence) :
    review check_ad434c1bc0a2_27 e = .combined ↔ ready check_ad434c1bc0a2_27 e :=
  ready_iff check_ad434c1bc0a2_27 e
example : tests check_ad434c1bc0a2_27 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
