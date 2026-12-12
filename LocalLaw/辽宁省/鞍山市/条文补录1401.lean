import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十八条（节选）　架设、铺设铁路信号和通信线路、杆塔、管道等设施应当符合国家标准、行业标准和铁路安全防护要求。
规定要求核对
-/
def check_cb0a7a86f671_18 : Rule := ⟨.provisions, "架设、铺设铁路信号和通信线路、杆塔、管道等设施", "符合", "国家标准、行业标准和铁路安全防护要求", []⟩
theorem rule_cb0a7a86f671_18 (e : Evidence) :
    review check_cb0a7a86f671_18 e = .unmet ↔ gap check_cb0a7a86f671_18 e :=
  gap_iff check_cb0a7a86f671_18 e
example : tests check_cb0a7a86f671_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第九条（节选）　控制性详细规划的编制应当符合城市、镇总体规划和乡规划的要求，
规划方案核对
-/
def check_57c46b0142f8_9 : Rule := ⟨.planning, "控制性详细规划的编制", "符合", "城市、镇总体规划和乡规划的要求", []⟩
theorem rule_57c46b0142f8_9 (e : Evidence) :
    review check_57c46b0142f8_9 e = .unmet ↔ gap check_57c46b0142f8_9 e :=
  gap_iff check_57c46b0142f8_9 e
example : tests check_57c46b0142f8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十条（节选）　沿用地界线布置的建筑物、构筑物退让地界的距离，应当符合消防、防空、抗震、防洪、卫生等法律、法规的规定以及国家有关标准和技术规范，
标准规范核对
-/
def check_57c46b0142f8_20 : Rule := ⟨.technical, "沿用地界线布置的建筑物、构筑物退让地界的距离，", "符合", "消防、防空、抗震、防洪、卫生等法律、法规的规定以及国家有关标准和技术规范", []⟩
theorem rule_57c46b0142f8_20 (e : Evidence) :
    review check_57c46b0142f8_20 e = .unmet ↔ gap check_57c46b0142f8_20 e :=
  gap_iff check_57c46b0142f8_20 e
example : tests check_57c46b0142f8_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十二条（节选）　开发和利用地下空间的建设项目，应当符合地下空间开发和利用专项规划、控制性详细规划和建设地块规划条件（图则）的要求，
规定要求核对
-/
def check_57c46b0142f8_22 : Rule := ⟨.provisions, "开发和利用地下空间的建设项目，", "符合", "地下空间开发和利用专项规划、控制性详细规划和建设地块规划条件（图则）的要求", []⟩
theorem rule_57c46b0142f8_22 (e : Evidence) :
    review check_57c46b0142f8_22 e = .unmet ↔ gap check_57c46b0142f8_22 e :=
  gap_iff check_57c46b0142f8_22 e
example : tests check_57c46b0142f8_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十六条（节选）　鞍钢中心厂区及其矿山集中生产区的规划应当符合鞍山市城市总体规划、控制性详细规划和土地利用总体规划，
规划方案核对
-/
def check_57c46b0142f8_26 : Rule := ⟨.planning, "鞍钢中心厂区及其矿山集中生产区的规划", "符合", "鞍山市城市总体规划、控制性详细规划和土地利用总体规划", []⟩
theorem rule_57c46b0142f8_26 (e : Evidence) :
    review check_57c46b0142f8_26 e = .unmet ↔ gap check_57c46b0142f8_26 e :=
  gap_iff check_57c46b0142f8_26 e
example : tests check_57c46b0142f8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第三条（节选）　供热应当遵循统一规划、属地管理、公众利益优先、保障安全和质量、规范服务和管理、集约高效和绿色低碳发展的原则。
并列原则核对
-/
def check_320040013689_3 : Rule := ⟨.principles, "供热", "遵循", "统一规划", ["属地管理", "公众利益优先", "保障安全和质量", "规范服务和管理", "集约高效和绿色低碳发展"]⟩
theorem rule_320040013689_3 (e : Evidence) :
    review check_320040013689_3 e = .unmet ↔ gap check_320040013689_3 e :=
  gap_iff check_320040013689_3 e
example : tests check_320040013689_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三条（节选）　房产权利人应当遵守法律、行政法规和规章，
规定要求核对
-/
def check_0b7d940cc60a_3 : Rule := ⟨.provisions, "房产权利人", "遵守", "法律、行政法规和规章", []⟩
theorem rule_0b7d940cc60a_3 (e : Evidence) :
    review check_0b7d940cc60a_3 e = .unmet ↔ gap check_0b7d940cc60a_3 e :=
  gap_iff check_0b7d940cc60a_3 e
