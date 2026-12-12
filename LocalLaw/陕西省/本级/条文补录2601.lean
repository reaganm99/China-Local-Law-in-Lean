import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十九条（节选）　企业、事业单位违反本条例第七条第一款规定，有条件履行而不履行实施继续教育职责的，由人力资源和社会保障行政部门或上级主管部门、行业组织责令改正；
责令事项核对
-/
def check_83f1a18ed8b6_19 : Rule := ⟨"企业、事业单位违反本条例第七条第一款规定，有条件履行而不履行实施继续教育职责的", "人力资源和社会保障行政部门或上级主管部门、行业组织", "", .unmarked, "改正"⟩
theorem rule_83f1a18ed8b6_19 (e : Evidence) :
    review check_83f1a18ed8b6_19 e = .matched ↔ matched check_83f1a18ed8b6_19 e :=
  matched_iff check_83f1a18ed8b6_19 e
example : tests check_83f1a18ed8b6_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第二十一条（节选）　国家机关及其工作人员在继续教育管理工作中，不履行职责或者徇私舞弊、弄虚作假的，由其所在单位或上级主管部门责令改正，
责令事项核对
-/
def check_83f1a18ed8b6_21 : Rule := ⟨"国家机关及其工作人员在继续教育管理工作中，不履行职责或者徇私舞弊、弄虚作假的", "其所在单位或上级主管部门", "", .unmarked, "改正"⟩
theorem rule_83f1a18ed8b6_21 (e : Evidence) :
    review check_83f1a18ed8b6_21 e = .matched ↔ matched check_83f1a18ed8b6_21 e :=
  matched_iff check_83f1a18ed8b6_21 e
example : tests check_83f1a18ed8b6_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第五十六条（节选）　经营者违反本条例第十五条禁止强迫高价交易规定的，由价格主管部门责令改正，
责令事项核对
-/
def check_1a4f310e09fc_56 : Rule := ⟨"经营者违反本条例第十五条禁止强迫高价交易规定的", "价格主管部门", "", .unmarked, "改正"⟩
theorem rule_1a4f310e09fc_56 (e : Evidence) :
    review check_1a4f310e09fc_56 e = .matched ↔ matched check_1a4f310e09fc_56 e :=
  matched_iff check_1a4f310e09fc_56 e
example : tests check_1a4f310e09fc_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十九条（节选）　企业违反本条例第十四条第一款规定，不为职工协商代表支付工资的，由劳动行政主管部门责令改正。
责令事项核对
-/
def check_2ad3164c83ee_29 : Rule := ⟨"企业违反本条例第十四条第一款规定，不为职工协商代表支付工资的", "劳动行政主管部门", "", .unmarked, "改正"⟩
theorem rule_2ad3164c83ee_29 (e : Evidence) :
    review check_2ad3164c83ee_29 e = .matched ↔ matched check_2ad3164c83ee_29 e :=
  matched_iff check_2ad3164c83ee_29 e
example : tests check_2ad3164c83ee_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第四十六条（节选）　违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的，由有关机关责令限期改正；
限期指令核对
-/
def check_4856bd18d1e6_46 : Rule := ⟨"违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的", "有关机关", "", .deadline, "改正"⟩
theorem rule_4856bd18d1e6_46 (e : Evidence) :
    review check_4856bd18d1e6_46 e = .matched ↔ matched check_4856bd18d1e6_46 e :=
  matched_iff check_4856bd18d1e6_46 e
example : tests check_4856bd18d1e6_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第四十七条（节选）　违反本条例规定，侵占公共文化设施的建设用地或者擅自改变其用途的，由县级以上人民政府土地、城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_4856bd18d1e6_47 : Rule := ⟨"违反本条例规定，侵占公共文化设施的建设用地或者擅自改变其用途的", "县级以上人民政府土地、城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_4856bd18d1e6_47 (e : Evidence) :
    review check_4856bd18d1e6_47 e = .matched ↔ matched check_4856bd18d1e6_47 e :=
  matched_iff check_4856bd18d1e6_47 e
example : tests check_4856bd18d1e6_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五十六条（节选）　违反本条例第十七条第一款规定，建设单位在地下管线工程覆土前未按规定进行竣工测量的，由城市规划主管部门责令限期改正，
限期指令核对
-/
def check_9243aba48f93_56 : Rule := ⟨"违反本条例第十七条第一款规定，建设单位在地下管线工程覆土前未按规定进行竣工测量的", "城市规划主管部门", "", .deadline, "改正"⟩
theorem rule_9243aba48f93_56 (e : Evidence) :
    review check_9243aba48f93_56 e = .matched ↔ matched check_9243aba48f93_56 e :=
  matched_iff check_9243aba48f93_56 e
