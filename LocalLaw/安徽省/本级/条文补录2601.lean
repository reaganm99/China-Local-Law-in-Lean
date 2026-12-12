import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第五十二条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；
责令事项核对
-/
def check_9979e6132a52_52 : Rule := ⟨"公共人力资源服务机构违反本条例规定的", "上级主管机关", "", .unmarked, "改正"⟩
theorem rule_9979e6132a52_52 (e : Evidence) :
    review check_9979e6132a52_52 e = .matched ↔ matched check_9979e6132a52_52 e :=
  matched_iff check_9979e6132a52_52 e
example : tests check_9979e6132a52_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第四十六条（节选）　经营者违反本条例第十四条规定，牟取暴利的，由县级以上人民政府价格主管部门责令改正，
责令事项核对
-/
def check_a3d6ad48f021_46 : Rule := ⟨"经营者违反本条例第十四条规定，牟取暴利的", "县级以上人民政府价格主管部门", "", .unmarked, "改正"⟩
theorem rule_a3d6ad48f021_46 (e : Evidence) :
    review check_a3d6ad48f021_46 e = .matched ↔ matched check_a3d6ad48f021_46 e :=
  matched_iff check_a3d6ad48f021_46 e
example : tests check_a3d6ad48f021_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第四十条（节选）　违反本条例第二十四条第二款规定，违反村庄规划、传统村落保护规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌的，由县级以上人民政府确定的部门责令限期改正。
限期指令核对
-/
def check_83b51928d353_40 : Rule := ⟨"违反本条例第二十四条第二款规定，违反村庄规划、传统村落保护规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌的", "县级以上人民政府确定的部门", "", .deadline, "改正"⟩
theorem rule_83b51928d353_40 (e : Evidence) :
    review check_83b51928d353_40 e = .matched ↔ matched check_83b51928d353_40 e :=
  matched_iff check_83b51928d353_40 e
example : tests check_83b51928d353_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第四十四条（节选）　违反本条例，不按照规定实施扶持项目和使用资金的，由有关部门责令限期改正，
限期指令核对
-/
def check_29a923e2d56e_44 : Rule := ⟨"违反本条例，不按照规定实施扶持项目和使用资金的", "有关部门", "", .deadline, "改正"⟩
theorem rule_29a923e2d56e_44 (e : Evidence) :
    review check_29a923e2d56e_44 e = .matched ↔ matched check_29a923e2d56e_44 e :=
  matched_iff check_29a923e2d56e_44 e
example : tests check_29a923e2d56e_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十七条（节选）　违反本条例第十二条第二款规定，新建建筑物内的公众通信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内通信管道，未纳入建设项目设计文件，或者未与建设项目同时施工的，由住房和城乡建设部门责令改正。
责令事项核对
-/
def check_37bd207a107a_57 : Rule := ⟨"违反本条例第十二条第二款规定，新建建筑物内的公众通信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内通信管道，未纳入建设项目设计文件，或者未与建设项目同时施工的", "住房和城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_37bd207a107a_57 (e : Evidence) :
    review check_37bd207a107a_57 e = .matched ↔ matched check_37bd207a107a_57 e :=
  matched_iff check_37bd207a107a_57 e
example : tests check_37bd207a107a_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第二十六条（节选）　违反本条例第十七条第三款规定，擅自移动或者损毁古树名木保护牌及保护设施的，由县级以上人民政府林业、城市绿化行政主管部门责令限期恢复原状；
限期指令核对
-/
def check_9b05e902156a_26 : Rule := ⟨"违反本条例第十七条第三款规定，擅自移动或者损毁古树名木保护牌及保护设施的", "县级以上人民政府林业、城市绿化行政主管部门", "", .deadline, "恢复原状"⟩
theorem rule_9b05e902156a_26 (e : Evidence) :
    review check_9b05e902156a_26 e = .matched ↔ matched check_9b05e902156a_26 e :=
  matched_iff check_9b05e902156a_26 e
example : tests check_9b05e902156a_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第五十五条（节选）　违反本条例第三十条第三款规定，具有测绘资质的单位违反建设工程规划许可证进行放线的，由项目所在地城市、县人民政府城乡规划主管部门责令改正；
责令事项核对
-/
def check_c6e0413dde15_55 : Rule := ⟨"违反本条例第三十条第三款规定，具有测绘资质的单位违反建设工程规划许可证进行放线的", "项目所在地城市、县人民政府城乡规划主管部门", "", .unmarked, "改正"⟩
theorem rule_c6e0413dde15_55 (e : Evidence) :
    review check_c6e0413dde15_55 e = .matched ↔ matched check_c6e0413dde15_55 e :=
  matched_iff check_c6e0413dde15_55 e
