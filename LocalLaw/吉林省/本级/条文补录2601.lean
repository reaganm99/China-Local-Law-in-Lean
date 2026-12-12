import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第五十一条（节选）　违反本条例规定，本省设立的研究开发机构、高等院校未按规定提交科技成果转化情况年度报告的，由其主管部门责令改正；
责令事项核对
-/
def check_4624ad00a18e_51 : Rule := ⟨"违反本条例规定，本省设立的研究开发机构、高等院校未按规定提交科技成果转化情况年度报告的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_4624ad00a18e_51 (e : Evidence) :
    review check_4624ad00a18e_51 e = .matched ↔ matched check_4624ad00a18e_51 e :=
  matched_iff check_4624ad00a18e_51 e
example : tests check_4624ad00a18e_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十五条（节选）　违反本条例第四十一条第一款规定，公路管理机构、公路经营企业未按规定巡查公路、制作巡查记录的，由交通运输主管部门责令改正。
责令事项核对
-/
def check_7a7bb120f123_65 : Rule := ⟨"违反本条例第四十一条第一款规定，公路管理机构、公路经营企业未按规定巡查公路、制作巡查记录的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_7a7bb120f123_65 (e : Evidence) :
    review check_7a7bb120f123_65 e = .matched ↔ matched check_7a7bb120f123_65 e :=
  matched_iff check_7a7bb120f123_65 e
example : tests check_7a7bb120f123_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十九条（节选）　违反本条例第十五条规定，违法从事农业机械维修活动的，由县级以上人民政府农业机械行政主管部门责令停止违法行为，
责令事项核对
-/
def check_5659c0141131_49 : Rule := ⟨"违反本条例第十五条规定，违法从事农业机械维修活动的", "县级以上人民政府农业机械行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5659c0141131_49 (e : Evidence) :
    review check_5659c0141131_49 e = .matched ↔ matched check_5659c0141131_49 e :=
  matched_iff check_5659c0141131_49 e
example : tests check_5659c0141131_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十一条（节选）　违反本条例第二十一条第二款规定，擅自推广不具有先进性、适用性的农业机械产品，造成损失的，由县级以上人民政府农业机械行政主管部门责令停止违法行为，
责令事项核对
-/
def check_5659c0141131_51 : Rule := ⟨"违反本条例第二十一条第二款规定，擅自推广不具有先进性、适用性的农业机械产品，造成损失的", "县级以上人民政府农业机械行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5659c0141131_51 (e : Evidence) :
    review check_5659c0141131_51 e = .matched ↔ matched check_5659c0141131_51 e :=
  matched_iff check_5659c0141131_51 e
example : tests check_5659c0141131_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第三十五条（节选）　违反本条例第二十二条规定，损毁、擅自移动、涂改农村公路标志或者擅自设置其他标志的，由县级人民政府交通运输主管部门责令停止违法行为，
责令事项核对
-/
def check_2bc483dbde76_35 : Rule := ⟨"违反本条例第二十二条规定，损毁、擅自移动、涂改农村公路标志或者擅自设置其他标志的", "县级人民政府交通运输主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_2bc483dbde76_35 (e : Evidence) :
    review check_2bc483dbde76_35 e = .matched ↔ matched check_2bc483dbde76_35 e :=
  matched_iff check_2bc483dbde76_35 e
example : tests check_2bc483dbde76_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十六条（节选）　用人单位违反本条例规定与劳动者约定试用期的，由劳动保障主管部门责令改正；
责令事项核对
-/
def check_3d8c3a79e706_46 : Rule := ⟨"用人单位违反本条例规定与劳动者约定试用期的", "劳动保障主管部门", "", .unmarked, "改正"⟩
theorem rule_3d8c3a79e706_46 (e : Evidence) :
    review check_3d8c3a79e706_46 e = .matched ↔ matched check_3d8c3a79e706_46 e :=
  matched_iff check_3d8c3a79e706_46 e
example : tests check_3d8c3a79e706_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十六条（节选）　违反本条例有关规定，不按照国家通用语言文字规范和标准使用语言文字的，由语言文字工作部门和有关部门责令改正。
责令事项核对
-/
def check_df63dd0f45c9_26 : Rule := ⟨"违反本条例有关规定，不按照国家通用语言文字规范和标准使用语言文字的", "语言文字工作部门和有关部门", "", .unmarked, "改正"⟩
theorem rule_df63dd0f45c9_26 (e : Evidence) :
    review check_df63dd0f45c9_26 e = .matched ↔ matched check_df63dd0f45c9_26 e :=
  matched_iff check_df63dd0f45c9_26 e
