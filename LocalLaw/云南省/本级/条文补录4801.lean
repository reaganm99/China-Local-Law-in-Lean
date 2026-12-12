import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第九条（节选）　对在自贸试验区改革创新工作中做出重大贡献或者突出成绩的单位和个人按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_91637a509686_9 : Rule :=
  ⟨"对", "在自贸试验区改革创新工作中做出重大贡献或者突出成绩的", true, true, "按照国家和本省有关规定给予", .combined⟩
theorem rule_91637a509686_9 (e : Evidence) :
    review check_91637a509686_9 e = .combined ↔ ready check_91637a509686_9 e :=
  ready_iff check_91637a509686_9 e
example : tests check_91637a509686_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十八条（节选）　县级以上人民政府及人事行政部门，系统、行业主管部门对继续教育工作成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8d91c83b2b61_18 : Rule :=
  ⟨"县级以上人民政府及人事行政部门，系统、行业主管部门对", "继续教育工作成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_8d91c83b2b61_18 (e : Evidence) :
    review check_8d91c83b2b61_18 e = .both ↔ ready check_8d91c83b2b61_18 e :=
  ready_iff check_8d91c83b2b61_18 e
example : tests check_8d91c83b2b61_18 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十八条（节选）　对在丽江古城保护管理工作中作出显著成绩的单位和个人，由丽江市人民政府给予表彰奖励。
表彰奖励适用对象核对
-/
def check_94c6a4fb732b_28 : Rule :=
  ⟨"对", "在丽江古城保护管理工作中作出显著成绩的", true, true, "，由丽江市人民政府给予", .combined⟩
theorem rule_94c6a4fb732b_28 (e : Evidence) :
    review check_94c6a4fb732b_28 e = .combined ↔ ready check_94c6a4fb732b_28 e :=
  ready_iff check_94c6a4fb732b_28 e
example : tests check_94c6a4fb732b_28 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第五条（节选）　县级以上人民政府对在促进科技成果转化工作中作出突出贡献的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_063ba18f75c9_5 : Rule :=
  ⟨"县级以上人民政府对", "在促进科技成果转化工作中作出突出贡献的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_063ba18f75c9_5 (e : Evidence) :
    review check_063ba18f75c9_5 e = .both ↔ ready check_063ba18f75c9_5 e :=
  ready_iff check_063ba18f75c9_5 e
example : tests check_063ba18f75c9_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第七条（节选）　县级以上人民政府对在信息化工作中取得显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e153af2ce67c_7 : Rule :=
  ⟨"县级以上人民政府对", "在信息化工作中取得显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_e153af2ce67c_7 (e : Evidence) :
    review check_e153af2ce67c_7 e = .both ↔ ready check_e153af2ce67c_7 e :=
  ready_iff check_e153af2ce67c_7 e
example : tests check_e153af2ce67c_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第六条（节选）　对在发展农业机械事业中做出显著成绩的单位和个人，由县级以上人民政府或者农业机械管理部门给予表彰奖励。
表彰奖励适用对象核对
-/
def check_98bcad48424e_6 : Rule :=
  ⟨"对", "在发展农业机械事业中做出显著成绩的", true, true, "，由县级以上人民政府或者农业机械管理部门给予", .combined⟩
theorem rule_98bcad48424e_6 (e : Evidence) :
    review check_98bcad48424e_6 e = .combined ↔ ready check_98bcad48424e_6 e :=
  ready_iff check_98bcad48424e_6 e
example : tests check_98bcad48424e_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第八条（节选）　对在种子工作中成绩显著的单位和个人，按照国家和省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_013ccef456ad_8 : Rule :=
  ⟨"对", "在种子工作中成绩显著的", true, true, "，按照国家和省的有关规定给予", .both⟩
theorem rule_013ccef456ad_8 (e : Evidence) :
    review check_013ccef456ad_8 e = .both ↔ ready check_013ccef456ad_8 e :=
  ready_iff check_013ccef456ad_8 e
example : tests check_013ccef456ad_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第六条（节选）　对在发展新型墙体材料工作中成绩显著的单位和个人，由县级以上人民政府或者新型墙体材料行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_224995b3831f_6 : Rule :=
  ⟨"对", "在发展新型墙体材料工作中成绩显著的", true, true, "，由县级以上人民政府或者新型墙体材料行政主管部门给予", .both⟩
theorem rule_224995b3831f_6 (e : Evidence) :
    review check_224995b3831f_6 e = .both ↔ ready check_224995b3831f_6 e :=
  ready_iff check_224995b3831f_6 e
example : tests check_224995b3831f_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十六条（节选）　城市人民政府或者有关部门应当对在城市民族工作中成绩显著的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_68a1d5296313_26 : Rule :=
  ⟨"城市人民政府或者有关部门应当对", "在城市民族工作中成绩显著的", true, true, "，给予", .both⟩
theorem rule_68a1d5296313_26 (e : Evidence) :
    review check_68a1d5296313_26 e = .both ↔ ready check_68a1d5296313_26 e :=
  ready_iff check_68a1d5296313_26 e
example : tests check_68a1d5296313_26 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第四条（节选）　对在基本农田保护和管理工作中取得显著成绩的单位和个人，由县级以上人民政府或者有关部门给予表彰奖励。
表彰奖励适用对象核对
-/
def check_9db4b5cfef9b_4 : Rule :=
  ⟨"对", "在基本农田保护和管理工作中取得显著成绩的", true, true, "，由县级以上人民政府或者有关部门给予", .combined⟩
theorem rule_9db4b5cfef9b_4 (e : Evidence) :
    review check_9db4b5cfef9b_4 e = .combined ↔ ready check_9db4b5cfef9b_4 e :=
  ready_iff check_9db4b5cfef9b_4 e
