import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十条（节选）　对在信访工作中做出显著成绩的单位和个人，各级人大常委会应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c556b32112ac_10 : Rule :=
  ⟨"对", "在信访工作中做出显著成绩的", true, true, "，各级人大常委会应当给予", .both⟩
theorem rule_c556b32112ac_10 (e : Evidence) :
    review check_c556b32112ac_10 e = .both ↔ ready check_c556b32112ac_10 e :=
  ready_iff check_c556b32112ac_10 e
example : tests check_c556b32112ac_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第八条（节选）　各级人民政府对在征兵工作中做出突出成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_01ae8465a5f7_8 : Rule :=
  ⟨"各级人民政府对", "在征兵工作中做出突出成绩的", true, true, "，给予", .both⟩
theorem rule_01ae8465a5f7_8 (e : Evidence) :
    review check_01ae8465a5f7_8 e = .both ↔ ready check_01ae8465a5f7_8 e :=
  ready_iff check_01ae8465a5f7_8 e
example : tests check_01ae8465a5f7_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十九条（节选）　对保护和改善松涛水库生态环境成绩显著的单位和个人，由省人民政府和有关市、县、自治县人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_112288aac7f6_29 : Rule :=
  ⟨"对", "保护和改善松涛水库生态环境成绩显著的", true, true, "，由省人民政府和有关市、县、自治县人民政府给予", .both⟩
theorem rule_112288aac7f6_29 (e : Evidence) :
    review check_112288aac7f6_29 e = .both ↔ ready check_112288aac7f6_29 e :=
  ready_iff check_112288aac7f6_29 e
example : tests check_112288aac7f6_29 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十条（节选）　对建设和保护沿海防护林工作成绩显著的单位和个人，县级以上人民政府应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8e65e8c1b75f_10 : Rule :=
  ⟨"对", "建设和保护沿海防护林工作成绩显著的", true, true, "，县级以上人民政府应当给予", .listed⟩
theorem rule_8e65e8c1b75f_10 (e : Evidence) :
    review check_8e65e8c1b75f_10 e = .listed ↔ ready check_8e65e8c1b75f_10 e :=
  ready_iff check_8e65e8c1b75f_10 e
example : tests check_8e65e8c1b75f_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十六条（节选）　省和沿海市、县、自治县人民政府应当对在海上搜救工作中做出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_40a5c8f5e54a_36 : Rule :=
  ⟨"省和沿海市、县、自治县人民政府应当对", "在海上搜救工作中做出突出贡献的", true, true, "给予", .listed⟩
theorem rule_40a5c8f5e54a_36 (e : Evidence) :
    review check_40a5c8f5e54a_36 e = .listed ↔ ready check_40a5c8f5e54a_36 e :=
  ready_iff check_40a5c8f5e54a_36 e
example : tests check_40a5c8f5e54a_36 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第五条（节选）　省和沿海市、县、自治县人民政府应当支持珊瑚礁资源的保护及生态恢复的科学研究和推广应用,鼓励单位和个人投资珊瑚礁资源的保护和生态恢复，对保护珊瑚礁做出显著成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_d6b24cae87af_5 : Rule :=
  ⟨"省和沿海市、县、自治县人民政府应当支持珊瑚礁资源的保护及生态恢复的科学研究和推广应用,鼓励单位和个人投资珊瑚礁资源的保护和生态恢复，对", "保护珊瑚礁做出显著成绩的", true, true, "给予", .reward⟩
theorem rule_d6b24cae87af_5 (e : Evidence) :
    review check_d6b24cae87af_5 e = .reward ↔ ready check_d6b24cae87af_5 e :=
  ready_iff check_d6b24cae87af_5 e
example : tests check_d6b24cae87af_5 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