example : tests check_df63dd0f45c9_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十七条（节选）　城市公共场所的设施和招牌、广告用字违反本条例有关规定的，由语言文字工作部门和有关部门责令改正；
责令事项核对
-/
def check_df63dd0f45c9_27 : Rule := ⟨"城市公共场所的设施和招牌、广告用字违反本条例有关规定的", "语言文字工作部门和有关部门", "", .unmarked, "改正"⟩
theorem rule_df63dd0f45c9_27 (e : Evidence) :
    review check_df63dd0f45c9_27 e = .matched ↔ matched check_df63dd0f45c9_27 e :=
  matched_iff check_df63dd0f45c9_27 e
example : tests check_df63dd0f45c9_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十九条（节选）　对依法应当编制城乡规划而未编制，或者未按法定程序编制、审批、修改城乡规划的，由上级人民政府责令改正，
责令事项核对
-/
def check_65f2c8c814b3_69 : Rule := ⟨"对依法应当编制城乡规划而未编制，或者未按法定程序编制、审批、修改城乡规划的", "上级人民政府", "", .unmarked, "改正"⟩
theorem rule_65f2c8c814b3_69 (e : Evidence) :
    review check_65f2c8c814b3_69 e = .matched ↔ matched check_65f2c8c814b3_69 e :=
  matched_iff check_65f2c8c814b3_69 e
example : tests check_65f2c8c814b3_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七十一条（节选）　出租汽车客运经营者利用运营车辆设置广告不符合国家法律、法规规定和服务规范的，由城市交通运输主管部门责令限期改正；
限期指令核对
-/
def check_4f7b9d5e80c3_71 : Rule := ⟨"出租汽车客运经营者利用运营车辆设置广告不符合国家法律、法规规定和服务规范的", "城市交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_4f7b9d5e80c3_71 (e : Evidence) :
    review check_4f7b9d5e80c3_71 e = .matched ↔ matched check_4f7b9d5e80c3_71 e :=
  matched_iff check_4f7b9d5e80c3_71 e
example : tests check_4f7b9d5e80c3_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第六十三条（节选）　违反本条例第二十条第一款规定，在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容物品的，由城市市容和环境卫生主管部门责令改正，
责令事项核对
-/
def check_fc175734a1ee_63 : Rule := ⟨"违反本条例第二十条第一款规定，在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容物品的", "城市市容和环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_fc175734a1ee_63 (e : Evidence) :
    review check_fc175734a1ee_63 e = .matched ↔ matched check_fc175734a1ee_63 e :=
  matched_iff check_fc175734a1ee_63 e
example : tests check_fc175734a1ee_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十六条（节选）　违反本条例第八条第二款、第三款规定，企业事业单位和其他生产经营者新建、扩建列入淘汰类目录的高污染工业项目，使用列入淘汰类目录的工艺、设备、产品，或者将列入淘汰类目录的设备和产品转让给他人使用的，由县级以上人民政府确定的监督管理部门责令改正，
责令事项核对
-/
def check_0ca52f429a69_46 : Rule := ⟨"违反本条例第八条第二款、第三款规定，企业事业单位和其他生产经营者新建、扩建列入淘汰类目录的高污染工业项目，使用列入淘汰类目录的工艺、设备、产品，或者将列入淘汰类目录的设备和产品转让给他人使用的", "县级以上人民政府确定的监督管理部门", "", .unmarked, "改正"⟩
theorem rule_0ca52f429a69_46 (e : Evidence) :
    review check_0ca52f429a69_46 e = .matched ↔ matched check_0ca52f429a69_46 e :=
  matched_iff check_0ca52f429a69_46 e
example : tests check_0ca52f429a69_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五十条（节选）　违反本条例第二十九条、第三十一条规定，擅自设立学前教育机构或者设立学前教育机构不具备相应条件和标准的，由县级教育主管部门责令限期改正；
限期指令核对
-/
def check_fa9cb7ce2361_50 : Rule := ⟨"违反本条例第二十九条、第三十一条规定，擅自设立学前教育机构或者设立学前教育机构不具备相应条件和标准的", "县级教育主管部门", "", .deadline, "改正"⟩
theorem rule_fa9cb7ce2361_50 (e : Evidence) :
    review check_fa9cb7ce2361_50 e = .matched ↔ matched check_fa9cb7ce2361_50 e :=
  matched_iff check_fa9cb7ce2361_50 e