example : tests check_9243aba48f93_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第三十五条（节选）　违反本条例第十四条规定，新建建设项目的绿地率未达到规定标准的，由城镇绿化主管部门责令限期改正；
限期指令核对
-/
def check_71781dd3b785_35 : Rule := ⟨"违反本条例第十四条规定，新建建设项目的绿地率未达到规定标准的", "城镇绿化主管部门", "", .deadline, "改正"⟩
theorem rule_71781dd3b785_35 (e : Evidence) :
    review check_71781dd3b785_35 e = .matched ↔ matched check_71781dd3b785_35 e :=
  matched_iff check_71781dd3b785_35 e
example : tests check_71781dd3b785_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第三十七条（节选）　违反本条例第二十六条规定，擅自移植树木的，由城镇绿化主管部门责令限期改正；
限期指令核对
-/
def check_71781dd3b785_37 : Rule := ⟨"违反本条例第二十六条规定，擅自移植树木的", "城镇绿化主管部门", "", .deadline, "改正"⟩
theorem rule_71781dd3b785_37 (e : Evidence) :
    review check_71781dd3b785_37 e = .matched ↔ matched check_71781dd3b785_37 e :=
  matched_iff check_71781dd3b785_37 e
example : tests check_71781dd3b785_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四十一条（节选）　违反本条例第十一条、第十二条规定，宗教团体未按规定办理备案、注销手续的，由县级以上宗教事务行政管理部门责令限期改正；
限期指令核对
-/
def check_c35710361adb_41 : Rule := ⟨"违反本条例第十一条、第十二条规定，宗教团体未按规定办理备案、注销手续的", "县级以上宗教事务行政管理部门", "", .deadline, "改正"⟩
theorem rule_c35710361adb_41 (e : Evidence) :
    review check_c35710361adb_41 e = .matched ↔ matched check_c35710361adb_41 e :=
  matched_iff check_c35710361adb_41 e
example : tests check_c35710361adb_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十二条（节选）　广播、电视、报刊、网络等媒体和各类出版物、电子信息处理和信息技术产品的用语用字，违反本办法规定的，由文化、广播电视、新闻出版、信息产业等行政主管部门责令限期改正；
限期指令核对
-/
def check_c41f018e438d_22 : Rule := ⟨"广播、电视、报刊、网络等媒体和各类出版物、电子信息处理和信息技术产品的用语用字，违反本办法规定的", "文化、广播电视、新闻出版、信息产业等行政主管部门", "", .deadline, "改正"⟩
theorem rule_c41f018e438d_22 (e : Evidence) :
    review check_c41f018e438d_22 e = .matched ↔ matched check_c41f018e438d_22 e :=
  matched_iff check_c41f018e438d_22 e
example : tests check_c41f018e438d_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三十二条（节选）　违反本办法第十二条规定，超出核准的项目、范围，开展采供血业务的，由县级以上卫生行政部门责令改正，
责令事项核对
-/
def check_ab29e1352fde_32 : Rule := ⟨"违反本办法第十二条规定，超出核准的项目、范围，开展采供血业务的", "县级以上卫生行政部门", "", .unmarked, "改正"⟩
theorem rule_ab29e1352fde_32 (e : Evidence) :
    review check_ab29e1352fde_32 e = .matched ↔ matched check_ab29e1352fde_32 e :=
  matched_iff check_ab29e1352fde_32 e
example : tests check_ab29e1352fde_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十条（节选）　违反本办法第十三条规定，在沙化土地上砍挖灌木、药材及其他固沙植物的，由县级以上林业行政主管部门责令停止违法行为，
责令事项核对
-/
def check_b330a62c6896_30 : Rule := ⟨"违反本办法第十三条规定，在沙化土地上砍挖灌木、药材及其他固沙植物的", "县级以上林业行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b330a62c6896_30 (e : Evidence) :
    review check_b330a62c6896_30 e = .matched ↔ matched check_b330a62c6896_30 e :=
  matched_iff check_b330a62c6896_30 e