example : tests check_c6e0413dde15_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十八条（节选）　违反本条例规定，学校和供餐单位未落实食品安全相关规定的，由县级以上人民政府市场监督管理等部门责令改正，
责令事项核对
-/
def check_1e50f183f091_48 : Rule := ⟨"违反本条例规定，学校和供餐单位未落实食品安全相关规定的", "县级以上人民政府市场监督管理等部门", "", .unmarked, "改正"⟩
theorem rule_1e50f183f091_48 (e : Evidence) :
    review check_1e50f183f091_48 e = .matched ↔ matched check_1e50f183f091_48 e :=
  matched_iff check_1e50f183f091_48 e
example : tests check_1e50f183f091_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十二条（节选）　强制公民信仰宗教或者不信仰宗教，或者干扰宗教团体、宗教院校、宗教活动场所正常的宗教活动的，由宗教事务主管部门责令改正；
责令事项核对
-/
def check_761811f510b9_52 : Rule := ⟨"强制公民信仰宗教或者不信仰宗教，或者干扰宗教团体、宗教院校、宗教活动场所正常的宗教活动的", "宗教事务主管部门", "", .unmarked, "改正"⟩
theorem rule_761811f510b9_52 (e : Evidence) :
    review check_761811f510b9_52 e = .matched ↔ matched check_761811f510b9_52 e :=
  matched_iff check_761811f510b9_52 e
example : tests check_761811f510b9_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十六条（节选）　宗教活动场所将用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房转让、抵押或者作为实物投资的，由宗教事务主管部门责令改正；
责令事项核对
-/
def check_761811f510b9_56 : Rule := ⟨"宗教活动场所将用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房转让、抵押或者作为实物投资的", "宗教事务主管部门", "", .unmarked, "改正"⟩
theorem rule_761811f510b9_56 (e : Evidence) :
    review check_761811f510b9_56 e = .matched ↔ matched check_761811f510b9_56 e :=
  matched_iff check_761811f510b9_56 e
example : tests check_761811f510b9_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十八条（节选）　宗教团体、宗教院校、宗教活动场所违反国家有关规定接受境内外捐赠的，由宗教事务主管部门责令改正；
责令事项核对
-/
def check_761811f510b9_58 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所违反国家有关规定接受境内外捐赠的", "宗教事务主管部门", "", .unmarked, "改正"⟩
theorem rule_761811f510b9_58 (e : Evidence) :
    review check_761811f510b9_58 e = .matched ↔ matched check_761811f510b9_58 e :=
  matched_iff check_761811f510b9_58 e
example : tests check_761811f510b9_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第二十一条（节选）　城市公共场所的设施、招牌、广告用字违反本办法有关规定的，由县级以上人民政府有关行政管理部门责令改正；
责令事项核对
-/
def check_b5b9dd7015e2_21 : Rule := ⟨"城市公共场所的设施、招牌、广告用字违反本办法有关规定的", "县级以上人民政府有关行政管理部门", "", .unmarked, "改正"⟩
theorem rule_b5b9dd7015e2_21 (e : Evidence) :
    review check_b5b9dd7015e2_21 e = .matched ↔ matched check_b5b9dd7015e2_21 e :=
  matched_iff check_b5b9dd7015e2_21 e
example : tests check_b5b9dd7015e2_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十五条（节选）　违反本办法第五条第一款规定，未经项目审批部门核准进行招标，或者未按照项目审批部门核准的内容进行招标的，由有关行政主管部门责令限期改正；
限期指令核对
-/
def check_a387c888d0f2_25 : Rule := ⟨"违反本办法第五条第一款规定，未经项目审批部门核准进行招标，或者未按照项目审批部门核准的内容进行招标的", "有关行政主管部门", "", .deadline, "改正"⟩
theorem rule_a387c888d0f2_25 (e : Evidence) :
    review check_a387c888d0f2_25 e = .matched ↔ matched check_a387c888d0f2_25 e :=
  matched_iff check_a387c888d0f2_25 e