example : tests check_fa9cb7ce2361_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第四十条（节选）　违反本条例第二十九条规定，宗教教职人员跨地区主持宗教活动、担任主要教职，未按有关规定备案的，由宗教事务部门责令改正；
责令事项核对
-/
def check_60fdad97aa85_40 : Rule := ⟨"违反本条例第二十九条规定，宗教教职人员跨地区主持宗教活动、担任主要教职，未按有关规定备案的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_60fdad97aa85_40 (e : Evidence) :
    review check_60fdad97aa85_40 e = .matched ↔ matched check_60fdad97aa85_40 e :=
  matched_iff check_60fdad97aa85_40 e
example : tests check_60fdad97aa85_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定与宪法、法律、法规和国家的政策相抵触或者侵犯村民合法权益的，由乡、民族乡、镇的人民政府责令改正。
责令事项核对
-/
def check_0b03233960e6_30 : Rule := ⟨"村民自治章程、村规民约以及村民会议或者村民代表会议的决定与宪法、法律、法规和国家的政策相抵触或者侵犯村民合法权益的", "乡、民族乡、镇的人民政府", "", .unmarked, "改正"⟩
theorem rule_0b03233960e6_30 (e : Evidence) :
    review check_0b03233960e6_30 e = .matched ↔ matched check_0b03233960e6_30 e :=
  matched_iff check_0b03233960e6_30 e
example : tests check_0b03233960e6_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第四十条（节选）　违反本办法第三十四条规定，拒绝接受监督检查或者弄虚作假的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_417957edae3a_40 : Rule := ⟨"违反本办法第三十四条规定，拒绝接受监督检查或者弄虚作假的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_417957edae3a_40 (e : Evidence) :
    review check_417957edae3a_40 e = .matched ↔ matched check_417957edae3a_40 e :=
  matched_iff check_417957edae3a_40 e
example : tests check_417957edae3a_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十四条（节选）　违反本条例第二十六条规定，用人单位向高校毕业生收取抵押金的，由县级以上人力资源和社会保障部门责令限期改正，
限期指令核对
-/
def check_e90f7417c287_54 : Rule := ⟨"违反本条例第二十六条规定，用人单位向高校毕业生收取抵押金的", "县级以上人力资源和社会保障部门", "", .deadline, "改正"⟩
theorem rule_e90f7417c287_54 (e : Evidence) :
    review check_e90f7417c287_54 e = .matched ↔ matched check_e90f7417c287_54 e :=
  matched_iff check_e90f7417c287_54 e
example : tests check_e90f7417c287_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十八条（节选）　违反本条例第四十八条规定，企业未按照国家规定提取企业职工教育经费，或者挪用企业职工教育经费的，由人力资源和社会保障行政部门责令改正，
责令事项核对
-/
def check_e90f7417c287_58 : Rule := ⟨"违反本条例第四十八条规定，企业未按照国家规定提取企业职工教育经费，或者挪用企业职工教育经费的", "人力资源和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_e90f7417c287_58 (e : Evidence) :
    review check_e90f7417c287_58 e = .matched ↔ matched check_e90f7417c287_58 e :=
  matched_iff check_e90f7417c287_58 e
example : tests check_e90f7417c287_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第三十九条（节选）　违反本条例第十一条规定，承包单位将承包的工程转包或者违法分包的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_251b2e9bf458_39 : Rule := ⟨"违反本条例第十一条规定，承包单位将承包的工程转包或者违法分包的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_251b2e9bf458_39 (e : Evidence) :
    review check_251b2e9bf458_39 e = .matched ↔ matched check_251b2e9bf458_39 e :=
  matched_iff check_251b2e9bf458_39 e
example : tests check_251b2e9bf458_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十五条（节选）　文物拍卖企业违反本条例第二十八条有关拍卖文物审核规定的，由县级以上人民政府文物行政部门责令改正。
责令事项核对
-/
def check_79b0a8d5c013_35 : Rule := ⟨"文物拍卖企业违反本条例第二十八条有关拍卖文物审核规定的", "县级以上人民政府文物行政部门", "", .unmarked, "改正"⟩
theorem rule_79b0a8d5c013_35 (e : Evidence) :
    review check_79b0a8d5c013_35 e = .matched ↔ matched check_79b0a8d5c013_35 e :=
  matched_iff check_79b0a8d5c013_35 e
