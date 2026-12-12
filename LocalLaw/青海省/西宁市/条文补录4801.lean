import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第八条（节选）　对在城市园林绿化工作中做出突出贡献的单位和个人，市、县（区）人民政府、园区管委会给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1afd785b7837_8 : Rule :=
  ⟨"对", "在城市园林绿化工作中做出突出贡献的", true, true, "，市、县（区）人民政府、园区管委会给予", .both⟩
theorem rule_1afd785b7837_8 (e : Evidence) :
    review check_1afd785b7837_8 e = .both ↔ ready check_1afd785b7837_8 e :=
  ready_iff check_1afd785b7837_8 e
example : tests check_1afd785b7837_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第八条（节选）　各级人民政府对在城建档案工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a064dd8dea17_8 : Rule :=
  ⟨"各级人民政府对", "在城建档案工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_a064dd8dea17_8 (e : Evidence) :
    review check_a064dd8dea17_8 e = .both ↔ ready check_a064dd8dea17_8 e :=
  ready_iff check_a064dd8dea17_8 e
example : tests check_a064dd8dea17_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十一条（节选）　对在市政设施养护维修和保护工作中成绩显著的单位和个人，由市、县（区）人民政府按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_972e51a6eb71_11 : Rule :=
  ⟨"对", "在市政设施养护维修和保护工作中成绩显著的", true, true, "，由市、县（区）人民政府按照国家和本省有关规定给予", .both⟩
theorem rule_972e51a6eb71_11 (e : Evidence) :
    review check_972e51a6eb71_11 e = .both ↔ ready check_972e51a6eb71_11 e :=
  ready_iff check_972e51a6eb71_11 e
example : tests check_972e51a6eb71_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第八条（节选）　市、县（区）人民政府对在建设示范中心城市工作中成绩显著或者贡献突出的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_97d706d20909_8 : Rule :=
  ⟨"市、县（区）人民政府对", "在建设示范中心城市工作中成绩显著或者贡献突出的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_97d706d20909_8 (e : Evidence) :
    review check_97d706d20909_8 e = .listed ↔ ready check_97d706d20909_8 e :=
  ready_iff check_97d706d20909_8 e
example : tests check_97d706d20909_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第七条（节选）　市、县（区）人民政府、园区管委会应当对在建设绿色发展样板城市工作中做出显著成绩的单位和个人予以表彰。
表彰适用对象核对
-/
def check_1445905ad4fa_7 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会应当对", "在建设绿色发展样板城市工作中做出显著成绩的", true, true, "予以", .praise⟩
theorem rule_1445905ad4fa_7 (e : Evidence) :
    review check_1445905ad4fa_7 e = .praise ↔ ready check_1445905ad4fa_7 e :=
  ready_iff check_1445905ad4fa_7 e
example : tests check_1445905ad4fa_7 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第五条（节选）　对在防雷减灾工作中有突出贡献的单位和个人，由市、县人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c9ecac3a64b9_5 : Rule :=
  ⟨"对", "在防雷减灾工作中有突出贡献的", true, true, "，由市、县人民政府给予", .both⟩
theorem rule_c9ecac3a64b9_5 (e : Evidence) :
    review check_c9ecac3a64b9_5 e = .both ↔ ready check_c9ecac3a64b9_5 e :=
  ready_iff check_c9ecac3a64b9_5 e
example : tests check_c9ecac3a64b9_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
