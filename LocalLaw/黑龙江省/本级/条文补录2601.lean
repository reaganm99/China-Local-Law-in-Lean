import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第七十三条（节选）　违反本条例规定，新建住宅物业的建设单位选聘其出资设立的物业服务企业，以及建设单位法定代表人或者股东参股的物业服务企业承接该物业的前期物业服务的，由市、县级物业行政主管部门责令限期改正，
限期指令核对
-/
def check_e2ed5c52b1e0_73 : Rule := ⟨"违反本条例规定，新建住宅物业的建设单位选聘其出资设立的物业服务企业，以及建设单位法定代表人或者股东参股的物业服务企业承接该物业的前期物业服务的", "市、县级物业行政主管部门", "", .deadline, "改正"⟩
theorem rule_e2ed5c52b1e0_73 (e : Evidence) :
    review check_e2ed5c52b1e0_73 e = .matched ↔ matched check_e2ed5c52b1e0_73 e :=
  matched_iff check_e2ed5c52b1e0_73 e
example : tests check_e2ed5c52b1e0_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十八条（节选）　违反本条例，公园在5时至8时未向晨练者开放和未免收门票的，由有关部门责令立即改正；
立即指令核对
-/
def check_bb38994544c2_38 : Rule := ⟨"违反本条例，公园在5时至8时未向晨练者开放和未免收门票的", "有关部门", "", .immediate, "改正"⟩
theorem rule_bb38994544c2_38 (e : Evidence) :
    review check_bb38994544c2_38 e = .matched ↔ matched check_bb38994544c2_38 e :=
  matched_iff check_bb38994544c2_38 e
example : tests check_bb38994544c2_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .timingGap, .matched, .timingGap, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第三十七条（节选）　违反本条例第二十六条规定，水泥、预拌混凝土和预拌砂浆的生产、运输、中转单位以及工程建设和施工单位，未配置散装水泥、预拌混凝土和预拌砂浆相应设施、设备的，由散装水泥管理机构责令限期改正；
限期指令核对
-/
def check_7511d632e827_37 : Rule := ⟨"违反本条例第二十六条规定，水泥、预拌混凝土和预拌砂浆的生产、运输、中转单位以及工程建设和施工单位，未配置散装水泥、预拌混凝土和预拌砂浆相应设施、设备的", "散装水泥管理机构", "", .deadline, "改正"⟩
theorem rule_7511d632e827_37 (e : Evidence) :
    review check_7511d632e827_37 e = .matched ↔ matched check_7511d632e827_37 e :=
  matched_iff check_7511d632e827_37 e
example : tests check_7511d632e827_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第二十三条（节选）　未经批准变更扶贫开发项目和资金用途的，由主管部门责令改正，
责令事项核对
-/
def check_3fe91283670b_23 : Rule := ⟨"未经批准变更扶贫开发项目和资金用途的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_3fe91283670b_23 (e : Evidence) :
    review check_3fe91283670b_23 e = .matched ↔ matched check_3fe91283670b_23 e :=
  matched_iff check_3fe91283670b_23 e
example : tests check_3fe91283670b_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十九条（节选）　违反本条例规定，建设单位新建、改建、扩建农田水利工程不符合农田水利规划的，由县以上水行政主管部门责令停止建设，
责令事项核对
-/
def check_342de8a767b8_39 : Rule := ⟨"违反本条例规定，建设单位新建、改建、扩建农田水利工程不符合农田水利规划的", "县以上水行政主管部门", "", .unmarked, "停止建设"⟩
theorem rule_342de8a767b8_39 (e : Evidence) :
    review check_342de8a767b8_39 e = .matched ↔ matched check_342de8a767b8_39 e :=
  matched_iff check_342de8a767b8_39 e
example : tests check_342de8a767b8_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十四条（节选）　用人单位违反本条例规定，未在规定期限内与被招用人员依法签订书面劳动合同的，由人力资源和社会保障行政部门责令限期改正。
限期指令核对
-/
def check_84da2867285b_34 : Rule := ⟨"用人单位违反本条例规定，未在规定期限内与被招用人员依法签订书面劳动合同的", "人力资源和社会保障行政部门", "", .deadline, "改正"⟩
theorem rule_84da2867285b_34 (e : Evidence) :
    review check_84da2867285b_34 e = .matched ↔ matched check_84da2867285b_34 e :=
  matched_iff check_84da2867285b_34 e