example : tests check_79b0a8d5c013_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十四条（节选）　违反本条例第十四条第二款规定，擅自拆除、破坏、停用、改装机动车和非道路移动机械排放污染控制装置的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_d42be48565b9_34 : Rule := ⟨"违反本条例第十四条第二款规定，擅自拆除、破坏、停用、改装机动车和非道路移动机械排放污染控制装置的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d42be48565b9_34 (e : Evidence) :
    review check_d42be48565b9_34 e = .matched ↔ matched check_d42be48565b9_34 e :=
  matched_iff check_d42be48565b9_34 e
example : tests check_d42be48565b9_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十五条（节选）　违反本条例第十六条规定，擅自移动或者破坏林地保护标志的，由县级以上人民政府林业和草原主管部门责令限期恢复原状；
限期指令核对
-/
def check_ab302f4a14e9_35 : Rule := ⟨"违反本条例第十六条规定，擅自移动或者破坏林地保护标志的", "县级以上人民政府林业和草原主管部门", "", .deadline, "恢复原状"⟩
theorem rule_ab302f4a14e9_35 (e : Evidence) :
    review check_ab302f4a14e9_35 e = .matched ↔ matched check_ab302f4a14e9_35 e :=
  matched_iff check_ab302f4a14e9_35 e
example : tests check_ab302f4a14e9_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十四条（节选）　违反本条例第三十二条第二款规定，企业未按照规定公开其执行的标准的，由县级以上人民政府标准化主管部门责令限期改正；
限期指令核对
-/
def check_ba6f621dd53e_54 : Rule := ⟨"违反本条例第三十二条第二款规定，企业未按照规定公开其执行的标准的", "县级以上人民政府标准化主管部门", "", .deadline, "改正"⟩
theorem rule_ba6f621dd53e_54 (e : Evidence) :
    review check_ba6f621dd53e_54 e = .matched ↔ matched check_ba6f621dd53e_54 e :=
  matched_iff check_ba6f621dd53e_54 e
example : tests check_ba6f621dd53e_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十八条（节选）　托幼机构对未取得健康证明的婴幼儿保教人员，或者对于患有传染性疾病和患有其他疾病不宜从事保教工作的人员，未按照规定调离的，由县级以上卫生行政部门责令改正，
责令事项核对
-/
def check_ef929c25537b_38 : Rule := ⟨"托幼机构对未取得健康证明的婴幼儿保教人员，或者对于患有传染性疾病和患有其他疾病不宜从事保教工作的人员，未按照规定调离的", "县级以上卫生行政部门", "", .unmarked, "改正"⟩
theorem rule_ef929c25537b_38 (e : Evidence) :
    review check_ef929c25537b_38 e = .matched ↔ matched check_ef929c25537b_38 e :=
  matched_iff check_ef929c25537b_38 e
example : tests check_ef929c25537b_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六十一条（节选）　违反本条例规定，开办生产建设项目或者从事其他生产建设活动造成水土流失，不进行治理的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_090c60e210c8_61 : Rule := ⟨"违反本条例规定，开办生产建设项目或者从事其他生产建设活动造成水土流失，不进行治理的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_090c60e210c8_61 (e : Evidence) :
    review check_090c60e210c8_61 e = .matched ↔ matched check_090c60e210c8_61 e :=
  matched_iff check_090c60e210c8_61 e
example : tests check_090c60e210c8_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十五条（节选）　违反本条例第二十五条规定，使用未经具有合法资质的检验检测机构检定合格的测绘仪器和设备从事测绘地理信息活动的，由县级以上人民政府测绘地理信息主管部门责令改正，
责令事项核对
-/
def check_6d08c8f9923f_45 : Rule := ⟨"违反本条例第二十五条规定，使用未经具有合法资质的检验检测机构检定合格的测绘仪器和设备从事测绘地理信息活动的", "县级以上人民政府测绘地理信息主管部门", "", .unmarked, "改正"⟩
theorem rule_6d08c8f9923f_45 (e : Evidence) :
    review check_6d08c8f9923f_45 e = .matched ↔ matched check_6d08c8f9923f_45 e :=
  matched_iff check_6d08c8f9923f_45 e
example : tests check_6d08c8f9923f_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百零七条（节选）　违反本条例第十九条规定，专业经营单位拒绝接收专业经营设施设备以及相关管线的，由县级以上人民政府相关部门责令限期改正；
限期指令核对
-/
def check_98bb4f2a7df6_107 : Rule := ⟨"违反本条例第十九条规定，专业经营单位拒绝接收专业经营设施设备以及相关管线的", "县级以上人民政府相关部门", "", .deadline, "改正"⟩
theorem rule_98bb4f2a7df6_107 (e : Evidence) :
    review check_98bb4f2a7df6_107 e = .matched ↔ matched check_98bb4f2a7df6_107 e :=
  matched_iff check_98bb4f2a7df6_107 e
