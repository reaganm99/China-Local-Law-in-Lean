import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十四条（节选）　不按照本条例规定履行人口与计划生育工作职责的，由县级人民政府责令改正，
责令改正事项核对
-/
def check_eb2e8e50a99c_44 : Rule :=
  ⟨"不按照本条例规定履行人口与计划生育工作职责的", "县级人民政府", "改正", .unspecified⟩
theorem rule_eb2e8e50a99c_44 (e : Evidence) :
    review check_eb2e8e50a99c_44 e = .matched ↔ confirmed check_eb2e8e50a99c_44 e :=
  matched_iff check_eb2e8e50a99c_44 e
example : tests check_eb2e8e50a99c_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第五十四条（节选）　地方各级人民政府违反本条例规定，未履行公共文化服务保障职责的，由上级人民政府责令限期改正；
责令限期改正事项核对
-/
def check_17f09cc88a5e_54 : Rule :=
  ⟨"地方各级人民政府违反本条例规定，未履行公共文化服务保障职责的", "上级人民政府", "改正", .deadline⟩
theorem rule_17f09cc88a5e_54 (e : Evidence) :
    review check_17f09cc88a5e_54 e = .matched ↔ confirmed check_17f09cc88a5e_54 e :=
  matched_iff check_17f09cc88a5e_54 e
example : tests check_17f09cc88a5e_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十八条（节选）　违反本条例第十四条规定，地方志工作机构的工作人员将在地方志编纂过程中收集到的各类资料以及形成的地方志文稿损毁、据为己有或者出租、出让、转借的，由其所在单位责令改正，
责令改正事项核对
-/
def check_d1b8ff1eb0d5_28 : Rule :=
  ⟨"违反本条例第十四条规定，地方志工作机构的工作人员将在地方志编纂过程中收集到的各类资料以及形成的地方志文稿损毁、据为己有或者出租、出让、转借的", "其所在单位", "改正", .unspecified⟩
theorem rule_d1b8ff1eb0d5_28 (e : Evidence) :
    review check_d1b8ff1eb0d5_28 e = .matched ↔ confirmed check_d1b8ff1eb0d5_28 e :=
  matched_iff check_d1b8ff1eb0d5_28 e
example : tests check_d1b8ff1eb0d5_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第四十条（节选）　或者拒绝依照有关规定接受预防接种的，由县级以上政府卫生行政部门责令限期改正。
责令限期改正事项核对
-/
def check_2393661c19f3_40 : Rule :=
  ⟨"或者拒绝依照有关规定接受预防接种的", "县级以上政府卫生行政部门", "改正", .deadline⟩
theorem rule_2393661c19f3_40 (e : Evidence) :
    review check_2393661c19f3_40 e = .matched ↔ confirmed check_2393661c19f3_40 e :=
  matched_iff check_2393661c19f3_40 e
example : tests check_2393661c19f3_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第五十一条（节选）　违反本条例第三十八条第一款规定，从事广播电视节目播放、传送业务的机构未按照国家和省有关规定履行提供广播电视公共服务的职责和义务的，由广播电视行政部门责令改正，
责令改正事项核对
-/
def check_5d84512d94fc_51 : Rule :=
  ⟨"违反本条例第三十八条第一款规定，从事广播电视节目播放、传送业务的机构未按照国家和省有关规定履行提供广播电视公共服务的职责和义务的", "广播电视行政部门", "改正", .unspecified⟩
theorem rule_5d84512d94fc_51 (e : Evidence) :
    review check_5d84512d94fc_51 e = .matched ↔ confirmed check_5d84512d94fc_51 e :=
  matched_iff check_5d84512d94fc_51 e
example : tests check_5d84512d94fc_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第七十六条（节选）　公共资源交易平台运行服务机构及其工作人员违反本条例第七十一条第二款第一项、第二项、第四项、第五项规定的，由公共资源交易平台管理部门责令改正，
责令改正事项核对
-/
def check_1f012bf1d8d5_76 : Rule :=
  ⟨"公共资源交易平台运行服务机构及其工作人员违反本条例第七十一条第二款第一项、第二项、第四项、第五项规定的", "公共资源交易平台管理部门", "改正", .unspecified⟩