example : tests check_84da2867285b_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十七条（节选）　违反本条例规定，未取得商品房预售许可证明，擅自预售商品房的，由县级以上人民政府住房和城乡建设主管部门责令停止违法行为，
责令事项核对
-/
def check_cd1a5c8936f2_27 : Rule := ⟨"违反本条例规定，未取得商品房预售许可证明，擅自预售商品房的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_cd1a5c8936f2_27 (e : Evidence) :
    review check_cd1a5c8936f2_27 e = .matched ↔ matched check_cd1a5c8936f2_27 e :=
  matched_iff check_cd1a5c8936f2_27 e
example : tests check_cd1a5c8936f2_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第五十条（节选）　违反本条例第二十五条第二款规定，管道燃气经营企业拒不向已入住用户免费提供气瓶和相匹配燃气灶借用服务的，由燃气管理部门责令限期改正；
限期指令核对
-/
def check_0a5e361c8c30_50 : Rule := ⟨"违反本条例第二十五条第二款规定，管道燃气经营企业拒不向已入住用户免费提供气瓶和相匹配燃气灶借用服务的", "燃气管理部门", "", .deadline, "改正"⟩
theorem rule_0a5e361c8c30_50 (e : Evidence) :
    review check_0a5e361c8c30_50 e = .matched ↔ matched check_0a5e361c8c30_50 e :=
  matched_iff check_0a5e361c8c30_50 e
example : tests check_0a5e361c8c30_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十九条（节选）　违反本条例规定，重点区域内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未安装卫星定位装置、未接入所在地城市管理公共平台，或者不保持卫星定位装置正常运行的，由县级以上人民政府确定的监督管理部门责令改正，
责令事项核对
-/
def check_97badc8bd6e7_69 : Rule := ⟨"违反本条例规定，重点区域内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未安装卫星定位装置、未接入所在地城市管理公共平台，或者不保持卫星定位装置正常运行的", "县级以上人民政府确定的监督管理部门", "", .unmarked, "改正"⟩
theorem rule_97badc8bd6e7_69 (e : Evidence) :
    review check_97badc8bd6e7_69 e = .matched ↔ matched check_97badc8bd6e7_69 e :=
  matched_iff check_97badc8bd6e7_69 e
example : tests check_97badc8bd6e7_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十四条（节选）　违反本条例规定，宗教活动场所在建设过程中随意更改规划方案的，由有关部门责令停止施工，
责令事项核对
-/
def check_38e54e2cbd06_44 : Rule := ⟨"违反本条例规定，宗教活动场所在建设过程中随意更改规划方案的", "有关部门", "", .unmarked, "停止施工"⟩
theorem rule_38e54e2cbd06_44 (e : Evidence) :
    review check_38e54e2cbd06_44 e = .matched ↔ matched check_38e54e2cbd06_44 e :=
  matched_iff check_38e54e2cbd06_44 e
example : tests check_38e54e2cbd06_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十条（节选）　违反本办法第十八条规定，以女职工结婚、怀孕、休产假、哺乳等为由，降低女职工工资，单方解除劳动（聘用）合同或者服务协议的，由劳动和社会保障行政部门责令改正，
责令事项核对
-/
def check_2e9ac0e0265f_40 : Rule := ⟨"违反本办法第十八条规定，以女职工结婚、怀孕、休产假、哺乳等为由，降低女职工工资，单方解除劳动（聘用）合同或者服务协议的", "劳动和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_2e9ac0e0265f_40 (e : Evidence) :
    review check_2e9ac0e0265f_40 e = .matched ↔ matched check_2e9ac0e0265f_40 e :=
  matched_iff check_2e9ac0e0265f_40 e
example : tests check_2e9ac0e0265f_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十四条（节选）　违反本办法第二十六条第二款规定，以村民会议、村民代表会议的决定或者村规民约等形式侵害农村妇女土地承包经营等权益的，由当地人民政府责令改正，
责令事项核对
-/
def check_2e9ac0e0265f_44 : Rule := ⟨"违反本办法第二十六条第二款规定，以村民会议、村民代表会议的决定或者村规民约等形式侵害农村妇女土地承包经营等权益的", "当地人民政府", "", .unmarked, "改正"⟩
theorem rule_2e9ac0e0265f_44 (e : Evidence) :
    review check_2e9ac0e0265f_44 e = .matched ↔ matched check_2e9ac0e0265f_44 e :=
  matched_iff check_2e9ac0e0265f_44 e
