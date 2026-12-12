import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十九条（节选）　对负有直接责任者，由县级以上人事行政部门或其主管部门依法予以行政处分。
依法办理主体核对
-/
def check_60835743f05b_19 : Rule := ⟨"对负有直接责任者，", "县级以上人事行政部门或其主管部门", .assigned, "予以行政处分"⟩
theorem rule_60835743f05b_19 (e : Evidence) :
    review check_60835743f05b_19 e = .confirmed ↔ verified check_60835743f05b_19 e :=
  verified_iff check_60835743f05b_19 e
example : tests check_60835743f05b_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十三条（节选）　在执法检查监督中发现本级人民政府及其部门制定的规章和其他规范性文件与宪法、法律、法规相抵触的，省人大常委会应当依法予以撤销，或者责成有关机关予以纠正。
依法履行事项核对
-/
def check_7567bd1001b7_13 : Rule := ⟨"在执法检查监督中发现本级人民政府及其部门制定的规章和其他规范性文件与宪法、法律、法规相抵触的，", "省人大常委会", .duty, "予以撤销，或者责成有关机关予以纠正"⟩
theorem rule_7567bd1001b7_13 (e : Evidence) :
    review check_7567bd1001b7_13 e = .confirmed ↔ verified check_7567bd1001b7_13 e :=
  verified_iff check_7567bd1001b7_13 e
example : tests check_7567bd1001b7_13 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十四条（节选）　对特别重大的违法案件，省人大常委会可以依法组织特定问题的调查委员会。
依法许可事项核对
-/
def check_7567bd1001b7_14 : Rule := ⟨"对特别重大的违法案件，", "省人大常委会", .permission, "组织特定问题的调查委员会"⟩
theorem rule_7567bd1001b7_14 (e : Evidence) :
    review check_7567bd1001b7_14 e = .confirmed ↔ verified check_7567bd1001b7_14 e :=
  verified_iff check_7567bd1001b7_14 e
example : tests check_7567bd1001b7_14 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第八条（节选）　涉及扣押、追缴、没收物品需要估价的，由省价格主管部门认定的中介机构依法作出鉴证。
依法办理主体核对
-/
def check_888be99381b8_8 : Rule := ⟨"涉及扣押、追缴、没收物品需要估价的，", "省价格主管部门认定的中介机构", .assigned, "作出鉴证"⟩
theorem rule_888be99381b8_8 (e : Evidence) :
    review check_888be99381b8_8 e = .confirmed ↔ verified check_888be99381b8_8 e :=
  verified_iff check_888be99381b8_8 e
example : tests check_888be99381b8_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第五条（节选）　国家机关及其工作人员应当依法履职、守信履约，保护企业和企业经营管理者的合法权益，为构建亲清政商关系和企业发展创造良好环境。
依法履行事项核对
-/
def check_88be323fca16_5 : Rule := ⟨"", "国家机关及其工作人员", .duty, "履职、守信履约，保护企业和企业经营管理者的合法权益，为构建亲清政商关系和企业发展创造良好环境"⟩
theorem rule_88be323fca16_5 (e : Evidence) :
    review check_88be323fca16_5 e = .confirmed ↔ verified check_88be323fca16_5 e :=
  verified_iff check_88be323fca16_5 e
example : tests check_88be323fca16_5 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十条（节选）　接到投诉或者举报的行政管理部门应当依法调查、处理。
依法履行事项核对
-/
def check_88be323fca16_30 : Rule := ⟨"", "接到投诉或者举报的行政管理部门", .duty, "调查、处理"⟩
theorem rule_88be323fca16_30 (e : Evidence) :
    review check_88be323fca16_30 e = .confirmed ↔ verified check_88be323fca16_30 e :=
  verified_iff check_88be323fca16_30 e
example : tests check_88be323fca16_30 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十九条（节选）　在本省工作并与用人单位形成劳动关系的华侨，用人单位应当依法为其办理相应的社会保险手续。
依法履行事项核对
-/
def check_adcfa1acd905_19 : Rule := ⟨"在本省工作并与用人单位形成劳动关系的华侨，", "用人单位", .duty, "为其办理相应的社会保险手续"⟩
theorem rule_adcfa1acd905_19 (e : Evidence) :
    review check_adcfa1acd905_19 e = .confirmed ↔ verified check_adcfa1acd905_19 e :=
  verified_iff check_adcfa1acd905_19 e
example : tests check_adcfa1acd905_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十五条（节选）　因历史文化名城、街区、名镇、名村，传统村落和历史建筑保护需要，影响原住居民生产生活或者导致其权益受损的，县级以上地方人民政府应当依法通过协商，采用征收安置、住房保障、宅基地置换、适当经济补偿等方式予以安排。
依法履行事项核对
-/
def check_87beb5c038b7_25 : Rule := ⟨"因历史文化名城、街区、名镇、名村，传统村落和历史建筑保护需要，影响原住居民生产生活或者导致其权益受损的，", "县级以上地方人民政府", .duty, "通过协商，采用征收安置、住房保障、宅基地置换、适当经济补偿等方式予以安排"⟩
theorem rule_87beb5c038b7_25 (e : Evidence) :
    review check_87beb5c038b7_25 e = .confirmed ↔ verified check_87beb5c038b7_25 e :=
  verified_iff check_87beb5c038b7_25 e