example : tests check_b330a62c6896_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十一条（节选）　违反本办法第十四条第一款规定，在沙化土地上放牧的，由县级以上人民政府林业行政主管部门责令改正，
责令事项核对
-/
def check_b330a62c6896_31 : Rule := ⟨"违反本办法第十四条第一款规定，在沙化土地上放牧的", "县级以上人民政府林业行政主管部门", "", .unmarked, "改正"⟩
theorem rule_b330a62c6896_31 (e : Evidence) :
    review check_b330a62c6896_31 e = .matched ↔ matched check_b330a62c6896_31 e :=
  matched_iff check_b330a62c6896_31 e
example : tests check_b330a62c6896_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六十一条（节选）　违反本条例第十二条规定，建设单位未组织进行设计交底和图纸会审的，由建设工程质量安全监督机构责令改正；
责令事项核对
-/
def check_942a65b11222_61 : Rule := ⟨"违反本条例第十二条规定，建设单位未组织进行设计交底和图纸会审的", "建设工程质量安全监督机构", "", .unmarked, "改正"⟩
theorem rule_942a65b11222_61 (e : Evidence) :
    review check_942a65b11222_61 e = .matched ↔ matched check_942a65b11222_61 e :=
  matched_iff check_942a65b11222_61 e
example : tests check_942a65b11222_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六十二条（节选）　违反本条例第十四条规定，建设单位未在开工前支付建设工程安全文明施工措施费和建筑施工安全生产责任保险费的，由建设工程质量安全监督机构责令限期改正；
限期指令核对
-/
def check_942a65b11222_62 : Rule := ⟨"违反本条例第十四条规定，建设单位未在开工前支付建设工程安全文明施工措施费和建筑施工安全生产责任保险费的", "建设工程质量安全监督机构", "", .deadline, "改正"⟩
theorem rule_942a65b11222_62 (e : Evidence) :
    review check_942a65b11222_62 e = .matched ↔ matched check_942a65b11222_62 e :=
  matched_iff check_942a65b11222_62 e
example : tests check_942a65b11222_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六十六条（节选）　违反本条例第十九条规定，建设单位未组织竣工验收或者建设工程验收不合格交付使用的，由建设工程质量安全监督机构责令改正，
责令事项核对
-/
def check_942a65b11222_66 : Rule := ⟨"违反本条例第十九条规定，建设单位未组织竣工验收或者建设工程验收不合格交付使用的", "建设工程质量安全监督机构", "", .unmarked, "改正"⟩
theorem rule_942a65b11222_66 (e : Evidence) :
    review check_942a65b11222_66 e = .matched ↔ matched check_942a65b11222_66 e :=
  matched_iff check_942a65b11222_66 e
example : tests check_942a65b11222_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第七十六条（节选）　违反本条例第三十二条规定，施工单位挪用安全文明施工措施费的，由建设工程质量安全监督机构责令限期改正，
限期指令核对
-/
def check_942a65b11222_76 : Rule := ⟨"违反本条例第三十二条规定，施工单位挪用安全文明施工措施费的", "建设工程质量安全监督机构", "", .deadline, "改正"⟩
theorem rule_942a65b11222_76 (e : Evidence) :
    review check_942a65b11222_76 e = .matched ↔ matched check_942a65b11222_76 e :=
  matched_iff check_942a65b11222_76 e
example : tests check_942a65b11222_76 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第七十八条（节选）　违反本条例第三十五条第三款规定，施工单位在建设工程中使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备的，由建设工程质量安全监督机构责令改正，
责令事项核对
-/
def check_942a65b11222_78 : Rule := ⟨"违反本条例第三十五条第三款规定，施工单位在建设工程中使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备的", "建设工程质量安全监督机构", "", .unmarked, "改正"⟩
theorem rule_942a65b11222_78 (e : Evidence) :
    review check_942a65b11222_78 e = .matched ↔ matched check_942a65b11222_78 e :=
  matched_iff check_942a65b11222_78 e
example : tests check_942a65b11222_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十一条（节选）　违反本条例规定，生产实心黏土砖的，由自然资源主管部门责令限期改正，
限期指令核对
-/
def check_3d8e0b707c23_61 : Rule := ⟨"违反本条例规定，生产实心黏土砖的", "自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_3d8e0b707c23_61 (e : Evidence) :
    review check_3d8e0b707c23_61 e = .matched ↔ matched check_3d8e0b707c23_61 e :=
  matched_iff check_3d8e0b707c23_61 e