example : tests check_2e9ac0e0265f_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十八条（节选）　违反本办法规定，未按规定安装、使用防雷电装置和产品或已安装防雷电装置未经检测或者检测不合格投入使用的，由当地县级以上气象主管机构责令限期改正，
限期指令核对
-/
def check_7e0b5c96dda3_28 : Rule := ⟨"违反本办法规定，未按规定安装、使用防雷电装置和产品或已安装防雷电装置未经检测或者检测不合格投入使用的", "当地县级以上气象主管机构", "", .deadline, "改正"⟩
theorem rule_7e0b5c96dda3_28 (e : Evidence) :
    review check_7e0b5c96dda3_28 e = .matched ↔ matched check_7e0b5c96dda3_28 e :=
  matched_iff check_7e0b5c96dda3_28 e
example : tests check_7e0b5c96dda3_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第五十五条（节选）　违反本条例规定，工程造价咨询企业出具虚假工程造价成果文件的，由工程所在地市、县级人民政府住房和城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_ad3088d52116_55 : Rule := ⟨"违反本条例规定，工程造价咨询企业出具虚假工程造价成果文件的", "工程所在地市、县级人民政府住房和城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_ad3088d52116_55 (e : Evidence) :
    review check_ad3088d52116_55 e = .matched ↔ matched check_ad3088d52116_55 e :=
  matched_iff check_ad3088d52116_55 e
example : tests check_ad3088d52116_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十七条（节选）　监理单位违反本条例第十八条第二款规定的，由工程质量监督机构责令改正；
责令事项核对
-/
def check_751d72f078e2_37 : Rule := ⟨"监理单位违反本条例第十八条第二款规定的", "工程质量监督机构", "", .unmarked, "改正"⟩
theorem rule_751d72f078e2_37 (e : Evidence) :
    review check_751d72f078e2_37 e = .matched ↔ matched check_751d72f078e2_37 e :=
  matched_iff check_751d72f078e2_37 e
example : tests check_751d72f078e2_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十五条（节选）　违反本条例第十八条第二款规定的，由教育行政部门责令改正，
责令事项核对
-/
def check_8e306630cda0_55 : Rule := ⟨"违反本条例第十八条第二款规定的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_55 (e : Evidence) :
    review check_8e306630cda0_55 e = .matched ↔ matched check_8e306630cda0_55 e :=
  matched_iff check_8e306630cda0_55 e
example : tests check_8e306630cda0_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十七条（节选）　违反本条例第二十二条、第二十五条第二款规定的，由教育行政部门责令改正，
责令事项核对
-/
def check_8e306630cda0_57 : Rule := ⟨"违反本条例第二十二条、第二十五条第二款规定的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_57 (e : Evidence) :
    review check_8e306630cda0_57 e = .matched ↔ matched check_8e306630cda0_57 e :=
  matched_iff check_8e306630cda0_57 e
example : tests check_8e306630cda0_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十九条（节选）　违反本条例第二十八条、第二十九条规定的，由教育行政部门责令改正，
责令事项核对
-/
def check_8e306630cda0_59 : Rule := ⟨"违反本条例第二十八条、第二十九条规定的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_59 (e : Evidence) :
    review check_8e306630cda0_59 e = .matched ↔ matched check_8e306630cda0_59 e :=
  matched_iff check_8e306630cda0_59 e
example : tests check_8e306630cda0_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十条（节选）　违反本条例第三十二条第一款规定的，由教育行政部门责令改正，
责令事项核对
-/
def check_8e306630cda0_60 : Rule := ⟨"违反本条例第三十二条第一款规定的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_60 (e : Evidence) :
    review check_8e306630cda0_60 e = .matched ↔ matched check_8e306630cda0_60 e :=
  matched_iff check_8e306630cda0_60 e
