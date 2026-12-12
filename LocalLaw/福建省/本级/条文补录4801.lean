import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第九条（节选）　对在专利工作中作出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_cb3d125c8f0f_9 : Rule :=
  ⟨"对", "在专利工作中作出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_cb3d125c8f0f_9 (e : Evidence) :
    review check_cb3d125c8f0f_9 e = .listed ↔ ready check_cb3d125c8f0f_9 e :=
  ready_iff check_cb3d125c8f0f_9 e
example : tests check_cb3d125c8f0f_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十七条（节选）　省人大常委会、省人民政府可以按照有关规定，对代表建议、批评和意见办理工作成绩显著的单位和个人给予表彰。
表彰适用对象核对
-/
def check_99fcf72dac5d_37 : Rule :=
  ⟨"省人大常委会、省人民政府可以按照有关规定，对", "代表建议、批评和意见办理工作成绩显著的", true, true, "给予", .praise⟩
theorem rule_99fcf72dac5d_37 (e : Evidence) :
    review check_99fcf72dac5d_37 e = .praise ↔ ready check_99fcf72dac5d_37 e :=
  ready_iff check_99fcf72dac5d_37 e
example : tests check_99fcf72dac5d_37 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十四条（节选）　对推广应用散装水泥、预拌混凝土和预拌砂浆工作做出显著成绩的单位和个人，由县级以上地方人民政府或者有关部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c40d9fef15ef_14 : Rule :=
  ⟨"对", "推广应用散装水泥、预拌混凝土和预拌砂浆工作做出显著成绩的", true, true, "，由县级以上地方人民政府或者有关部门给予", .listed⟩
theorem rule_c40d9fef15ef_14 (e : Evidence) :
    review check_c40d9fef15ef_14 e = .listed ↔ ready check_c40d9fef15ef_14 e :=
  ready_iff check_c40d9fef15ef_14 e
example : tests check_c40d9fef15ef_14 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第六条（节选）　县级以上地方人民政府对在发展现代农业和促进农民增收中发挥显著作用的农民专业合作社及其带头人，以及在指导、扶持、服务农民专业合作社发展中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a8884e08eb54_6 : Rule :=
  ⟨"县级以上地方人民政府对", "在发展现代农业和促进农民增收中发挥显著作用的农民专业合作社及其带头人，以及在指导、扶持、服务农民专业合作社发展中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_a8884e08eb54_6 (e : Evidence) :
    review check_a8884e08eb54_6 e = .both ↔ ready check_a8884e08eb54_6 e :=
  ready_iff check_a8884e08eb54_6 e
example : tests check_a8884e08eb54_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第七条（节选）　县级以上地方人民政府及其有关部门对在历史文化名城、街区、名镇、名村，传统村落和历史建筑保护工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_87beb5c038b7_7 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门对", "在历史文化名城、街区、名镇、名村，传统村落和历史建筑保护工作中做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_87beb5c038b7_7 (e : Evidence) :
    review check_87beb5c038b7_7 e = .both ↔ ready check_87beb5c038b7_7 e :=
  ready_iff check_87beb5c038b7_7 e
example : tests check_87beb5c038b7_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第七条（节选）　地方各级人民政府对在基本农田保护工作中取得显著成绩的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_bd5961d96c6d_7 : Rule :=
  ⟨"地方各级人民政府对", "在基本农田保护工作中取得显著成绩的", true, true, "，应当给予", .reward⟩
theorem rule_bd5961d96c6d_7 (e : Evidence) :
    review check_bd5961d96c6d_7 e = .reward ↔ ready check_bd5961d96c6d_7 e :=
  ready_iff check_bd5961d96c6d_7 e
example : tests check_bd5961d96c6d_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第五条（节选）　对在会计工作中作出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f07590512103_5 : Rule :=
  ⟨"对", "在会计工作中作出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_f07590512103_5 (e : Evidence) :
    review check_f07590512103_5 e = .listed ↔ ready check_f07590512103_5 e :=
  ready_iff check_f07590512103_5 e
example : tests check_f07590512103_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第七条（节选）　县级以上地方人民政府、语言文字工作委员会和其他有关部门对在国家通用语言文字使用和管理工作中做出突出成绩的单位和个人予以表彰。
表彰适用对象核对
-/
def check_7c0a4edf3beb_7 : Rule :=
  ⟨"县级以上地方人民政府、语言文字工作委员会和其他有关部门对", "在国家通用语言文字使用和管理工作中做出突出成绩的", true, true, "予以", .praise⟩
theorem rule_7c0a4edf3beb_7 (e : Evidence) :
    review check_7c0a4edf3beb_7 e = .praise ↔ ready check_7c0a4edf3beb_7 e :=
  ready_iff check_7c0a4edf3beb_7 e