example : tests check_a387c888d0f2_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十六条（节选）　违反本办法第八条规定，省人民政府确定的重点建设项目未经省人民政府批准，擅自进行邀请招标的，由省人民政府发展计划行政主管部门责令限期改正，
限期指令核对
-/
def check_a387c888d0f2_26 : Rule := ⟨"违反本办法第八条规定，省人民政府确定的重点建设项目未经省人民政府批准，擅自进行邀请招标的", "省人民政府发展计划行政主管部门", "", .deadline, "改正"⟩
theorem rule_a387c888d0f2_26 (e : Evidence) :
    review check_a387c888d0f2_26 e = .matched ↔ matched check_a387c888d0f2_26 e :=
  matched_iff check_a387c888d0f2_26 e
example : tests check_a387c888d0f2_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三十一条（节选）　违反本办法第十八条第三项规定的，由烟草专卖行政主管部门责令改正，
责令事项核对
-/
def check_88171c16cdfe_31 : Rule := ⟨"违反本办法第十八条第三项规定的", "烟草专卖行政主管部门", "", .unmarked, "改正"⟩
theorem rule_88171c16cdfe_31 (e : Evidence) :
    review check_88171c16cdfe_31 e = .matched ↔ matched check_88171c16cdfe_31 e :=
  matched_iff check_88171c16cdfe_31 e
example : tests check_88171c16cdfe_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第三十条（节选）　违反本办法第二十一条第二款规定，建设项目环境影响报告书（表）编制单位拒绝、阻挠生态环境主管部门及其派出机构的监督检查，或者在接受监督检查时弄虚作假的，由设区的市以上人民政府生态环境主管部门责令改正。
责令事项核对
-/
def check_ae52862f7280_30 : Rule := ⟨"违反本办法第二十一条第二款规定，建设项目环境影响报告书（表）编制单位拒绝、阻挠生态环境主管部门及其派出机构的监督检查，或者在接受监督检查时弄虚作假的", "设区的市以上人民政府生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_ae52862f7280_30 (e : Evidence) :
    review check_ae52862f7280_30 e = .matched ↔ matched check_ae52862f7280_30 e :=
  matched_iff check_ae52862f7280_30 e
example : tests check_ae52862f7280_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第三十二条（节选）　违反本办法第十九条第二款规定，承储省级政府粮食储备的企业未剥离商业性经营业务，承储市、县级政府粮食储备的企业或者其他组织未实行储备业务与商业性经营业务分开的，由相应管理权限的粮食和储备主管部门责令改正。
责令事项核对
-/
def check_6af9ac4b316a_32 : Rule := ⟨"违反本办法第十九条第二款规定，承储省级政府粮食储备的企业未剥离商业性经营业务，承储市、县级政府粮食储备的企业或者其他组织未实行储备业务与商业性经营业务分开的", "相应管理权限的粮食和储备主管部门", "", .unmarked, "改正"⟩
theorem rule_6af9ac4b316a_32 (e : Evidence) :
    review check_6af9ac4b316a_32 e = .matched ↔ matched check_6af9ac4b316a_32 e :=
  matched_iff check_6af9ac4b316a_32 e
example : tests check_6af9ac4b316a_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第七十一条（节选）　不按照规定履行优待老年人义务或者不明示优待服务内容的，由有关主管部门责令改正；
责令事项核对
-/
def check_c7d8836680aa_71 : Rule := ⟨"不按照规定履行优待老年人义务或者不明示优待服务内容的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_c7d8836680aa_71 (e : Evidence) :
    review check_c7d8836680aa_71 e = .matched ↔ matched check_c7d8836680aa_71 e :=
  matched_iff check_c7d8836680aa_71 e
example : tests check_c7d8836680aa_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十六条（节选）　用人单位违反本条例规定，对依法履行职责的工会劳动法律监督员和反映情况的职工，采取调整工作岗位、扣减工资福利、解除劳动关系等方式进行打击报复的，由县级以上人民政府人力资源社会保障部门责令改正，
责令事项核对
-/
def check_eb2a0b9854ef_26 : Rule := ⟨"用人单位违反本条例规定，对依法履行职责的工会劳动法律监督员和反映情况的职工，采取调整工作岗位、扣减工资福利、解除劳动关系等方式进行打击报复的", "县级以上人民政府人力资源社会保障部门", "", .unmarked, "改正"⟩
theorem rule_eb2a0b9854ef_26 (e : Evidence) :
    review check_eb2a0b9854ef_26 e = .matched ↔ matched check_eb2a0b9854ef_26 e :=
  matched_iff check_eb2a0b9854ef_26 e
