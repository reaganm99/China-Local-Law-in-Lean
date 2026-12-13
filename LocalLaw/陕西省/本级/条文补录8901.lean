import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第五十一条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；
责令改正事项核对
-/
def check_0d5e7ec4a0ea_51 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的", "上级主管机关", "改正", .unspecified⟩
theorem rule_0d5e7ec4a0ea_51 (e : Evidence) :
    review check_0d5e7ec4a0ea_51 e = .matched ↔ confirmed check_0d5e7ec4a0ea_51 e :=
  matched_iff check_0d5e7ec4a0ea_51 e
example : tests check_0d5e7ec4a0ea_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第六十二条（节选）　学校违反本条例规定的，由县级以上教育主管部门按照管理权限责令改正；
责令改正事项核对
-/
def check_754ec10b081f_62 : Rule :=
  ⟨"学校违反本条例规定的", "县级以上教育主管部门按照管理权限", "改正", .unspecified⟩
theorem rule_754ec10b081f_62 (e : Evidence) :
    review check_754ec10b081f_62 e = .matched ↔ confirmed check_754ec10b081f_62 e :=
  matched_iff check_754ec10b081f_62 e
example : tests check_754ec10b081f_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十三条（节选）　违反本条例第十三条规定，擅自占用、处置未经核准报废的公路、公路用地的，由交通运输主管部门责令恢复原状；
责令恢复事项核对
-/
def check_ac112346eb59_33 : Rule :=
  ⟨"违反本条例第十三条规定，擅自占用、处置未经核准报废的公路、公路用地的", "交通运输主管部门", "恢复原状", .unspecified⟩
theorem rule_ac112346eb59_33 (e : Evidence) :
    review check_ac112346eb59_33 e = .matched ↔ confirmed check_ac112346eb59_33 e :=
  matched_iff check_ac112346eb59_33 e
example : tests check_ac112346eb59_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十八条（节选）　县级以上人民代表大会财政经济委员会等有关专门委员会或者常务委员会有关工作机构未依法履行本条例规定的相关工作职责，造成严重后果的，由本级人民代表大会常务委员会责令限期改正；
责令限期改正事项核对
-/
def check_b507347d699a_48 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会等有关专门委员会或者常务委员会有关工作机构未依法履行本条例规定的相关工作职责，造成严重后果的", "本级人民代表大会常务委员会", "改正", .deadline⟩
theorem rule_b507347d699a_48 (e : Evidence) :
    review check_b507347d699a_48 e = .matched ↔ confirmed check_b507347d699a_48 e :=
  matched_iff check_b507347d699a_48 e
example : tests check_b507347d699a_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十三条（节选）　违反本条例第十六条第一款、第十七条第四款规定的，由县级以上人民政府或者其上级主管部门责令改正，
责令改正事项核对
-/
def check_b07df037f05a_23 : Rule :=
  ⟨"违反本条例第十六条第一款、第十七条第四款规定的", "县级以上人民政府或者其上级主管部门", "改正", .unspecified⟩
theorem rule_b07df037f05a_23 (e : Evidence) :
    review check_b07df037f05a_23 e = .matched ↔ confirmed check_b07df037f05a_23 e :=
  matched_iff check_b07df037f05a_23 e
example : tests check_b07df037f05a_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十七条（节选）　教师违反本办法第三十二条规定的，由县（市、区）教育行政部门责令改正，
责令改正事项核对
-/
def check_d267e6151080_47 : Rule :=
  ⟨"教师违反本办法第三十二条规定的", "县（市、区）教育行政部门", "改正", .unspecified⟩
theorem rule_d267e6151080_47 (e : Evidence) :
    review check_d267e6151080_47 e = .matched ↔ confirmed check_d267e6151080_47 e :=
  matched_iff check_d267e6151080_47 e
