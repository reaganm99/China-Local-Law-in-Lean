import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十三条（节选）　市人民政府对在关林保护和关圣文化传承利用工作中做出显著成绩或者突出贡献的单位和个人，按照国家和省、市有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d1fe0527a545_13 : Rule :=
  ⟨"市人民政府对", "在关林保护和关圣文化传承利用工作中做出显著成绩或者突出贡献的", true, true, "，按照国家和省、市有关规定予以", .listed⟩
theorem rule_d1fe0527a545_13 (e : Evidence) :
    review check_d1fe0527a545_13 e = .listed ↔ ready check_d1fe0527a545_13 e :=
  ready_iff check_d1fe0527a545_13 e
example : tests check_d1fe0527a545_13 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第九条（节选）　市、县（市、区）人民政府对在古树名木保护工作中做出突出贡献的单位和个人应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e841f9f58b3b_9 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在古树名木保护工作中做出突出贡献的", true, true, "应当予以", .both⟩
theorem rule_e841f9f58b3b_9 (e : Evidence) :
    review check_e841f9f58b3b_9 e = .both ↔ ready check_e841f9f58b3b_9 e :=
  ready_iff check_e841f9f58b3b_9 e
example : tests check_e841f9f58b3b_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三十条（节选）　对保护城市河渠水环境、水工程、水文化做出突出贡献的单位和个人，由市、区人民政府或者相关行政主管部门给予表彰。
表彰适用对象核对
-/
def check_cb13cb02385b_30 : Rule :=
  ⟨"对", "保护城市河渠水环境、水工程、水文化做出突出贡献的", true, true, "，由市、区人民政府或者相关行政主管部门给予", .praise⟩
theorem rule_cb13cb02385b_30 (e : Evidence) :
    review check_cb13cb02385b_30 e = .praise ↔ ready check_cb13cb02385b_30 e :=
  ready_iff check_cb13cb02385b_30 e
example : tests check_cb13cb02385b_30 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第八条（节选）　对在城市绿化工作中做出突出贡献的单位和个人，市、县、区人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c00ed16539d1_8 : Rule :=
  ⟨"对", "在城市绿化工作中做出突出贡献的", true, true, "，市、县、区人民政府应当给予", .both⟩
theorem rule_c00ed16539d1_8 (e : Evidence) :
    review check_c00ed16539d1_8 e = .both ↔ ready check_c00ed16539d1_8 e :=
  ready_iff check_c00ed16539d1_8 e
example : tests check_c00ed16539d1_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十五条（节选）　对于在汉魏故城保护工作中有显著成绩的单位或者个人，由市人民政府或者市文物行政部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2788ff0531ad_15 : Rule :=
  ⟨"对", "于在汉魏故城保护工作中有显著成绩的", true, true, "，由市人民政府或者市文物行政部门给予", .listed⟩
theorem rule_2788ff0531ad_15 (e : Evidence) :
    review check_2788ff0531ad_15 e = .listed ↔ ready check_2788ff0531ad_15 e :=
  ready_iff check_2788ff0531ad_15 e
example : tests check_2788ff0531ad_15 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第七条（节选）　市、县、区人民政府对牡丹种植、产业发展、品牌建设、传承推广等作出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7028c42ba2d4_7 : Rule :=
  ⟨"市、县、区人民政府对", "牡丹种植、产业发展、品牌建设、传承推广等作出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_7028c42ba2d4_7 (e : Evidence) :
    review check_7028c42ba2d4_7 e = .both ↔ ready check_7028c42ba2d4_7 e :=
  ready_iff check_7028c42ba2d4_7 e
example : tests check_7028c42ba2d4_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第九条（节选）　对环境保护教育工作成绩突出的单位和个人，市、县、区人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bc61a6a7e48a_9 : Rule :=
  ⟨"对", "环境保护教育工作成绩突出的", true, true, "，市、县、区人民政府应当给予", .both⟩
theorem rule_bc61a6a7e48a_9 (e : Evidence) :
    review check_bc61a6a7e48a_9 e = .both ↔ ready check_bc61a6a7e48a_9 e :=
  ready_iff check_bc61a6a7e48a_9 e
example : tests check_bc61a6a7e48a_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十八条（节选）　对于在隋唐洛阳城遗址保护工作中有显著成绩的单位或者个人，由市人民政府或者市文物行政部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8c0e0afa0314_18 : Rule :=
  ⟨"对", "于在隋唐洛阳城遗址保护工作中有显著成绩的", true, true, "，由市人民政府或者市文物行政部门给予", .listed⟩
theorem rule_8c0e0afa0314_18 (e : Evidence) :
    review check_8c0e0afa0314_18 e = .listed ↔ ready check_8c0e0afa0314_18 e :=
  ready_iff check_8c0e0afa0314_18 e
example : tests check_8c0e0afa0314_18 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第九条（节选）　对于在龙门石窟保护研究工作中有重要发明创造和做出突出贡献的单位和个人，市人民政府应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_6b80aebe99ad_9 : Rule :=
  ⟨"对", "于在龙门石窟保护研究工作中有重要发明创造和做出突出贡献的", true, true, "，市人民政府应当给予", .either⟩
theorem rule_6b80aebe99ad_9 (e : Evidence) :
    review check_6b80aebe99ad_9 e = .either ↔ ready check_6b80aebe99ad_9 e :=
  ready_iff check_6b80aebe99ad_9 e
example : tests check_6b80aebe99ad_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