example : tests check_87beb5c038b7_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十二条（节选）　城镇供水单位应当依法取得供水项目所在地设区的市或者县级人民政府城乡供水主管部门颁发的特许经营许可证，并签订特许经营协议。
依法履行事项核对
-/
def check_0188c5294eeb_32 : Rule := ⟨"", "城镇供水单位", .duty, "取得供水项目所在地设区的市或者县级人民政府城乡供水主管部门颁发的特许经营许可证，并签订特许经营协议"⟩
theorem rule_0188c5294eeb_32 (e : Evidence) :
    review check_0188c5294eeb_32 e = .confirmed ↔ verified check_0188c5294eeb_32 e :=
  verified_iff check_0188c5294eeb_32 e
example : tests check_0188c5294eeb_32 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第三十条（节选）　逾期不改正的，由县级以上地方人民政府财政部门建议有关主管部门对负有责任的单位负责人和其他直接责任人员依法给予行政处分。
依法办理主体核对
-/
def check_f07590512103_30 : Rule := ⟨"逾期不改正的，", "县级以上地方人民政府财政部门建议有关主管部门对负有责任的单位负责人和其他直接责任人员", .assigned, "给予行政处分"⟩
theorem rule_f07590512103_30 (e : Evidence) :
    review check_f07590512103_30 e = .confirmed ↔ verified check_f07590512103_30 e :=
  verified_iff check_f07590512103_30 e
example : tests check_f07590512103_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十条（节选）　定居境外的被拆迁人在收到评估报告之日起三十日内拒绝与拆迁人协商、不另行委托评估，也不申请裁决的，拆迁人可以依法申请裁决。
依法许可事项核对
-/
def check_1d876f5b6e0a_20 : Rule := ⟨"定居境外的被拆迁人在收到评估报告之日起三十日内拒绝与拆迁人协商、不另行委托评估，也不申请裁决的，", "拆迁人", .permission, "申请裁决"⟩
theorem rule_1d876f5b6e0a_20 (e : Evidence) :
    review check_1d876f5b6e0a_20 e = .confirmed ↔ verified check_1d876f5b6e0a_20 e :=
  verified_iff check_1d876f5b6e0a_20 e
example : tests check_1d876f5b6e0a_20 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十九条（节选）　施工单位违反本办法第三十条第一款规定的，由有关部门依法处理。
依法办理主体核对
-/
def check_cfc84faa2a5f_79 : Rule := ⟨"施工单位违反本办法第三十条第一款规定的，", "有关部门", .assigned, "处理"⟩
theorem rule_cfc84faa2a5f_79 (e : Evidence) :
    review check_cfc84faa2a5f_79 e = .confirmed ↔ verified check_cfc84faa2a5f_79 e :=
  verified_iff check_cfc84faa2a5f_79 e
example : tests check_cfc84faa2a5f_79 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十四条（节选）　违反《中华人民共和国无线电管理条例》规定的行为，由省无线电管理机构或其派出机构依法予以处罚。
依法办理主体核对
-/
def check_e46d7b36361b_24 : Rule := ⟨"违反《中华人民共和国无线电管理条例》规定的行为，", "省无线电管理机构或其派出机构", .assigned, "予以处罚"⟩
theorem rule_e46d7b36361b_24 (e : Evidence) :
    review check_e46d7b36361b_24 e = .confirmed ↔ verified check_e46d7b36361b_24 e :=
  verified_iff check_e46d7b36361b_24 e
example : tests check_e46d7b36361b_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十八条（节选）　对未列为文物保护单位的，由所在地的县级人民政府依法保护。
依法办理主体核对
-/
def check_3111ea86d4ef_28 : Rule := ⟨"对未列为文物保护单位的，", "所在地的县级人民政府", .assigned, "保护"⟩
theorem rule_3111ea86d4ef_28 (e : Evidence) :
    review check_3111ea86d4ef_28 e = .confirmed ↔ verified check_3111ea86d4ef_28 e :=
  verified_iff check_3111ea86d4ef_28 e
example : tests check_3111ea86d4ef_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第三十四条（节选）　因经济或者其他活动，引起海洋生态环境污染，造成水产养殖者损失的，由有关部门依法处理。
依法办理主体核对
-/
def check_c9b5488f0aca_34 : Rule := ⟨"因经济或者其他活动，引起海洋生态环境污染，造成水产养殖者损失的，", "有关部门", .assigned, "处理"⟩
theorem rule_c9b5488f0aca_34 (e : Evidence) :
    review check_c9b5488f0aca_34 e = .confirmed ↔ verified check_c9b5488f0aca_34 e :=
  verified_iff check_c9b5488f0aca_34 e
example : tests check_c9b5488f0aca_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十四条（节选）　海域使用权终止的，由不动产登记机构依法注销。
依法办理主体核对
-/
def check_5d90097a694d_24 : Rule := ⟨"海域使用权终止的，", "不动产登记机构", .assigned, "注销"⟩
theorem rule_5d90097a694d_24 (e : Evidence) :
    review check_5d90097a694d_24 e = .confirmed ↔ verified check_5d90097a694d_24 e :=
  verified_iff check_5d90097a694d_24 e