example : tests check_9db4b5cfef9b_4 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十条（节选）　对在学校安全工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_97b28c9ae061_10 : Rule :=
  ⟨"对", "在学校安全工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_97b28c9ae061_10 (e : Evidence) :
    review check_97b28c9ae061_10 e = .both ↔ ready check_97b28c9ae061_10 e :=
  ready_iff check_97b28c9ae061_10 e
example : tests check_97b28c9ae061_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十三条（节选）　对工作成绩突出的居民委员会，以及开展居民工作有突出贡献的单位和个人，各级人民政府及其有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ec663dc1983d_23 : Rule :=
  ⟨"对", "工作成绩突出的居民委员会，以及开展居民工作有突出贡献的", true, true, "，各级人民政府及其有关部门应当给予", .both⟩
theorem rule_ec663dc1983d_23 (e : Evidence) :
    review check_ec663dc1983d_23 e = .both ↔ ready check_ec663dc1983d_23 e :=
  ready_iff check_ec663dc1983d_23 e
example : tests check_ec663dc1983d_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十七条（节选）　对促进技术成果商品化，在技术贸易活动和维护技术市场秩序中有显著成绩的单位和个人，由县级以上人民政府或者科学技术行政主管部门等给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_082ac1a05497_27 : Rule :=
  ⟨"对", "促进技术成果商品化，在技术贸易活动和维护技术市场秩序中有显著成绩的", true, true, "，由县级以上人民政府或者科学技术行政主管部门等给予", .both⟩
theorem rule_082ac1a05497_27 (e : Evidence) :
    review check_082ac1a05497_27 e = .both ↔ ready check_082ac1a05497_27 e :=
  ready_iff check_082ac1a05497_27 e
example : tests check_082ac1a05497_27 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第七条（节选）　昭通市人民政府对在水库保护工作中作出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bd7f344690f6_7 : Rule :=
  ⟨"昭通市人民政府对", "在水库保护工作中作出突出贡献的", true, true, "，给予", .both⟩
theorem rule_bd7f344690f6_7 (e : Evidence) :
    review check_bd7f344690f6_7 e = .both ↔ ready check_bd7f344690f6_7 e :=
  ready_iff check_bd7f344690f6_7 e
example : tests check_bd7f344690f6_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十五条（节选）　对在法制宣传教育工作中做出显著成绩的单位或者个人，由同级人民政府或主管部门给予表彰奖励。
表彰奖励适用对象核对
-/
def check_1b19e59470e3_25 : Rule :=
  ⟨"对", "在法制宣传教育工作中做出显著成绩的", true, true, "，由同级人民政府或主管部门给予", .combined⟩
theorem rule_1b19e59470e3_25 (e : Evidence) :
    review check_1b19e59470e3_25 e = .combined ↔ ready check_1b19e59470e3_25 e :=
  ready_iff check_1b19e59470e3_25 e
example : tests check_1b19e59470e3_25 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十条（节选）　县级以上人民政府对保护和改善生态环境作出显著成绩的单位和个人，按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_7c44ac69deaa_10 : Rule :=
  ⟨"县级以上人民政府对", "保护和改善生态环境作出显著成绩的", true, true, "，按照国家和本省有关规定给予", .combined⟩
theorem rule_7c44ac69deaa_10 (e : Evidence) :
    review check_7c44ac69deaa_10 e = .combined ↔ ready check_7c44ac69deaa_10 e :=
  ready_iff check_7c44ac69deaa_10 e
example : tests check_7c44ac69deaa_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第二十条（节选）　各级人民政府或者有关部门、单位对在科普工作中作出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_38bcbcf0f3e8_20 : Rule :=
  ⟨"各级人民政府或者有关部门、单位对", "在科普工作中作出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_38bcbcf0f3e8_20 (e : Evidence) :
    review check_38bcbcf0f3e8_20 e = .both ↔ ready check_38bcbcf0f3e8_20 e :=
  ready_iff check_38bcbcf0f3e8_20 e
example : tests check_38bcbcf0f3e8_20 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十条（节选）　县级以上人民政府或者有关部门按照国家和本省的有关规定，对为红十字事业作出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_73c3d006b287_10 : Rule :=
  ⟨"县级以上人民政府或者有关部门按照国家和本省的有关规定，对", "为红十字事业作出突出贡献的", true, true, "给予", .combined⟩
theorem rule_73c3d006b287_10 (e : Evidence) :
    review check_73c3d006b287_10 e = .combined ↔ ready check_73c3d006b287_10 e :=
  ready_iff check_73c3d006b287_10 e
example : tests check_73c3d006b287_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第九条（节选）　县级以上人民政府对在艾滋病防治工作中做出显著成绩和贡献的单位和个人，按照国家和本省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e18947a3f914_9 : Rule :=
  ⟨"县级以上人民政府对", "在艾滋病防治工作中做出显著成绩和贡献的", true, true, "，按照国家和本省的有关规定给予", .both⟩
theorem rule_e18947a3f914_9 (e : Evidence) :
    review check_e18947a3f914_9 e = .both ↔ ready check_e18947a3f914_9 e :=
  ready_iff check_e18947a3f914_9 e
example : tests check_e18947a3f914_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第八条（节选）　县级以上人民政府和有关部门对在道路交通安全工作中作出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_3448b42a8954_8 : Rule :=
  ⟨"县级以上人民政府和有关部门对", "在道路交通安全工作中作出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_3448b42a8954_8 (e : Evidence) :
    review check_3448b42a8954_8 e = .both ↔ ready check_3448b42a8954_8 e :=
  ready_iff check_3448b42a8954_8 e
example : tests check_3448b42a8954_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