example : tests check_3d8e0b707c23_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十八条（节选）　违反本条例规定，施工单位未按照审查合格的施工图设计文件进行施工的，由县级以上住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_60dc079f50f2_48 : Rule := ⟨"违反本条例规定，施工单位未按照审查合格的施工图设计文件进行施工的", "县级以上住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_60dc079f50f2_48 (e : Evidence) :
    review check_60dc079f50f2_48 e = .matched ↔ matched check_60dc079f50f2_48 e :=
  matched_iff check_60dc079f50f2_48 e
example : tests check_60dc079f50f2_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三十二条（节选）　违反本条例第十条、第十一条和第二十八条规定，擅自设立水文测站或者未经同意擅自在水文测站上下游建设影响水文监测工程的，由水文机构责令停止违法行为，
责令事项核对
-/
def check_8b6c80f213af_32 : Rule := ⟨"违反本条例第十条、第十一条和第二十八条规定，擅自设立水文测站或者未经同意擅自在水文测站上下游建设影响水文监测工程的", "水文机构", "", .unmarked, "停止违法行为"⟩
theorem rule_8b6c80f213af_32 (e : Evidence) :
    review check_8b6c80f213af_32 e = .matched ↔ matched check_8b6c80f213af_32 e :=
  matched_iff check_8b6c80f213af_32 e
example : tests check_8b6c80f213af_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十九条（节选）　违反本条例第三十六条的规定，在交通运输主管部门划定的漂流水域外从事漂流经营活动的，由县级以上交通运输主管部门责令停止违法行为。
责令事项核对
-/
def check_6a6d80b280cc_49 : Rule := ⟨"违反本条例第三十六条的规定，在交通运输主管部门划定的漂流水域外从事漂流经营活动的", "县级以上交通运输主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_6a6d80b280cc_49 (e : Evidence) :
    review check_6a6d80b280cc_49 e = .matched ↔ matched check_6a6d80b280cc_49 e :=
  matched_iff check_6a6d80b280cc_49 e
example : tests check_6a6d80b280cc_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十八条（节选）　城市人民政府及其住房和城乡建设行政部门或者城市市容环境卫生行政部门未按照城市规划要求和城市环境卫生设施建设标准建设环境卫生基础设施的，由上级人民政府责令限期改正，
限期指令核对
-/
def check_ac633ebc2004_28 : Rule := ⟨"城市人民政府及其住房和城乡建设行政部门或者城市市容环境卫生行政部门未按照城市规划要求和城市环境卫生设施建设标准建设环境卫生基础设施的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_ac633ebc2004_28 (e : Evidence) :
    review check_ac633ebc2004_28 e = .matched ↔ matched check_ac633ebc2004_28 e :=
  matched_iff check_ac633ebc2004_28 e
example : tests check_ac633ebc2004_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百零二条（节选）　违反本条例第七十一条第二款规定，物业服务人将其应当提供的物业服务转委托给第三人或者将全部物业服务支解后分别转委托给第三人的，由县级以上住房和城乡建设主管部门责令限期改正，
限期指令核对
-/
def check_8fbd45f5ed53_102 : Rule := ⟨"违反本条例第七十一条第二款规定，物业服务人将其应当提供的物业服务转委托给第三人或者将全部物业服务支解后分别转委托给第三人的", "县级以上住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_8fbd45f5ed53_102 (e : Evidence) :
    review check_8fbd45f5ed53_102 e = .matched ↔ matched check_8fbd45f5ed53_102 e :=
  matched_iff check_8fbd45f5ed53_102 e
example : tests check_8fbd45f5ed53_102 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百零四条（节选）　违反本条例第七十三条第三款规定，物业服务人在接受委托代收有关费用时向业主收取手续费等额外费用的，由县级以上市场监督管理部门责令限期改正，
限期指令核对
-/
def check_8fbd45f5ed53_104 : Rule := ⟨"违反本条例第七十三条第三款规定，物业服务人在接受委托代收有关费用时向业主收取手续费等额外费用的", "县级以上市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_8fbd45f5ed53_104 (e : Evidence) :
    review check_8fbd45f5ed53_104 e = .matched ↔ matched check_8fbd45f5ed53_104 e :=
  matched_iff check_8fbd45f5ed53_104 e
example : tests check_8fbd45f5ed53_104 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十一条（节选）　违反本条例第八十六条规定，业主未提供缴存维修资金凭证，建设单位擅自将房屋交付使用的，由县级以上住房和城乡建设主管部门责令限期改正；
限期指令核对
-/
def check_8fbd45f5ed53_111 : Rule := ⟨"违反本条例第八十六条规定，业主未提供缴存维修资金凭证，建设单位擅自将房屋交付使用的", "县级以上住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_8fbd45f5ed53_111 (e : Evidence) :
    review check_8fbd45f5ed53_111 e = .matched ↔ matched check_8fbd45f5ed53_111 e :=
  matched_iff check_8fbd45f5ed53_111 e