example : tests check_8e306630cda0_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十一条（节选）　违反本条例第三十五条、第四十二条和第四十七条第二款规定的，由主管部门责令改正，
责令事项核对
-/
def check_8e306630cda0_61 : Rule := ⟨"违反本条例第三十五条、第四十二条和第四十七条第二款规定的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_61 (e : Evidence) :
    review check_8e306630cda0_61 e = .matched ↔ matched check_8e306630cda0_61 e :=
  matched_iff check_8e306630cda0_61 e
example : tests check_8e306630cda0_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十三条（节选）　违反本条例第三十九条规定的，由主管部门责令改正，
责令事项核对
-/
def check_8e306630cda0_63 : Rule := ⟨"违反本条例第三十九条规定的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_8e306630cda0_63 (e : Evidence) :
    review check_8e306630cda0_63 e = .matched ↔ matched check_8e306630cda0_63 e :=
  matched_iff check_8e306630cda0_63 e
example : tests check_8e306630cda0_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十六条（节选）　政府举办的残疾人康复服务机构违反本条例第十七条规定，未依法减免残疾人相关费用的，由其主管部门责令限期改正；
限期指令核对
-/
def check_0c10d98d54c1_56 : Rule := ⟨"政府举办的残疾人康复服务机构违反本条例第十七条规定，未依法减免残疾人相关费用的", "其主管部门", "", .deadline, "改正"⟩
theorem rule_0c10d98d54c1_56 (e : Evidence) :
    review check_0c10d98d54c1_56 e = .matched ↔ matched check_0c10d98d54c1_56 e :=
  matched_iff check_0c10d98d54c1_56 e
example : tests check_0c10d98d54c1_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第四十八条（节选）　违反本条例规定，在十五度以上坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的，由县级以上水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_6a7349b3b443_48 : Rule := ⟨"违反本条例规定，在十五度以上坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的", "县级以上水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_6a7349b3b443_48 (e : Evidence) :
    review check_6a7349b3b443_48 e = .matched ↔ matched check_6a7349b3b443_48 e :=
  matched_iff check_6a7349b3b443_48 e
example : tests check_6a7349b3b443_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六十八条（节选）　违反本条例规定，应当开具信誉卡而未开具的，由工商行政管理部门责令改正，
责令事项核对
-/
def check_5f56872ff003_68 : Rule := ⟨"违反本条例规定，应当开具信誉卡而未开具的", "工商行政管理部门", "", .unmarked, "改正"⟩
theorem rule_5f56872ff003_68 (e : Evidence) :
    review check_5f56872ff003_68 e = .matched ↔ matched check_5f56872ff003_68 e :=
  matched_iff check_5f56872ff003_68 e
example : tests check_5f56872ff003_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五十二条（节选）　住宅区的物业服务人违反本条例规定的，由消防救援机构责令限期改正；
限期指令核对
-/
def check_b3b514684164_52 : Rule := ⟨"住宅区的物业服务人违反本条例规定的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_b3b514684164_52 (e : Evidence) :
    review check_b3b514684164_52 e = .matched ↔ matched check_b3b514684164_52 e :=
  matched_iff check_b3b514684164_52 e
example : tests check_b3b514684164_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十三条（节选）　违反本条例第九条规定，非法占用电力设施用地、架空输电线路走廊或者电力电缆通道的，由县级以上人民政府责令限期改正；
限期指令核对
-/
def check_6609f2a8cf6b_43 : Rule := ⟨"违反本条例第九条规定，非法占用电力设施用地、架空输电线路走廊或者电力电缆通道的", "县级以上人民政府", "", .deadline, "改正"⟩
theorem rule_6609f2a8cf6b_43 (e : Evidence) :
    review check_6609f2a8cf6b_43 e = .matched ↔ matched check_6609f2a8cf6b_43 e :=
  matched_iff check_6609f2a8cf6b_43 e
example : tests check_6609f2a8cf6b_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十六条（节选）　违反本条例规定，未按规定履行优待老年人义务的，由有关主管部门责令改正。
责令事项核对
-/
def check_73a0691bbe17_66 : Rule := ⟨"违反本条例规定，未按规定履行优待老年人义务的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_73a0691bbe17_66 (e : Evidence) :
    review check_73a0691bbe17_66 e = .matched ↔ matched check_73a0691bbe17_66 e :=
  matched_iff check_73a0691bbe17_66 e