example : tests check_5d90097a694d_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十一条（节选）　海域使用金按照海域使用审批权报限，由批准用海的地方人民政府海洋行政主管部门依法代征。
依法办理主体核对
-/
def check_5d90097a694d_31 : Rule := ⟨"海域使用金按照海域使用审批权报限，", "批准用海的地方人民政府海洋行政主管部门", .assigned, "代征"⟩
theorem rule_5d90097a694d_31 (e : Evidence) :
    review check_5d90097a694d_31 e = .confirmed ↔ verified check_5d90097a694d_31 e :=
  verified_iff check_5d90097a694d_31 e
example : tests check_5d90097a694d_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第四十三条（节选）　逾期仍未达到条件的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌。
依法办理主体核对
-/
def check_f61940fa982d_43 : Rule := ⟨"逾期仍未达到条件的，", "发证机关", .assigned, "吊销牲畜屠宰证书，并收回相应标志牌"⟩
theorem rule_f61940fa982d_43 (e : Evidence) :
    review check_f61940fa982d_43 e = .confirmed ↔ verified check_f61940fa982d_43 e :=
  verified_iff check_f61940fa982d_43 e
example : tests check_f61940fa982d_43 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第二十条（节选）　对违反法律、法规的规定造成或者可能造成严重污染、破坏生态等后果，或者有关证据可能灭失、被隐匿的，省、设区的市人民政府生态环境主管部门及其派出机构或者县级以上地方人民政府其他负有生态环境保护监督管理职责的部门可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。
依法许可事项核对
-/
def check_476cf185ee3b_20 : Rule := ⟨"对违反法律、法规的规定造成或者可能造成严重污染、破坏生态等后果，或者有关证据可能灭失、被隐匿的，", "省、设区的市人民政府生态环境主管部门及其派出机构或者县级以上地方人民政府其他负有生态环境保护监督管理职责的部门", .permission, "查封、扣押有关场所、船舶、设施、设备、工具、物品"⟩
theorem rule_476cf185ee3b_20 (e : Evidence) :
    review check_476cf185ee3b_20 e = .confirmed ↔ verified check_476cf185ee3b_20 e :=
  verified_iff check_476cf185ee3b_20 e
example : tests check_476cf185ee3b_20 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十八条（节选）　拒不改正的，由监察部门依法予以处分。
依法办理主体核对
-/
def check_f3d71c1a3787_28 : Rule := ⟨"拒不改正的，", "监察部门", .assigned, "予以处分"⟩
theorem rule_f3d71c1a3787_28 (e : Evidence) :
    review check_f3d71c1a3787_28 e = .confirmed ↔ verified check_f3d71c1a3787_28 e :=
  verified_iff check_f3d71c1a3787_28 e
example : tests check_f3d71c1a3787_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十四条（节选）　取得《出租汽车客运经营资格证》、《出租汽车车辆营运证》、《出租汽车驾驶员从业资格证》后不符合原取得条件的，由原发证机关依法予以撤销。
依法办理主体核对
-/
def check_5a4237eca946_24 : Rule := ⟨"取得《出租汽车客运经营资格证》、《出租汽车车辆营运证》、《出租汽车驾驶员从业资格证》后不符合原取得条件的，", "原发证机关", .assigned, "予以撤销"⟩
theorem rule_5a4237eca946_24 (e : Evidence) :
    review check_5a4237eca946_24 e = .confirmed ↔ verified check_5a4237eca946_24 e :=
  verified_iff check_5a4237eca946_24 e
example : tests check_5a4237eca946_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第六条（节选）　风景名胜区跨行政区域的，由所跨行政区域的共同上一级人民政府依法明确相关管理机构负责风景名胜区的保护、利用和统一管理工作。
依法办理主体核对
-/
def check_73e408255b19_6 : Rule := ⟨"风景名胜区跨行政区域的，", "所跨行政区域的共同上一级人民政府", .assigned, "明确相关管理机构负责风景名胜区的保护、利用和统一管理工作"⟩
theorem rule_73e408255b19_6 (e : Evidence) :
    review check_73e408255b19_6 e = .confirmed ↔ verified check_73e408255b19_6 e :=
  verified_iff check_73e408255b19_6 e
example : tests check_73e408255b19_6 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第十条（节选）　财政、税务、发展改革等部门应当依法对符合条件的用人单位和劳动者按照规定落实相关税费优惠政策。
依法履行事项核对
-/
def check_b5b6bf305be7_10 : Rule := ⟨"", "财政、税务、发展改革等部门", .duty, "对符合条件的用人单位和劳动者按照规定落实相关税费优惠政策"⟩
theorem rule_b5b6bf305be7_10 (e : Evidence) :
    review check_b5b6bf305be7_10 e = .confirmed ↔ verified check_b5b6bf305be7_10 e :=
  verified_iff check_b5b6bf305be7_10 e
example : tests check_b5b6bf305be7_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