example : tests check_8fbd45f5ed53_111 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五十条（节选）　未取得勘查许可证擅自进行勘查工作或者超越批准的勘查区块范围进行勘查工作的，由县级以上人民政府自然资源行政主管部门责令停止违法行为，
责令事项核对
-/
def check_eca64a133a9b_50 : Rule := ⟨"未取得勘查许可证擅自进行勘查工作或者超越批准的勘查区块范围进行勘查工作的", "县级以上人民政府自然资源行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_eca64a133a9b_50 (e : Evidence) :
    review check_eca64a133a9b_50 e = .matched ↔ matched check_eca64a133a9b_50 e :=
  matched_iff check_eca64a133a9b_50 e
example : tests check_eca64a133a9b_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五十四条（节选）　不按本条例规定办理勘查许可证和采矿许可证变更或者注销登记手续的，由县级以上人民政府自然资源行政主管部门责令限期改正；
限期指令核对
-/
def check_eca64a133a9b_54 : Rule := ⟨"不按本条例规定办理勘查许可证和采矿许可证变更或者注销登记手续的", "县级以上人民政府自然资源行政主管部门", "", .deadline, "改正"⟩
theorem rule_eca64a133a9b_54 (e : Evidence) :
    review check_eca64a133a9b_54 e = .matched ↔ matched check_eca64a133a9b_54 e :=
  matched_iff check_eca64a133a9b_54 e
example : tests check_eca64a133a9b_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十条（节选）　违反本条例第五条第二款规定，县级以上人民政府未将艾滋病防治工作纳入部门目标责任制或者未实施目标责任制绩效考核的，由上级人民政府责令限期改正，
限期指令核对
-/
def check_cd25b39cb4e5_60 : Rule := ⟨"违反本条例第五条第二款规定，县级以上人民政府未将艾滋病防治工作纳入部门目标责任制或者未实施目标责任制绩效考核的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_cd25b39cb4e5_60 (e : Evidence) :
    review check_cd25b39cb4e5_60 e = .matched ↔ matched check_cd25b39cb4e5_60 e :=
  matched_iff check_cd25b39cb4e5_60 e
example : tests check_cd25b39cb4e5_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十六条（节选）　被审计单位违反本条例第十三条第二款规定，不执行审计意见书和审计决定的，由审计部门责令改正；
责令事项核对
-/
def check_e77297139ef6_16 : Rule := ⟨"被审计单位违反本条例第十三条第二款规定，不执行审计意见书和审计决定的", "审计部门", "", .unmarked, "改正"⟩
theorem rule_e77297139ef6_16 (e : Evidence) :
    review check_e77297139ef6_16 e = .matched ↔ matched check_e77297139ef6_16 e :=
  matched_iff check_e77297139ef6_16 e
example : tests check_e77297139ef6_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十条（节选）　违反本条例第十二条规定的，由本级人民政府责令限期改正；
限期指令核对
-/
def check_cd97ca87bbe7_40 : Rule := ⟨"违反本条例第十二条规定的", "本级人民政府", "", .deadline, "改正"⟩
theorem rule_cd97ca87bbe7_40 (e : Evidence) :
    review check_cd97ca87bbe7_40 e = .matched ↔ matched check_cd97ca87bbe7_40 e :=
  matched_iff check_cd97ca87bbe7_40 e
example : tests check_cd97ca87bbe7_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第三十六条（节选）　违反本条例第十条第三款规定，食盐定点批发企业从非食盐定点生产企业、非食盐定点批发企业或者个人购进食盐的，由县级以上市场监督管理部门责令改正，
责令事项核对
-/
def check_3dbf31db2e1d_36 : Rule := ⟨"违反本条例第十条第三款规定，食盐定点批发企业从非食盐定点生产企业、非食盐定点批发企业或者个人购进食盐的", "县级以上市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_3dbf31db2e1d_36 (e : Evidence) :
    review check_3dbf31db2e1d_36 e = .matched ↔ matched check_3dbf31db2e1d_36 e :=
  matched_iff check_3dbf31db2e1d_36 e
example : tests check_3dbf31db2e1d_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
