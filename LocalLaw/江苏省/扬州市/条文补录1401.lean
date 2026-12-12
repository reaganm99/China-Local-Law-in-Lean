import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十条（节选）　住宅设计应当符合国家、省相关规定以及电梯安全技术规范、标准，
标准规范核对
-/
def check_a3a0b2eb69ac_10 : Rule := ⟨.technical, "住宅设计", "符合", "国家、省相关规定以及电梯安全技术规范、标准", []⟩
theorem rule_a3a0b2eb69ac_10 (e : Evidence) :
    review check_a3a0b2eb69ac_10 e = .unmet ↔ gap check_a3a0b2eb69ac_10 e :=
  gap_iff check_a3a0b2eb69ac_10 e
example : tests check_a3a0b2eb69ac_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十一条（节选）　新建住宅安装电梯应当符合有关国家标准。
标准规范核对
-/
def check_a3a0b2eb69ac_11 : Rule := ⟨.technical, "新建住宅安装电梯", "符合", "有关国家标准", []⟩
theorem rule_a3a0b2eb69ac_11 (e : Evidence) :
    review check_a3a0b2eb69ac_11 e = .unmet ↔ gap check_a3a0b2eb69ac_11 e :=
  gap_iff check_a3a0b2eb69ac_11 e
example : tests check_a3a0b2eb69ac_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十三条（节选）　新建、改建、扩建的公园，绿地面积应当符合公园设计规范，
标准规范核对
-/
def check_8f2a63b7cb35_13 : Rule := ⟨.technical, "新建、改建、扩建的公园，绿地面积", "符合", "公园设计规范", []⟩
theorem rule_8f2a63b7cb35_13 (e : Evidence) :
    review check_8f2a63b7cb35_13 e = .unmet ↔ gap check_8f2a63b7cb35_13 e :=
  gap_iff check_8f2a63b7cb35_13 e
example : tests check_8f2a63b7cb35_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十六条（节选）　公园配套服务设施的设置应当符合设计方案、技术规范和安全标准，
标准规范核对
-/
def check_8f2a63b7cb35_16 : Rule := ⟨.technical, "公园配套服务设施的设置", "符合", "设计方案、技术规范和安全标准", []⟩
theorem rule_8f2a63b7cb35_16 (e : Evidence) :
    review check_8f2a63b7cb35_16 e = .unmet ↔ gap check_8f2a63b7cb35_16 e :=
  gap_iff check_8f2a63b7cb35_16 e
example : tests check_8f2a63b7cb35_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十六条（节选）　在公园内举办大型群众性活动，应当符合国务院《大型群众性活动安全管理条例》的规定。
规定要求核对
-/
def check_8f2a63b7cb35_36 : Rule := ⟨.provisions, "在公园内举办大型群众性活动，", "符合", "国务院《大型群众性活动安全管理条例》的规定", []⟩
theorem rule_8f2a63b7cb35_36 (e : Evidence) :
    review check_8f2a63b7cb35_36 e = .unmet ↔ gap check_8f2a63b7cb35_36 e :=
  gap_iff check_8f2a63b7cb35_36 e
example : tests check_8f2a63b7cb35_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十二条（节选）　停车场设计方案应当符合国家、省停车设施设置标准和设计规范，
标准规范核对
-/
def check_0512061ac914_12 : Rule := ⟨.technical, "停车场设计方案", "符合", "国家、省停车设施设置标准和设计规范", []⟩
theorem rule_0512061ac914_12 (e : Evidence) :
    review check_0512061ac914_12 e = .unmet ↔ gap check_0512061ac914_12 e :=
  gap_iff check_0512061ac914_12 e
example : tests check_0512061ac914_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十三条（节选）　交通运输主管部门整治航道，应当符合防洪安全要求，
规定要求核对
-/
def check_dbd6dfd775c8_23 : Rule := ⟨.provisions, "交通运输主管部门整治航道，", "符合", "防洪安全要求", []⟩
theorem rule_dbd6dfd775c8_23 (e : Evidence) :
    review check_dbd6dfd775c8_23 e = .unmet ↔ gap check_dbd6dfd775c8_23 e :=
  gap_iff check_dbd6dfd775c8_23 e
