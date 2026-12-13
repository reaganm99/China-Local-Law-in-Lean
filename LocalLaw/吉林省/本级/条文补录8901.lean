import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四十九条（节选）　违反本条例规定，管理专利工作的部门参与向社会推荐专利产品等经营活动的，由其上级机关或者监察机关责令改正，
责令改正事项核对
-/
def check_8ba98cc32898_49 : Rule :=
  ⟨"违反本条例规定，管理专利工作的部门参与向社会推荐专利产品等经营活动的", "其上级机关或者监察机关", "改正", .unspecified⟩
theorem rule_8ba98cc32898_49 (e : Evidence) :
    review check_8ba98cc32898_49 e = .matched ↔ confirmed check_8ba98cc32898_49 e :=
  matched_iff check_8ba98cc32898_49 e
example : tests check_8ba98cc32898_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十六条（节选）　学校违反本条例第十五条第一款规定的，由县级以上人民政府教育主管部门按照管理权限责令改正；
责令改正事项核对
-/
def check_1924b68527be_46 : Rule :=
  ⟨"学校违反本条例第十五条第一款规定的", "县级以上人民政府教育主管部门按照管理权限", "改正", .unspecified⟩
theorem rule_1924b68527be_46 (e : Evidence) :
    review check_1924b68527be_46 e = .matched ↔ confirmed check_1924b68527be_46 e :=
  matched_iff check_1924b68527be_46 e
example : tests check_1924b68527be_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十条（节选）　伪造、冒用或者使用过期的农业机械推广鉴定证书或者非法使用专用标志的，由县级以上人民政府农业机械行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_5659c0141131_50 : Rule :=
  ⟨"伪造、冒用或者使用过期的农业机械推广鉴定证书或者非法使用专用标志的", "县级以上人民政府农业机械行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_5659c0141131_50 (e : Evidence) :
    review check_5659c0141131_50 e = .matched ↔ confirmed check_5659c0141131_50 e :=
  matched_iff check_5659c0141131_50 e
example : tests check_5659c0141131_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第七十一条（节选）　在市、镇规划区内，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设。
责令停止事项核对
-/
def check_65f2c8c814b3_71 : Rule :=
  ⟨"在市、镇规划区内，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的", "县级以上人民政府城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_65f2c8c814b3_71 (e : Evidence) :
    review check_65f2c8c814b3_71 e = .matched ↔ confirmed check_65f2c8c814b3_71 e :=
  matched_iff check_65f2c8c814b3_71 e
example : tests check_65f2c8c814b3_71 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十四条（节选）　有关国家机关或者其他组织未履行本条例规定职责的，由其主管机关责令限期改正；
责令限期改正事项核对
-/
def check_7e9aa5386f95_54 : Rule :=
  ⟨"有关国家机关或者其他组织未履行本条例规定职责的", "其主管机关", "改正", .deadline⟩
theorem rule_7e9aa5386f95_54 (e : Evidence) :
    review check_7e9aa5386f95_54 e = .matched ↔ confirmed check_7e9aa5386f95_54 e :=
  matched_iff check_7e9aa5386f95_54 e
example : tests check_7e9aa5386f95_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第九十一条（节选）　行政机关、公共企事业单位未按照全省数字化基础设施统筹规划和公共数据共享开放的要求，建设公共数据平台或者政务信息系统，造成重复建设或者影响共享开放的，由本级人民政府或者有关部门责令限期改正，
责令限期改正事项核对
-/
def check_d64efb7df639_91 : Rule :=
  ⟨"行政机关、公共企事业单位未按照全省数字化基础设施统筹规划和公共数据共享开放的要求，建设公共数据平台或者政务信息系统，造成重复建设或者影响共享开放的", "本级人民政府或者有关部门", "改正", .deadline⟩
theorem rule_d64efb7df639_91 (e : Evidence) :
    review check_d64efb7df639_91 e = .matched ↔ confirmed check_d64efb7df639_91 e :=
  matched_iff check_d64efb7df639_91 e
example : tests check_d64efb7df639_91 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第九十二条（节选）　违反本条例第二十七条第二款、第二十八条、第二十九条第一款、第三十条、第三十一条、第三十五条规定的，由县级以上大数据主管部门或者有关部门责令限期改正；
责令限期改正事项核对
-/
def check_d64efb7df639_92 : Rule :=
  ⟨"违反本条例第二十七条第二款、第二十八条、第二十九条第一款、第三十条、第三十一条、第三十五条规定的", "县级以上大数据主管部门或者有关部门", "改正", .deadline⟩
theorem rule_d64efb7df639_92 (e : Evidence) :
    review check_d64efb7df639_92 e = .matched ↔ confirmed check_d64efb7df639_92 e :=
  matched_iff check_d64efb7df639_92 e
example : tests check_d64efb7df639_92 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十七条（节选）　违反本办法第十四条，以性别为由拒绝录取女性、提高对女性录取标准或者限制女性录取比例的，由教育行政部门责令改正；
责令改正事项核对
-/
def check_f642563e0525_37 : Rule :=
  ⟨"违反本办法第十四条，以性别为由拒绝录取女性、提高对女性录取标准或者限制女性录取比例的", "教育行政部门", "改正", .unspecified⟩
theorem rule_f642563e0525_37 (e : Evidence) :
    review check_f642563e0525_37 e = .matched ↔ confirmed check_f642563e0525_37 e :=
  matched_iff check_f642563e0525_37 e
example : tests check_f642563e0525_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十九条（节选）　违反本办法第十九条第一款，以性别为由拒绝录（聘）用妇女或者提高对妇女的录（聘）用标准的，由单位的主管部门或者上级机关责令改正；
责令改正事项核对
-/
def check_f642563e0525_39 : Rule :=
  ⟨"违反本办法第十九条第一款，以性别为由拒绝录（聘）用妇女或者提高对妇女的录（聘）用标准的", "单位的主管部门或者上级机关", "改正", .unspecified⟩