theorem rule_1f012bf1d8d5_76 (e : Evidence) :
    review check_1f012bf1d8d5_76 e = .matched ↔ confirmed check_1f012bf1d8d5_76 e :=
  matched_iff check_1f012bf1d8d5_76 e
example : tests check_1f012bf1d8d5_76 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十二条（节选）　违反本条例第三十条第一款、第二款和第三十二条规定的，由运输机场所在地县级以上地方人民政府或者其指定的行政管理部门责令改正；
责令改正事项核对
-/
def check_7995fee0d640_62 : Rule :=
  ⟨"违反本条例第三十条第一款、第二款和第三十二条规定的", "运输机场所在地县级以上地方人民政府或者其指定的行政管理部门", "改正", .unspecified⟩
theorem rule_7995fee0d640_62 (e : Evidence) :
    review check_7995fee0d640_62 e = .matched ↔ confirmed check_7995fee0d640_62 e :=
  matched_iff check_7995fee0d640_62 e
example : tests check_7995fee0d640_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十二条（节选）　违反本条例第三十七条规定，专业经营单位拒不承担维修、养护或者更新责任的，由县（市、区）物业管理行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_4ba1afce5484_82 : Rule :=
  ⟨"违反本条例第三十七条规定，专业经营单位拒不承担维修、养护或者更新责任的", "县（市、区）物业管理行政主管部门", "改正", .deadline⟩
theorem rule_4ba1afce5484_82 (e : Evidence) :
    review check_4ba1afce5484_82 e = .matched ↔ confirmed check_4ba1afce5484_82 e :=
  matched_iff check_4ba1afce5484_82 e
example : tests check_4ba1afce5484_82 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十条（节选）　违反本条例第四十九条第一项、第二项、第六项规定，供电企业拒绝供电、中断供电，或者对用户投诉、咨询推诿塞责，不及时处理投诉、举报的，由电力行政管理部门责令改正，
责令改正事项核对
-/
def check_f19cabe5c762_60 : Rule :=
  ⟨"违反本条例第四十九条第一项、第二项、第六项规定，供电企业拒绝供电、中断供电，或者对用户投诉、咨询推诿塞责，不及时处理投诉、举报的", "电力行政管理部门", "改正", .unspecified⟩
theorem rule_f19cabe5c762_60 (e : Evidence) :
    review check_f19cabe5c762_60 e = .matched ↔ confirmed check_f19cabe5c762_60 e :=
  matched_iff check_f19cabe5c762_60 e
example : tests check_f19cabe5c762_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第五十二条（节选）　县级以上地方人民政府及其财政部门未按照政策制度规定按时足额拨付社会保险财政补助资金，或者当社会保险基金出现支付不足或者缺口时，未及时给予财政补贴的，由上一级人民政府、本级人民政府或者上级人民政府财政部门责令限期改正；
责令限期改正事项核对
-/
def check_c4ffbea6240c_52 : Rule :=
  ⟨"县级以上地方人民政府及其财政部门未按照政策制度规定按时足额拨付社会保险财政补助资金，或者当社会保险基金出现支付不足或者缺口时，未及时给予财政补贴的", "上一级人民政府、本级人民政府或者上级人民政府财政部门", "改正", .deadline⟩
theorem rule_c4ffbea6240c_52 (e : Evidence) :
    review check_c4ffbea6240c_52 e = .matched ↔ confirmed check_c4ffbea6240c_52 e :=
  matched_iff check_c4ffbea6240c_52 e
example : tests check_c4ffbea6240c_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三十二条（节选）　违反本条例第二十二条规定，擅自将社会科学普及场馆和设施改作他用的，由有关主管部门责令限期改正；
责令限期改正事项核对
-/
def check_7c737ddaa256_32 : Rule :=
  ⟨"违反本条例第二十二条规定，擅自将社会科学普及场馆和设施改作他用的", "有关主管部门", "改正", .deadline⟩
theorem rule_7c737ddaa256_32 (e : Evidence) :
    review check_7c737ddaa256_32 e = .matched ↔ confirmed check_7c737ddaa256_32 e :=
  matched_iff check_7c737ddaa256_32 e
example : tests check_7c737ddaa256_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