example : tests check_eb2a0b9854ef_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第二十二条（节选）　履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的，由相关部门责令改正；
责令事项核对
-/
def check_8762c8b02065_22 : Rule := ⟨"履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的", "相关部门", "", .unmarked, "改正"⟩
theorem rule_8762c8b02065_22 (e : Evidence) :
    review check_8762c8b02065_22 e = .matched ↔ matched check_8762c8b02065_22 e :=
  matched_iff check_8762c8b02065_22 e
example : tests check_8762c8b02065_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第四十一条（节选）　违反本条例第十三条规定，营业性演出场所经营单位未向文化行政部门备案的，由县级人民政府文化行政部门责令改正，
责令事项核对
-/
def check_fe34fe33036a_41 : Rule := ⟨"违反本条例第十三条规定，营业性演出场所经营单位未向文化行政部门备案的", "县级人民政府文化行政部门", "", .unmarked, "改正"⟩
theorem rule_fe34fe33036a_41 (e : Evidence) :
    review check_fe34fe33036a_41 e = .matched ↔ matched check_fe34fe33036a_41 e :=
  matched_iff check_fe34fe33036a_41 e
example : tests check_fe34fe33036a_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第四十二条（节选）　违反本条例第十三条第二款规定，船舶、浮动设施的所有人、经营人擅自改装船舶、浮动设施的，由海事管理机构责令改正；
责令事项核对
-/
def check_43af8a84b3e8_42 : Rule := ⟨"违反本条例第十三条第二款规定，船舶、浮动设施的所有人、经营人擅自改装船舶、浮动设施的", "海事管理机构", "", .unmarked, "改正"⟩
theorem rule_43af8a84b3e8_42 (e : Evidence) :
    review check_43af8a84b3e8_42 e = .matched ↔ matched check_43af8a84b3e8_42 e :=
  matched_iff check_43af8a84b3e8_42 e
example : tests check_43af8a84b3e8_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三十四条（节选）　违反本条例第十四条规定，使用不符合规定的水文专用技术装备和水文计量器具的，由省水文机构责令限期改正。
限期指令核对
-/
def check_bca1ff00ceb9_34 : Rule := ⟨"违反本条例第十四条规定，使用不符合规定的水文专用技术装备和水文计量器具的", "省水文机构", "", .deadline, "改正"⟩
theorem rule_bca1ff00ceb9_34 (e : Evidence) :
    review check_bca1ff00ceb9_34 e = .matched ↔ matched check_bca1ff00ceb9_34 e :=
  matched_iff check_bca1ff00ceb9_34 e
example : tests check_bca1ff00ceb9_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三十八条（节选）　违反本条例第二十六条规定，未经水文机构同意，使用单位将用于特定项目的水文监测资料用于经营性活动的，由县级以上人民政府水行政主管部门责令改正。
责令事项核对
-/
def check_bca1ff00ceb9_38 : Rule := ⟨"违反本条例第二十六条规定，未经水文机构同意，使用单位将用于特定项目的水文监测资料用于经营性活动的", "县级以上人民政府水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_bca1ff00ceb9_38 (e : Evidence) :
    review check_bca1ff00ceb9_38 e = .matched ↔ matched check_bca1ff00ceb9_38 e :=
  matched_iff check_bca1ff00ceb9_38 e
example : tests check_bca1ff00ceb9_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第四十五条（节选）　违反本条例第二十七条第一款规定，水路运输经营者、国内船舶管理业务经营者不再具备法定的经营许可条件的，由县级以上水路运输管理机构责令限期整改；
限期指令核对
-/
def check_ecdabc431c35_45 : Rule := ⟨"违反本条例第二十七条第一款规定，水路运输经营者、国内船舶管理业务经营者不再具备法定的经营许可条件的", "县级以上水路运输管理机构", "", .deadline, "整改"⟩
theorem rule_ecdabc431c35_45 (e : Evidence) :
    review check_ecdabc431c35_45 e = .matched ↔ matched check_ecdabc431c35_45 e :=
  matched_iff check_ecdabc431c35_45 e