theorem rule_f642563e0525_39 (e : Evidence) :
    review check_f642563e0525_39 e = .matched ↔ confirmed check_f642563e0525_39 e :=
  matched_iff check_f642563e0525_39 e
example : tests check_f642563e0525_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十三条（节选）　国家机关及其工作人员不履行或者不正确履行铸牢中华民族共同体意识、促进民族团结进步法定职责的，由其主管部门或者有关机关责令改正；
责令改正事项核对
-/
def check_a981f432ac65_53 : Rule :=
  ⟨"国家机关及其工作人员不履行或者不正确履行铸牢中华民族共同体意识、促进民族团结进步法定职责的", "其主管部门或者有关机关", "改正", .unspecified⟩
theorem rule_a981f432ac65_53 (e : Evidence) :
    review check_a981f432ac65_53 e = .matched ↔ confirmed check_a981f432ac65_53 e :=
  matched_iff check_a981f432ac65_53 e
example : tests check_a981f432ac65_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六十二条（节选）　违反本条例规定，拒不缴纳水土保持补偿费的，由县级以上人民政府水行政主管部门责令限期缴纳；
责令限期改正事项核对
-/
def check_090c60e210c8_62 : Rule :=
  ⟨"违反本条例规定，拒不缴纳水土保持补偿费的", "县级以上人民政府水行政主管部门", "缴纳", .deadline⟩
theorem rule_090c60e210c8_62 (e : Evidence) :
    review check_090c60e210c8_62 e = .matched ↔ confirmed check_090c60e210c8_62 e :=
  matched_iff check_090c60e210c8_62 e
example : tests check_090c60e210c8_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第七十五条（节选）　违反本条例第三十五条第一款规定，建设单位未依法报批建设项目环境影响报告书、报告表，擅自开工建设的，由生态环境主管部门责令停止建设，
责令停止事项核对
-/
def check_e8d0998cc9fc_75 : Rule :=
  ⟨"违反本条例第三十五条第一款规定，建设单位未依法报批建设项目环境影响报告书、报告表，擅自开工建设的", "生态环境主管部门", "停止建设", .unspecified⟩
theorem rule_e8d0998cc9fc_75 (e : Evidence) :
    review check_e8d0998cc9fc_75 e = .matched ↔ confirmed check_e8d0998cc9fc_75 e :=
  matched_iff check_e8d0998cc9fc_75 e
example : tests check_e8d0998cc9fc_75 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第二十条（节选）　对未取得采矿许可证开采矿产资源的，由县级以上人民政府地质矿产主管部门责令停止开采，
责令停止事项核对
-/
def check_60f8bc77ca1d_20 : Rule :=
  ⟨"对未取得采矿许可证开采矿产资源的", "县级以上人民政府地质矿产主管部门", "停止开采", .unspecified⟩
theorem rule_60f8bc77ca1d_20 (e : Evidence) :
    review check_60f8bc77ca1d_20 e = .matched ↔ confirmed check_60f8bc77ca1d_20 e :=
  matched_iff check_60f8bc77ca1d_20 e
example : tests check_60f8bc77ca1d_20 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十三条（节选）　自然保护区管理机构违反本条例规定，拒绝环境保护行政主管部门或有关自然保护区行政主管部门的监督检查，或者在检查时弄虚作假的，由县级以上人民政府环境保护行政主管部门或有关自然保护区行政主管部门责令其改正，
责令改正事项核对
-/
def check_28637dc7c46c_23 : Rule :=
  ⟨"自然保护区管理机构违反本条例规定，拒绝环境保护行政主管部门或有关自然保护区行政主管部门的监督检查，或者在检查时弄虚作假的", "县级以上人民政府环境保护行政主管部门或有关自然保护区行政主管部门", "其改正", .unspecified⟩
theorem rule_28637dc7c46c_23 (e : Evidence) :
    review check_28637dc7c46c_23 e = .matched ↔ confirmed check_28637dc7c46c_23 e :=
  matched_iff check_28637dc7c46c_23 e
example : tests check_28637dc7c46c_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第四十六条（节选）　县级以上人民政府未依照本条例履行组织、领导、保障艾滋病防治工作职责，或者未采取艾滋病防治和救助措施的，由上级人民政府责令改正，
责令改正事项核对
-/
def check_5bf8b144e547_46 : Rule :=
  ⟨"县级以上人民政府未依照本条例履行组织、领导、保障艾滋病防治工作职责，或者未采取艾滋病防治和救助措施的", "上级人民政府", "改正", .unspecified⟩
theorem rule_5bf8b144e547_46 (e : Evidence) :
    review check_5bf8b144e547_46 e = .matched ↔ confirmed check_5bf8b144e547_46 e :=
  matched_iff check_5bf8b144e547_46 e
example : tests check_5bf8b144e547_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第四十七条（节选）　县级以上人民政府有关部门未依照本条例规定履行宣传教育、预防控制职责的，由本级人民政府或者上级人民政府有关部门责令改正，
责令改正事项核对
-/
def check_5bf8b144e547_47 : Rule :=
  ⟨"县级以上人民政府有关部门未依照本条例规定履行宣传教育、预防控制职责的", "本级人民政府或者上级人民政府有关部门", "改正", .unspecified⟩
theorem rule_5bf8b144e547_47 (e : Evidence) :
    review check_5bf8b144e547_47 e = .matched ↔ confirmed check_5bf8b144e547_47 e :=
  matched_iff check_5bf8b144e547_47 e
example : tests check_5bf8b144e547_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