example : tests check_dbd6dfd775c8_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十四条（节选）　开发利用河道资源，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_dbd6dfd775c8_24 : Rule := ⟨.technical, "开发利用河道资源，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_dbd6dfd775c8_24 (e : Evidence) :
    review check_dbd6dfd775c8_24 e = .unmet ↔ gap check_dbd6dfd775c8_24 e :=
  gap_iff check_dbd6dfd775c8_24 e
example : tests check_dbd6dfd775c8_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十三条（节选）　扬州古城内的电气线路应当符合消防安全要求，
规定要求核对
-/
def check_7479e7864e22_33 : Rule := ⟨.provisions, "扬州古城内的电气线路", "符合", "消防安全要求", []⟩
theorem rule_7479e7864e22_33 (e : Evidence) :
    review check_7479e7864e22_33 e = .unmet ↔ gap check_7479e7864e22_33 e :=
  gap_iff check_7479e7864e22_33 e
example : tests check_7479e7864e22_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十六条（节选）　产品生产者、销售者和有关服务提供者应当执行国家、省、市有关限制过度包装的规定，
规定要求核对
-/
def check_de53272b50a8_16 : Rule := ⟨.provisions, "产品生产者、销售者和有关服务提供者", "执行", "国家、省、市有关限制过度包装的规定", []⟩
theorem rule_de53272b50a8_16 (e : Evidence) :
    review check_de53272b50a8_16 e = .unmet ↔ gap check_de53272b50a8_16 e :=
  gap_iff check_de53272b50a8_16 e
example : tests check_de53272b50a8_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二十一条（节选）　畜禽粪肥还田利用应当符合畜禽粪便无害化处理和还田技术要求，
标准规范核对
-/
def check_71acaa7a4db3_21 : Rule := ⟨.technical, "畜禽粪肥还田利用", "符合", "畜禽粪便无害化处理和还田技术要求", []⟩
theorem rule_71acaa7a4db3_21 (e : Evidence) :
    review check_71acaa7a4db3_21 e = .unmet ↔ gap check_71acaa7a4db3_21 e :=
  gap_iff check_71acaa7a4db3_21 e
example : tests check_71acaa7a4db3_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十二条（节选）　新建、改建、扩建住宅区、居住建筑、公共建筑、道路、公共交通设施等，应当符合无障碍设施工程建设标准，
标准规范核对
-/
def check_cf29c02bb1a5_32 : Rule := ⟨.technical, "新建、改建、扩建住宅区、居住建筑、公共建筑、道路、公共交通设施等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_cf29c02bb1a5_32 (e : Evidence) :
    review check_cf29c02bb1a5_32 e = .unmet ↔ gap check_cf29c02bb1a5_32 e :=
  gap_iff check_cf29c02bb1a5_32 e
example : tests check_cf29c02bb1a5_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十四条（节选）　风景名胜区内任何单位和个人，其生产、生活和服务性设备以及进入风景名胜区的交通工具向大气排放污染物的，应当符合国家和省规定的排放标准。
标准规范核对
-/
def check_d20a6d265fb1_24 : Rule := ⟨.technical, "风景名胜区内任何单位和个人，其生产、生活和服务性设备以及进入风景名胜区的交通工具向大气排放污染物的，", "符合", "国家和省规定的排放标准", []⟩
theorem rule_d20a6d265fb1_24 (e : Evidence) :
    review check_d20a6d265fb1_24 e = .unmet ↔ gap check_d20a6d265fb1_24 e :=
  gap_iff check_d20a6d265fb1_24 e
example : tests check_d20a6d265fb1_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十七条（节选）　从事低空飞行、无人驾驶活动的单位和个人应当遵守国家有关规定，
规定要求核对
-/
def check_d20a6d265fb1_37 : Rule := ⟨.provisions, "从事低空飞行、无人驾驶活动的单位和个人", "遵守", "国家有关规定", []⟩
theorem rule_d20a6d265fb1_37 (e : Evidence) :
    review check_d20a6d265fb1_37 e = .unmet ↔ gap check_d20a6d265fb1_37 e :=
  gap_iff check_d20a6d265fb1_37 e
example : tests check_d20a6d265fb1_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