example : tests check_ecdabc431c35_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七十二条（节选）　住宅区物业服务企业违反本条例第二十五条第一款规定的，由消防救援机构责令限期改正；
限期指令核对
-/
def check_797aea3f5e44_72 : Rule := ⟨"住宅区物业服务企业违反本条例第二十五条第一款规定的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_797aea3f5e44_72 (e : Evidence) :
    review check_797aea3f5e44_72 e = .matched ↔ matched check_797aea3f5e44_72 e :=
  matched_iff check_797aea3f5e44_72 e
example : tests check_797aea3f5e44_72 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百零九条（节选）　违反本条例第八十六条第三款规定，建设单位拒绝出租车位、车库的，由县级人民政府物业管理行政主管部门责令限期改正，
限期指令核对
-/
def check_4e5abe519af4_109 : Rule := ⟨"违反本条例第八十六条第三款规定，建设单位拒绝出租车位、车库的", "县级人民政府物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_4e5abe519af4_109 (e : Evidence) :
    review check_4e5abe519af4_109 e = .matched ↔ matched check_4e5abe519af4_109 e :=
  matched_iff check_4e5abe519af4_109 e
example : tests check_4e5abe519af4_109 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十五条（节选）　违反本条例第二十八条第一项规定，生活垃圾分类收集、运输单位使用的运输工具不符合规定要求的，由县级以上人民政府生活垃圾分类监督管理部门责令改正；
责令事项核对
-/
def check_10eb88f5813f_45 : Rule := ⟨"违反本条例第二十八条第一项规定，生活垃圾分类收集、运输单位使用的运输工具不符合规定要求的", "县级以上人民政府生活垃圾分类监督管理部门", "", .unmarked, "改正"⟩
theorem rule_10eb88f5813f_45 (e : Evidence) :
    review check_10eb88f5813f_45 e = .matched ↔ matched check_10eb88f5813f_45 e :=
  matched_iff check_10eb88f5813f_45 e
example : tests check_10eb88f5813f_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十六条（节选）　违反本条例第十条第一项至第七项规定，危害电力设施的，由电力行政主管部门责令改正；
责令事项核对
-/
def check_d623e5a040e0_36 : Rule := ⟨"违反本条例第十条第一项至第七项规定，危害电力设施的", "电力行政主管部门", "", .unmarked, "改正"⟩
theorem rule_d623e5a040e0_36 (e : Evidence) :
    review check_d623e5a040e0_36 e = .matched ↔ matched check_d623e5a040e0_36 e :=
  matched_iff check_d623e5a040e0_36 e
example : tests check_d623e5a040e0_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四十一条（节选）　违反本条例第六条规定，以科普为名从事伪科学、迷信活动，以及损害社会公共利益和他人合法权益，未构成犯罪的，由有关主管部门责令改正，
责令事项核对
-/
def check_253f3f6f4997_41 : Rule := ⟨"违反本条例第六条规定，以科普为名从事伪科学、迷信活动，以及损害社会公共利益和他人合法权益，未构成犯罪的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_253f3f6f4997_41 (e : Evidence) :
    review check_253f3f6f4997_41 e = .matched ↔ matched check_253f3f6f4997_41 e :=
  matched_iff check_253f3f6f4997_41 e
example : tests check_253f3f6f4997_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第五十条（节选）　违反本条例第十五条规定，被检测单位拒绝检测的，由县级以上人民政府节能主管部门责令限期改正，
限期指令核对
-/
def check_2b082d3eb167_50 : Rule := ⟨"违反本条例第十五条规定，被检测单位拒绝检测的", "县级以上人民政府节能主管部门", "", .deadline, "改正"⟩
theorem rule_2b082d3eb167_50 (e : Evidence) :
    review check_2b082d3eb167_50 e = .matched ↔ matched check_2b082d3eb167_50 e :=
  matched_iff check_2b082d3eb167_50 e
example : tests check_2b082d3eb167_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十一条（节选）　违反本条例第二十九条第一款规定，用人单位非因法定事由，与见义勇为负伤致残人员解除劳动关系的，由人力资源和社会保障部门责令改正，
责令事项核对
-/
def check_24a5bc6495e9_41 : Rule := ⟨"违反本条例第二十九条第一款规定，用人单位非因法定事由，与见义勇为负伤致残人员解除劳动关系的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_24a5bc6495e9_41 (e : Evidence) :
    review check_24a5bc6495e9_41 e = .matched ↔ matched check_24a5bc6495e9_41 e :=
  matched_iff check_24a5bc6495e9_41 e
example : tests check_24a5bc6495e9_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