example : tests check_7c0a4edf3beb_7 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十三条（节选）　各级人民政府应定期检查扫除文盲规划的落实情况，对在扫除文盲工作中做出显著成绩的单位和个人，给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_7db38cd1d778_13 : Rule :=
  ⟨"各级人民政府应定期检查扫除文盲规划的落实情况，对", "在扫除文盲工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_7db38cd1d778_13 (e : Evidence) :
    review check_7db38cd1d778_13 e = .both ↔ ready check_7db38cd1d778_13 e :=
  ready_iff check_7db38cd1d778_13 e
example : tests check_7db38cd1d778_13 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第九条（节选）　对在文物保护、管理、利用和捐赠中作出突出贡献的单位或者个人，县级以上地方人民政府及其文物行政主管部门应当依法给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a0463a945a8f_9 : Rule :=
  ⟨"对", "在文物保护、管理、利用和捐赠中作出突出贡献的", true, true, "，县级以上地方人民政府及其文物行政主管部门应当依法给予", .both⟩
theorem rule_a0463a945a8f_9 (e : Evidence) :
    review check_a0463a945a8f_9 e = .both ↔ ready check_a0463a945a8f_9 e :=
  ready_iff check_a0463a945a8f_9 e
example : tests check_a0463a945a8f_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十条（节选）　县级以上地方人民政府对处理林木林地权属争议工作做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4d05489d519a_10 : Rule :=
  ⟨"县级以上地方人民政府对", "处理林木林地权属争议工作做出突出贡献的", true, true, "给予", .both⟩
theorem rule_4d05489d519a_10 (e : Evidence) :
    review check_4d05489d519a_10 e = .both ↔ ready check_4d05489d519a_10 e :=
  ready_iff check_4d05489d519a_10 e
example : tests check_4d05489d519a_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第八条（节选）　对在生态公益林建设、保护和管理工作中作出突出贡献的单位和个人，县级以上地方人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f4396bc09c9d_8 : Rule :=
  ⟨"对", "在生态公益林建设、保护和管理工作中作出突出贡献的", true, true, "，县级以上地方人民政府给予", .both⟩
theorem rule_f4396bc09c9d_8 (e : Evidence) :
    review check_f4396bc09c9d_8 e = .both ↔ ready check_f4396bc09c9d_8 e :=
  ready_iff check_f4396bc09c9d_8 e
example : tests check_f4396bc09c9d_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十三条（节选）　县级以上地方人民政府对在知识产权保护和促进工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予奖励。
奖励适用对象核对
-/
def check_1a181ee11d8c_43 : Rule :=
  ⟨"县级以上地方人民政府对", "在知识产权保护和促进工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .reward⟩
theorem rule_1a181ee11d8c_43 (e : Evidence) :
    review check_1a181ee11d8c_43 e = .reward ↔ ready check_1a181ee11d8c_43 e :=
  ready_iff check_1a181ee11d8c_43 e
example : tests check_1a181ee11d8c_43 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五条（节选）　对在种质资源保护和良种选育、引进、推广等工作中成绩显著的单位或者个人，依照有关规定给予奖励。
奖励适用对象核对
-/
def check_8bdf4ba8a836_5 : Rule :=
  ⟨"对", "在种质资源保护和良种选育、引进、推广等工作中成绩显著的", true, true, "，依照有关规定给予", .reward⟩
theorem rule_8bdf4ba8a836_5 (e : Evidence) :
    review check_8bdf4ba8a836_5 e = .reward ↔ ready check_8bdf4ba8a836_5 e :=
  ready_iff check_8bdf4ba8a836_5 e
example : tests check_8bdf4ba8a836_5 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十五条（节选）　对在闽台关系档案保护工作中作出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_ed8422b99659_15 : Rule :=
  ⟨"对", "在闽台关系档案保护工作中作出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_ed8422b99659_15 (e : Evidence) :
    review check_ed8422b99659_15 e = .listed ↔ ready check_ed8422b99659_15 e :=
  ready_iff check_ed8422b99659_15 e
example : tests check_ed8422b99659_15 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第八条（节选）　对在防汛抗洪中做出显著成绩的单位和个人，由县级以上地方人民政府给予表彰。
表彰适用对象核对
-/
def check_f0948cd3f72e_8 : Rule :=
  ⟨"对", "在防汛抗洪中做出显著成绩的", true, true, "，由县级以上地方人民政府给予", .praise⟩
theorem rule_f0948cd3f72e_8 (e : Evidence) :
    review check_f0948cd3f72e_8 e = .praise ↔ ready check_f0948cd3f72e_8 e :=
  ready_iff check_f0948cd3f72e_8 e
example : tests check_f0948cd3f72e_8 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