example : tests check_73a0691bbe17_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十六条（节选）　工业企业单位产品能耗超过国家标准或者地方标准的，由工业行政主管部门责令限期整改；
限期指令核对
-/
def check_bfb2189f743e_66 : Rule := ⟨"工业企业单位产品能耗超过国家标准或者地方标准的", "工业行政主管部门", "", .deadline, "整改"⟩
theorem rule_bfb2189f743e_66 (e : Evidence) :
    review check_bfb2189f743e_66 e = .matched ↔ matched check_bfb2189f743e_66 e :=
  matched_iff check_bfb2189f743e_66 e
example : tests check_bfb2189f743e_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第七十一条（节选）　违反本条例规定，擅自迁移、拆除和占用公共汽（电）车交通基础设施的，由县级以上道路运输管理机构责令改正，
责令事项核对
-/
def check_12453068b92d_71 : Rule := ⟨"违反本条例规定，擅自迁移、拆除和占用公共汽（电）车交通基础设施的", "县级以上道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_12453068b92d_71 (e : Evidence) :
    review check_12453068b92d_71 e = .matched ↔ matched check_12453068b92d_71 e :=
  matched_iff check_12453068b92d_71 e
example : tests check_12453068b92d_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第七十七条（节选）　违反本条例规定，道路货运经营者未建立货物验视制度的，由县级以上道路运输管理机构责令改正，
责令事项核对
-/
def check_12453068b92d_77 : Rule := ⟨"违反本条例规定，道路货运经营者未建立货物验视制度的", "县级以上道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_12453068b92d_77 (e : Evidence) :
    review check_12453068b92d_77 e = .matched ↔ matched check_12453068b92d_77 e :=
  matched_iff check_12453068b92d_77 e
example : tests check_12453068b92d_77 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第七十九条（节选）　违反本条例规定，机动车维修经营者未按照规定建立维修配件采购登记台帐、记录有关内容的，由县级以上道路运输管理机构责令改正，
责令事项核对
-/
def check_12453068b92d_79 : Rule := ⟨"违反本条例规定，机动车维修经营者未按照规定建立维修配件采购登记台帐、记录有关内容的", "县级以上道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_12453068b92d_79 (e : Evidence) :
    review check_12453068b92d_79 e = .matched ↔ matched check_12453068b92d_79 e :=
  matched_iff check_12453068b92d_79 e
example : tests check_12453068b92d_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十条（节选）　违反本条例规定，机动车驾驶员培训机构在许可的训练场地外开展场地训练的，由县级以上道路运输管理机构责令改正，
责令事项核对
-/
def check_12453068b92d_80 : Rule := ⟨"违反本条例规定，机动车驾驶员培训机构在许可的训练场地外开展场地训练的", "县级以上道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_12453068b92d_80 (e : Evidence) :
    review check_12453068b92d_80 e = .matched ↔ matched check_12453068b92d_80 e :=
  matched_iff check_12453068b92d_80 e
example : tests check_12453068b92d_80 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十一条（节选）　汽车租赁经营者未按本条例要求备案的，由县级以上道路运输管理机构责令限期改正，
限期指令核对
-/
def check_12453068b92d_81 : Rule := ⟨"汽车租赁经营者未按本条例要求备案的", "县级以上道路运输管理机构", "", .deadline, "改正"⟩
theorem rule_12453068b92d_81 (e : Evidence) :
    review check_12453068b92d_81 e = .matched ↔ matched check_12453068b92d_81 e :=
  matched_iff check_12453068b92d_81 e
example : tests check_12453068b92d_81 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百零四条（节选）　违反本条例规定，医疗机构和疾病预防控制机构发现食源性疾病病例或者疑似食源性疾病病例后，未按规定及时报告的，由卫生健康行政部门责令改正，
责令事项核对
-/
def check_0060519ef94d_104 : Rule := ⟨"违反本条例规定，医疗机构和疾病预防控制机构发现食源性疾病病例或者疑似食源性疾病病例后，未按规定及时报告的", "卫生健康行政部门", "", .unmarked, "改正"⟩
theorem rule_0060519ef94d_104 (e : Evidence) :
    review check_0060519ef94d_104 e = .matched ↔ matched check_0060519ef94d_104 e :=
  matched_iff check_0060519ef94d_104 e
example : tests check_0060519ef94d_104 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