example : tests check_98bb4f2a7df6_107 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百一十二条（节选）　违反本条例第七十四条第三款规定，物业服务人将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的，由县级以上人民政府物业主管部门责令限期改正，
限期指令核对
-/
def check_98bb4f2a7df6_112 : Rule := ⟨"违反本条例第七十四条第三款规定，物业服务人将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的", "县级以上人民政府物业主管部门", "", .deadline, "改正"⟩
theorem rule_98bb4f2a7df6_112 (e : Evidence) :
    review check_98bb4f2a7df6_112 e = .matched ↔ matched check_98bb4f2a7df6_112 e :=
  matched_iff check_98bb4f2a7df6_112 e
example : tests check_98bb4f2a7df6_112 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十八条（节选）　对违反本条例规定，拒报、虚报、瞒报、伪造矿产资源储量统计资料的，由县级以上人民政府地质矿产主管部门责令限期改正；
限期指令核对
-/
def check_958672ca2485_28 : Rule := ⟨"对违反本条例规定，拒报、虚报、瞒报、伪造矿产资源储量统计资料的", "县级以上人民政府地质矿产主管部门", "", .deadline, "改正"⟩
theorem rule_958672ca2485_28 (e : Evidence) :
    review check_958672ca2485_28 e = .matched ↔ matched check_958672ca2485_28 e :=
  matched_iff check_958672ca2485_28 e
example : tests check_958672ca2485_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十七条（节选）　违反本条例规定，虚报、冒领、贪污、挪用、截留用于科学技术进步的财政性资金或者社会捐赠资金的，由有关主管部门责令改正，
责令事项核对
-/
def check_513a1b55672b_67 : Rule := ⟨"违反本条例规定，虚报、冒领、贪污、挪用、截留用于科学技术进步的财政性资金或者社会捐赠资金的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_513a1b55672b_67 (e : Evidence) :
    review check_513a1b55672b_67 e = .matched ↔ matched check_513a1b55672b_67 e :=
  matched_iff check_513a1b55672b_67 e
example : tests check_513a1b55672b_67 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第五十条（节选）　违反本条例第十七条第一款规定，施工图设计文件审查机构未按照绿色建筑等级要求对施工图设计文件进行审查的，或者为不符合绿色建筑标准的施工图设计文件出具施工图审查合格书的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_f4c0d6af6ef0_50 : Rule := ⟨"违反本条例第十七条第一款规定，施工图设计文件审查机构未按照绿色建筑等级要求对施工图设计文件进行审查的，或者为不符合绿色建筑标准的施工图设计文件出具施工图审查合格书的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_f4c0d6af6ef0_50 (e : Evidence) :
    review check_f4c0d6af6ef0_50 e = .matched ↔ matched check_f4c0d6af6ef0_50 e :=
  matched_iff check_f4c0d6af6ef0_50 e
example : tests check_f4c0d6af6ef0_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第六十条（节选）　违反本条例规定，不履行优待老年人义务的，由有关部门责令改正；
责令事项核对
-/
def check_d20e77ef9e0b_60 : Rule := ⟨"违反本条例规定，不履行优待老年人义务的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_d20e77ef9e0b_60 (e : Evidence) :
    review check_d20e77ef9e0b_60 e = .matched ↔ matched check_d20e77ef9e0b_60 e :=
  matched_iff check_d20e77ef9e0b_60 e
example : tests check_d20e77ef9e0b_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第三十六条（节选）　违反本条例第十四条第一款规定，向耕地排放或者倾倒废水、废气、固体废物等危害耕地质量的有毒有害物质的，由县级以上人民政府生态环境主管部门责令停止违法行为，
责令事项核对
-/
def check_aed8d7f8c4bc_36 : Rule := ⟨"违反本条例第十四条第一款规定，向耕地排放或者倾倒废水、废气、固体废物等危害耕地质量的有毒有害物质的", "县级以上人民政府生态环境主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_aed8d7f8c4bc_36 (e : Evidence) :
    review check_aed8d7f8c4bc_36 e = .matched ↔ matched check_aed8d7f8c4bc_36 e :=
  matched_iff check_aed8d7f8c4bc_36 e