example : tests check_d267e6151080_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四十八条（节选）　职业学校、职业培训机构在职业教育活动中违反本办法规定的，由县级以上教育、人力资源社会保障部门或者其他有关部门责令改正；
责令改正事项核对
-/
def check_732fcf0854bd_48 : Rule :=
  ⟨"职业学校、职业培训机构在职业教育活动中违反本办法规定的", "县级以上教育、人力资源社会保障部门或者其他有关部门", "改正", .unspecified⟩
theorem rule_732fcf0854bd_48 (e : Evidence) :
    review check_732fcf0854bd_48 e = .matched ↔ confirmed check_732fcf0854bd_48 e :=
  matched_iff check_732fcf0854bd_48 e
example : tests check_732fcf0854bd_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第七十三条（节选）　违反本条例第二十八条、第三十一条第二款、第三十三条第一款、第三十四条规定，施工单位未履行施工质量和安全生产义务的，由建设工程质量安全监督机构责令限期改正；
责令限期改正事项核对
-/
def check_942a65b11222_73 : Rule :=
  ⟨"违反本条例第二十八条、第三十一条第二款、第三十三条第一款、第三十四条规定，施工单位未履行施工质量和安全生产义务的", "建设工程质量安全监督机构", "改正", .deadline⟩
theorem rule_942a65b11222_73 (e : Evidence) :
    review check_942a65b11222_73 e = .matched ↔ confirmed check_942a65b11222_73 e :=
  matched_iff check_942a65b11222_73 e
example : tests check_942a65b11222_73 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十二条（节选）　违反本条例规定，擅自决定拆除、翻建市政公共设施的，由本级或者上级人民政府责令改正，
责令改正事项核对
-/
def check_3d8e0b707c23_62 : Rule :=
  ⟨"违反本条例规定，擅自决定拆除、翻建市政公共设施的", "本级或者上级人民政府", "改正", .unspecified⟩
theorem rule_3d8e0b707c23_62 (e : Evidence) :
    review check_3d8e0b707c23_62 e = .matched ↔ confirmed check_3d8e0b707c23_62 e :=
  matched_iff check_3d8e0b707c23_62 e
example : tests check_3d8e0b707c23_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五十三条（节选）　公共机构违反本条例第三十一条第四款、第三十三条第二款规定的，由本级管理机关事务工作的机构会同有关部门责令限期改正；
责令限期改正事项核对
-/
def check_4c1341e9c87e_53 : Rule :=
  ⟨"公共机构违反本条例第三十一条第四款、第三十三条第二款规定的", "本级管理机关事务工作的机构会同有关部门", "改正", .deadline⟩
theorem rule_4c1341e9c87e_53 (e : Evidence) :
    review check_4c1341e9c87e_53 e = .matched ↔ confirmed check_4c1341e9c87e_53 e :=
  matched_iff check_4c1341e9c87e_53 e
example : tests check_4c1341e9c87e_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十二条（节选）　违反本条例第十七条第一款规定，由县级以上财政部门或者价格主管部门或者上级人民政府责令改正，
责令改正事项核对
-/
def check_3a6329e2eed0_32 : Rule :=
  ⟨"违反本条例第十七条第一款规定", "县级以上财政部门或者价格主管部门或者上级人民政府", "改正", .unspecified⟩
theorem rule_3a6329e2eed0_32 (e : Evidence) :
    review check_3a6329e2eed0_32 e = .matched ↔ confirmed check_3a6329e2eed0_32 e :=
  matched_iff check_3a6329e2eed0_32 e
example : tests check_3a6329e2eed0_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十六条（节选）　违反本条例第二十八条规定，由县级以上财政部门或者价格主管部门责令停止违法行为，
责令停止事项核对
-/
def check_3a6329e2eed0_36 : Rule :=
  ⟨"违反本条例第二十八条规定", "县级以上财政部门或者价格主管部门", "停止违法行为", .unspecified⟩
theorem rule_3a6329e2eed0_36 (e : Evidence) :
    review check_3a6329e2eed0_36 e = .matched ↔ confirmed check_3a6329e2eed0_36 e :=
  matched_iff check_3a6329e2eed0_36 e
example : tests check_3a6329e2eed0_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