example : tests check_0b7d940cc60a_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第六条（节选）　本市城镇燃气管理工作应当坚持统筹规划、配套建设、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_8474f0cee302_6 : Rule := ⟨.principles, "本市城镇燃气管理工作", "坚持", "统筹规划", ["配套建设", "保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_8474f0cee302_6 (e : Evidence) :
    review check_8474f0cee302_6 e = .unmet ↔ gap check_8474f0cee302_6 e :=
  gap_iff check_8474f0cee302_6 e
example : tests check_8474f0cee302_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十二条（节选）　燃气设施建设工程应当符合燃气发展规划和安全生产的有关规定，
规定要求核对
-/
def check_8474f0cee302_12 : Rule := ⟨.provisions, "燃气设施建设工程", "符合", "燃气发展规划和安全生产的有关规定", []⟩
theorem rule_8474f0cee302_12 (e : Evidence) :
    review check_8474f0cee302_12 e = .unmet ↔ gap check_8474f0cee302_12 e :=
  gap_iff check_8474f0cee302_12 e
example : tests check_8474f0cee302_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第九条（节选）　新建产生大气污染物的工业项目，应当符合大气污染物排放标准，
标准规范核对
-/
def check_61235a447140_9 : Rule := ⟨.technical, "新建产生大气污染物的工业项目，", "符合", "大气污染物排放标准", []⟩
theorem rule_61235a447140_9 (e : Evidence) :
    review check_61235a447140_9 e = .unmet ↔ gap check_61235a447140_9 e :=
  gap_iff check_61235a447140_9 e
example : tests check_61235a447140_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十九条（节选）　生产、进口、销售的车用燃油、燃气应当符合国家标准。
标准规范核对
-/
def check_61235a447140_29 : Rule := ⟨.technical, "生产、进口、销售的车用燃油、燃气", "符合", "国家标准", []⟩
theorem rule_61235a447140_29 (e : Evidence) :
    review check_61235a447140_29 e = .unmet ↔ gap check_61235a447140_29 e :=
  gap_iff check_61235a447140_29 e
example : tests check_61235a447140_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第三条（节选）　本市物业管理应当遵循党委领导、政府主导、业主自治、专业服务、属地管理、协商共建的原则。
并列原则核对
-/
def check_88c5a80c8c16_3 : Rule := ⟨.principles, "本市物业管理", "遵循", "党委领导", ["政府主导", "业主自治", "专业服务", "属地管理", "协商共建"]⟩
theorem rule_88c5a80c8c16_3 (e : Evidence) :
    review check_88c5a80c8c16_3 e = .unmet ↔ gap check_88c5a80c8c16_3 e :=
  gap_iff check_88c5a80c8c16_3 e
example : tests check_88c5a80c8c16_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第三条（节选）　勘查、开采矿产资源，应当遵守有关土地管理、安全生产、水土保持和环境保护等法律、法规的规定，
规定要求核对
-/
def check_4e0bb8463de4_3 : Rule := ⟨.provisions, "勘查、开采矿产资源，", "遵守", "有关土地管理、安全生产、水土保持和环境保护等法律、法规的规定", []⟩
theorem rule_4e0bb8463de4_3 (e : Evidence) :
    review check_4e0bb8463de4_3 e = .unmet ↔ gap check_4e0bb8463de4_3 e :=
  gap_iff check_4e0bb8463de4_3 e
example : tests check_4e0bb8463de4_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十一条（节选）　矿山地质环境治理恢复规划应当符合国土空间规划和矿产资源总体规划，
规划方案核对
-/
def check_cab53316512f_11 : Rule := ⟨.planning, "矿山地质环境治理恢复规划", "符合", "国土空间规划和矿产资源总体规划", []⟩
theorem rule_cab53316512f_11 (e : Evidence) :
    review check_cab53316512f_11 e = .unmet ↔ gap check_cab53316512f_11 e :=
  gap_iff check_cab53316512f_11 e
example : tests check_cab53316512f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二十条（节选）　经管委会同意在风景区内从事观光游览的车辆及进入风景区的其他车辆，必须执行管委会关于风景区车辆管理的规定。
规定要求核对
-/
def check_f9b6e26766b2_20 : Rule := ⟨.provisions, "经管委会同意在风景区内从事观光游览的车辆及进入风景区的其他车辆，", "执行", "管委会关于风景区车辆管理的规定", []⟩
theorem rule_f9b6e26766b2_20 (e : Evidence) :
    review check_f9b6e26766b2_20 e = .unmet ↔ gap check_f9b6e26766b2_20 e :=
  gap_iff check_f9b6e26766b2_20 e
example : tests check_f9b6e26766b2_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