example : tests check_aed8d7f8c4bc_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十二条（节选）　违反本条例，机动车驾驶员培训机构有未与学员签订培训合同、未按照教学大纲规定的学时和内容进行培训、未如实填写《教学日志》和《培训记录》等不严格按照规定进行培训行为的，由交通运输主管部门责令限期改正；
限期指令核对
-/
def check_116a26f32e0c_52 : Rule := ⟨"违反本条例，机动车驾驶员培训机构有未与学员签订培训合同、未按照教学大纲规定的学时和内容进行培训、未如实填写《教学日志》和《培训记录》等不严格按照规定进行培训行为的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_116a26f32e0c_52 (e : Evidence) :
    review check_116a26f32e0c_52 e = .matched ↔ matched check_116a26f32e0c_52 e :=
  matched_iff check_116a26f32e0c_52 e
example : tests check_116a26f32e0c_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十六条（节选）　道路运输经营者和道路运输相关业务经营者取得经营许可后，不再具备取得许可时的经营条件仍继续经营的，由交通运输主管部门责令限期改正，
限期指令核对
-/
def check_116a26f32e0c_56 : Rule := ⟨"道路运输经营者和道路运输相关业务经营者取得经营许可后，不再具备取得许可时的经营条件仍继续经营的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_116a26f32e0c_56 (e : Evidence) :
    review check_116a26f32e0c_56 e = .matched ↔ matched check_116a26f32e0c_56 e :=
  matched_iff check_116a26f32e0c_56 e
example : tests check_116a26f32e0c_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十七条（节选）　违反本条例，机动车综合性能检测机构出具的检测结果不真实、不准确的，由交通运输主管部门责令限期改正；
限期指令核对
-/
def check_116a26f32e0c_57 : Rule := ⟨"违反本条例，机动车综合性能检测机构出具的检测结果不真实、不准确的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_116a26f32e0c_57 (e : Evidence) :
    review check_116a26f32e0c_57 e = .matched ↔ matched check_116a26f32e0c_57 e :=
  matched_iff check_116a26f32e0c_57 e
example : tests check_116a26f32e0c_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十九条（节选）　违反本条例第十一条规定，保护单位不履行义务或者导致代表性项目失去传统工艺、技艺以及特点的，由文化主管部门责令改正，
责令事项核对
-/
def check_fbe185460fad_29 : Rule := ⟨"违反本条例第十一条规定，保护单位不履行义务或者导致代表性项目失去传统工艺、技艺以及特点的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_fbe185460fad_29 (e : Evidence) :
    review check_fbe185460fad_29 e = .matched ↔ matched check_fbe185460fad_29 e :=
  matched_iff check_fbe185460fad_29 e
example : tests check_fbe185460fad_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第三十条（节选）　未按照规定使用非物质文化遗产保护专项经费的，由财政和文化主管部门责令改正，
责令事项核对
-/
def check_fbe185460fad_30 : Rule := ⟨"未按照规定使用非物质文化遗产保护专项经费的", "财政和文化主管部门", "", .unmarked, "改正"⟩
theorem rule_fbe185460fad_30 (e : Evidence) :
    review check_fbe185460fad_30 e = .matched ↔ matched check_fbe185460fad_30 e :=
  matched_iff check_fbe185460fad_30 e
example : tests check_fbe185460fad_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第五十条（节选）　食品摊贩违反本条例第三十条第一款、第二款规定，在确定的经营场地和时段外经营的，由城市管理部门责令改正；
责令事项核对
-/
def check_3ca79ad0afe8_50 : Rule := ⟨"食品摊贩违反本条例第三十条第一款、第二款规定，在确定的经营场地和时段外经营的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_3ca79ad0afe8_50 (e : Evidence) :
    review check_3ca79ad0afe8_50 e = .matched ↔ matched check_3ca79ad0afe8_50 e :=
  matched_iff check_3ca79ad0afe8_50 e
example : tests check_3ca79ad0afe8_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第六十一条（节选）　违反本条例第三十四条第六款规定，在植物保护带内从事开垦、开发和放牧活动的，造成林木毁坏的，由县级以上人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_39b7b0810824_61 : Rule := ⟨"违反本条例第三十四条第六款规定，在植物保护带内从事开垦、开发和放牧活动的，造成林木毁坏的", "县级以上人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_39b7b0810824_61 (e : Evidence) :
    review check_39b7b0810824_61 e = .matched ↔ matched check_39b7b0810824_61 e :=
  matched_iff check_39b7b0810824_61 e
example : tests check_39b7b0810824_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
