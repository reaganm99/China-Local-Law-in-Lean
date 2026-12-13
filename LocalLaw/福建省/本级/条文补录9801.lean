import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十六条（节选）　交省人民政府办理的代表建议、批评和意见，由省人民政府办公厅确定具体承办单位。
办理事项与权限核对
-/
def check_99fcf72dac5d_16 : Rule :=
  ⟨"交省人民政府办理的代表建议、批评和意见，", "省人民政府办公厅", none, "确定具体承办单位", false⟩
theorem rule_99fcf72dac5d_16 (e : Evidence) :
    review check_99fcf72dac5d_16 e = seen check_99fcf72dac5d_16 ↔
    e.scope check_99fcf72dac5d_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_99fcf72dac5d_16.principal = .yes ∧ e.competent check_99fcf72dac5d_16.principal check_99fcf72dac5d_16.act = .yes ∧
    partnerStatus check_99fcf72dac5d_16 e = .yes ∧ e.recorded check_99fcf72dac5d_16.act = .yes :=
  seen_iff check_99fcf72dac5d_16 e
example : tests check_99fcf72dac5d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十四条（节选）　省人民代表大会每年举行会议时，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，由各代表团进行审议。
办理事项与权限核对
-/
def check_5c39907991c8_34 : Rule :=
  ⟨"省人民代表大会每年举行会议时，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，", "各代表团", none, "进行审议", false⟩
theorem rule_5c39907991c8_34 (e : Evidence) :
    review check_5c39907991c8_34 e = seen check_5c39907991c8_34 ↔
    e.scope check_5c39907991c8_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5c39907991c8_34.principal = .yes ∧ e.competent check_5c39907991c8_34.principal check_5c39907991c8_34.act = .yes ∧
    partnerStatus check_5c39907991c8_34 e = .yes ∧ e.recorded check_5c39907991c8_34.act = .yes :=
  seen_iff check_5c39907991c8_34 e
example : tests check_5c39907991c8_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十条（节选）　工作报告、计划报告和预算报告未获省人民代表大会会议表决通过的，处理办法由主席团研究决定。
办理事项与权限核对
-/
def check_5c39907991c8_40 : Rule :=
  ⟨"工作报告、计划报告和预算报告未获省人民代表大会会议表决通过的，处理办法", "主席团", none, "研究决定", false⟩
theorem rule_5c39907991c8_40 (e : Evidence) :
    review check_5c39907991c8_40 e = seen check_5c39907991c8_40 ↔
    e.scope check_5c39907991c8_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5c39907991c8_40.principal = .yes ∧ e.competent check_5c39907991c8_40.principal check_5c39907991c8_40.act = .yes ∧
    partnerStatus check_5c39907991c8_40 e = .yes ∧ e.recorded check_5c39907991c8_40.act = .yes :=
  seen_iff check_5c39907991c8_40 e
example : tests check_5c39907991c8_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十一条（节选）　人大常委会讨论、决定重大事项，由有关人大专门委员会、常委会有关工作机构根据职责分工办理。
办理事项与权限核对
-/
def check_08c489470381_11 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", "有关人大专门委员会、常委会有关工作机构", none, "根据职责分工办理", false⟩
theorem rule_08c489470381_11 (e : Evidence) :
    review check_08c489470381_11 e = seen check_08c489470381_11 ↔
    e.scope check_08c489470381_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_08c489470381_11.principal = .yes ∧ e.competent check_08c489470381_11.principal check_08c489470381_11.act = .yes ∧
    partnerStatus check_08c489470381_11 e = .yes ∧ e.recorded check_08c489470381_11.act = .yes :=
  seen_iff check_08c489470381_11 e
example : tests check_08c489470381_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第八条（节选）　土地监察成绩显著的单位和个人，由县级以上人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_358088361cfc_8 : Rule :=
  ⟨"土地监察成绩显著的单位和个人，", "县级以上人民政府", none, "给予表彰和奖励", false⟩
theorem rule_358088361cfc_8 (e : Evidence) :
    review check_358088361cfc_8 e = seen check_358088361cfc_8 ↔
    e.scope check_358088361cfc_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_358088361cfc_8.principal = .yes ∧ e.competent check_358088361cfc_8.principal check_358088361cfc_8.act = .yes ∧
    partnerStatus check_358088361cfc_8 e = .yes ∧ e.recorded check_358088361cfc_8.act = .yes :=
  seen_iff check_358088361cfc_8 e
example : tests check_358088361cfc_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十三条（节选）　各类开发区和城市新区的规划管理工作，由城市、县人民政府城乡规划主管部门统一实施。
办理事项与权限核对
-/
def check_8bb9819fece5_23 : Rule :=
  ⟨"各类开发区和城市新区的规划管理工作，", "城市、县人民政府城乡规划主管部门", none, "统一实施", false⟩
theorem rule_8bb9819fece5_23 (e : Evidence) :
    review check_8bb9819fece5_23 e = seen check_8bb9819fece5_23 ↔
    e.scope check_8bb9819fece5_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8bb9819fece5_23.principal = .yes ∧ e.competent check_8bb9819fece5_23.principal check_8bb9819fece5_23.act = .yes ∧
    partnerStatus check_8bb9819fece5_23 e = .yes ∧ e.recorded check_8bb9819fece5_23.act = .yes :=
  seen_iff check_8bb9819fece5_23 e
example : tests check_8bb9819fece5_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十三条（节选）　所需费用由所在地县级人民政府安排。
办理事项与权限核对
-/
def check_66e0ce365311_13 : Rule :=
  ⟨"所需费用", "所在地县级人民政府", none, "安排", false⟩
theorem rule_66e0ce365311_13 (e : Evidence) :
    review check_66e0ce365311_13 e = seen check_66e0ce365311_13 ↔
    e.scope check_66e0ce365311_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_66e0ce365311_13.principal = .yes ∧ e.competent check_66e0ce365311_13.principal check_66e0ce365311_13.act = .yes ∧
    partnerStatus check_66e0ce365311_13 e = .yes ∧ e.recorded check_66e0ce365311_13.act = .yes :=
  seen_iff check_66e0ce365311_13 e
example : tests check_66e0ce365311_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十七条（节选）　具体的认定细则由居民选举委员会在投票选举前制定并公布。
办理事项与权限核对
-/
def check_0e1c11fbaba7_27 : Rule :=
  ⟨"具体的认定细则", "居民", none, "选举委员会在投票选举前制定并公布", false⟩
theorem rule_0e1c11fbaba7_27 (e : Evidence) :
    review check_0e1c11fbaba7_27 e = seen check_0e1c11fbaba7_27 ↔
    e.scope check_0e1c11fbaba7_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e1c11fbaba7_27.principal = .yes ∧ e.competent check_0e1c11fbaba7_27.principal check_0e1c11fbaba7_27.act = .yes ∧
    partnerStatus check_0e1c11fbaba7_27 e = .yes ∧ e.recorded check_0e1c11fbaba7_27.act = .yes :=
  seen_iff check_0e1c11fbaba7_27 e
example : tests check_0e1c11fbaba7_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第三十二条（节选）　《工会劳动法律监督员证》《工会劳动法律监督提示函》《工会劳动法律监督意见书》《工会劳动法律监督建议书》的格式文本，由省总工会统一制订。
办理事项与权限核对
-/
def check_65c6174df4a3_32 : Rule :=
  ⟨"《工会劳动法律监督员证》《工会劳动法律监督提示函》《工会劳动法律监督意见书》《工会劳动法律监督建议书》的格式文本，", "省总工会", none, "统一制订", false⟩
theorem rule_65c6174df4a3_32 (e : Evidence) :
    review check_65c6174df4a3_32 e = seen check_65c6174df4a3_32 ↔
    e.scope check_65c6174df4a3_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_65c6174df4a3_32.principal = .yes ∧ e.competent check_65c6174df4a3_32.principal check_65c6174df4a3_32.act = .yes ∧
    partnerStatus check_65c6174df4a3_32 e = .yes ∧ e.recorded check_65c6174df4a3_32.act = .yes :=
  seen_iff check_65c6174df4a3_32 e
example : tests check_65c6174df4a3_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第六十一条（节选）　连续三次被认定为守信的旅游经营者名单，由省人民政府旅游主管部门向社会公布。
办理事项与权限核对
-/
def check_50df47bf24e8_61 : Rule :=
  ⟨"连续三次被认定为守信的旅游经营者名单，", "省人民政府旅游主管部门", none, "向社会公布", false⟩
theorem rule_50df47bf24e8_61 (e : Evidence) :
    review check_50df47bf24e8_61 e = seen check_50df47bf24e8_61 ↔
    e.scope check_50df47bf24e8_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_50df47bf24e8_61.principal = .yes ∧ e.competent check_50df47bf24e8_61.principal check_50df47bf24e8_61.act = .yes ∧
    partnerStatus check_50df47bf24e8_61 e = .yes ∧ e.recorded check_50df47bf24e8_61.act = .yes :=
  seen_iff check_50df47bf24e8_61 e
example : tests check_50df47bf24e8_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十六条（节选）　具体的认定规则由村民选举委员会在投票选举前确定并公布。
办理事项与权限核对
-/
def check_ef70b5ebcc81_26 : Rule :=
  ⟨"具体的认定规则", "村民", none, "选举委员会在投票选举前确定并公布", false⟩
theorem rule_ef70b5ebcc81_26 (e : Evidence) :
    review check_ef70b5ebcc81_26 e = seen check_ef70b5ebcc81_26 ↔
    e.scope check_ef70b5ebcc81_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ef70b5ebcc81_26.principal = .yes ∧ e.competent check_ef70b5ebcc81_26.principal check_ef70b5ebcc81_26.act = .yes ∧
    partnerStatus check_ef70b5ebcc81_26 e = .yes ∧ e.recorded check_ef70b5ebcc81_26.act = .yes :=
  seen_iff check_ef70b5ebcc81_26 e
example : tests check_ef70b5ebcc81_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十六条（节选）　建设许可证和配套表格由省建设委员会统一印制。
办理事项与权限核对
-/
def check_75a7ddc08d4e_36 : Rule :=
  ⟨"建设许可证和配套表格", "省建设委员会", none, "统一印制", false⟩
theorem rule_75a7ddc08d4e_36 (e : Evidence) :
    review check_75a7ddc08d4e_36 e = seen check_75a7ddc08d4e_36 ↔
    e.scope check_75a7ddc08d4e_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_75a7ddc08d4e_36.principal = .yes ∧ e.competent check_75a7ddc08d4e_36.principal check_75a7ddc08d4e_36.act = .yes ∧
    partnerStatus check_75a7ddc08d4e_36 e = .yes ∧ e.recorded check_75a7ddc08d4e_36.act = .yes :=
  seen_iff check_75a7ddc08d4e_36 e
example : tests check_75a7ddc08d4e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第六十九条（节选）　流域干流、支流具体范围以及流域干流、一级支流沿岸一重山具体范围由省人民政府确定，并向社会公布。
办理事项与权限核对
-/
def check_b68f96ee18c7_69 : Rule :=
  ⟨"流域干流、支流具体范围以及流域干流、一级支流沿岸一重山具体范围", "省人民政府", none, "确定，并向社会公布", false⟩
theorem rule_b68f96ee18c7_69 (e : Evidence) :
    review check_b68f96ee18c7_69 e = seen check_b68f96ee18c7_69 ↔
    e.scope check_b68f96ee18c7_69.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b68f96ee18c7_69.principal = .yes ∧ e.competent check_b68f96ee18c7_69.principal check_b68f96ee18c7_69.act = .yes ∧
    partnerStatus check_b68f96ee18c7_69 e = .yes ∧ e.recorded check_b68f96ee18c7_69.act = .yes :=
  seen_iff check_b68f96ee18c7_69 e
example : tests check_b68f96ee18c7_69 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第十八条（节选）　历史最高洪水位或者设计洪水位由水行政主管部门根据防洪规划确定。
办理事项与权限核对
-/
def check_798fa7fb70fa_18 : Rule :=
  ⟨"历史最高洪水位或者设计洪水位", "水行政主管部门", none, "根据防洪规划确定", false⟩
theorem rule_798fa7fb70fa_18 (e : Evidence) :
    review check_798fa7fb70fa_18 e = seen check_798fa7fb70fa_18 ↔
    e.scope check_798fa7fb70fa_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_798fa7fb70fa_18.principal = .yes ∧ e.competent check_798fa7fb70fa_18.principal check_798fa7fb70fa_18.act = .yes ∧
    partnerStatus check_798fa7fb70fa_18 e = .yes ∧ e.recorded check_798fa7fb70fa_18.act = .yes :=
  seen_iff check_798fa7fb70fa_18 e
example : tests check_798fa7fb70fa_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十二条（节选）　其他项目用海年限，由省人民政府根据用海活动性质确定。
办理事项与权限核对
-/
def check_5d90097a694d_22 : Rule :=
  ⟨"其他项目用海年限，", "省人民政府", none, "根据用海活动性质确定", false⟩
theorem rule_5d90097a694d_22 (e : Evidence) :
    review check_5d90097a694d_22 e = seen check_5d90097a694d_22 ↔
    e.scope check_5d90097a694d_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5d90097a694d_22.principal = .yes ∧ e.competent check_5d90097a694d_22.principal check_5d90097a694d_22.act = .yes ∧
    partnerStatus check_5d90097a694d_22 e = .yes ∧ e.recorded check_5d90097a694d_22.act = .yes :=
  seen_iff check_5d90097a694d_22 e
example : tests check_5d90097a694d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第四十一条（节选）　物业服务合同期满，业主大会选聘新物业服务企业前，业主委员会或者临时物业管理委员会负责组织电梯日常管理、基本保洁、秩序维护等管理和服务，相关费用按照原物业服务合同约定的标准由业主承担。
办理事项与权限核对
-/
def check_52156570acf2_41 : Rule :=
  ⟨"物业服务合同期满，业主大会选聘新物业服务企业前，业主委员会或者临时物业管理委员会负责组织电梯日常管理、基本保洁、秩序维护等管理和服务，相关费用按照原物业服务合同约定的标准", "业主", none, "承担", false⟩
theorem rule_52156570acf2_41 (e : Evidence) :
    review check_52156570acf2_41 e = seen check_52156570acf2_41 ↔
    e.scope check_52156570acf2_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_52156570acf2_41.principal = .yes ∧ e.competent check_52156570acf2_41.principal check_52156570acf2_41.act = .yes ∧
    partnerStatus check_52156570acf2_41 e = .yes ∧ e.recorded check_52156570acf2_41.act = .yes :=
  seen_iff check_52156570acf2_41 e
example : tests check_52156570acf2_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十二条（节选）　渔港内电信线路保护区由电信主管部门商渔业主管部门划定。
办理事项与权限核对
-/
def check_fdf5f53d1ffe_22 : Rule :=
  ⟨"渔港内电信线路保护区", "电信主管部门商渔业主管部门", none, "划定", false⟩
theorem rule_fdf5f53d1ffe_22 (e : Evidence) :
    review check_fdf5f53d1ffe_22 e = seen check_fdf5f53d1ffe_22 ↔
    e.scope check_fdf5f53d1ffe_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fdf5f53d1ffe_22.principal = .yes ∧ e.competent check_fdf5f53d1ffe_22.principal check_fdf5f53d1ffe_22.act = .yes ∧
    partnerStatus check_fdf5f53d1ffe_22 e = .yes ∧ e.recorded check_fdf5f53d1ffe_22.act = .yes :=
  seen_iff check_fdf5f53d1ffe_22 e
example : tests check_fdf5f53d1ffe_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十九条（节选）　重要矿产品由省地质矿产主管部门根据本省的资源条件确定公布。
办理事项与权限核对
-/
def check_db10386e0afb_39 : Rule :=
  ⟨"重要矿产品", "省地质矿产主管部门", none, "根据本省的资源条件确定公布", false⟩
theorem rule_db10386e0afb_39 (e : Evidence) :
    review check_db10386e0afb_39 e = seen check_db10386e0afb_39 ↔
    e.scope check_db10386e0afb_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db10386e0afb_39.principal = .yes ∧ e.competent check_db10386e0afb_39.principal check_db10386e0afb_39.act = .yes ∧
    partnerStatus check_db10386e0afb_39 e = .yes ∧ e.recorded check_db10386e0afb_39.act = .yes :=
  seen_iff check_db10386e0afb_39 e
example : tests check_db10386e0afb_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第三十条（节选）　年综合能源消费总量二千吨以上不满五千吨标准煤的用能单位，由市、县人民政府节能主管部门参照重点用能单位进行管理。
办理事项与权限核对
-/
def check_d3d7983851b4_30 : Rule :=
  ⟨"年综合能源消费总量二千吨以上不满五千吨标准煤的用能单位，", "市、县人民政府节能主管部门参照重点用能单位", none, "进行管理", false⟩
theorem rule_d3d7983851b4_30 (e : Evidence) :
    review check_d3d7983851b4_30 e = seen check_d3d7983851b4_30 ↔
    e.scope check_d3d7983851b4_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d3d7983851b4_30.principal = .yes ∧ e.competent check_d3d7983851b4_30.principal check_d3d7983851b4_30.act = .yes ∧
    partnerStatus check_d3d7983851b4_30 e = .yes ∧ e.recorded check_d3d7983851b4_30.act = .yes :=
  seen_iff check_d3d7983851b4_30 e
example : tests check_d3d7983851b4_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十八条（节选）　乡村违法建筑拆除后当地户籍村民无房居住或者住房困难的，暂缓拆除其用于居住的违法建筑，具体办法由市、县人民政府规定。
办理事项与权限核对
-/
def check_bb9214469b24_18 : Rule :=
  ⟨"乡村违法建筑拆除后当地户籍村民无房居住或者住房困难的，暂缓拆除其用于居住的违法建筑，具体办法", "市、县人民政府", none, "规定", false⟩
theorem rule_bb9214469b24_18 (e : Evidence) :
    review check_bb9214469b24_18 e = seen check_bb9214469b24_18 ↔
    e.scope check_bb9214469b24_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bb9214469b24_18.principal = .yes ∧ e.competent check_bb9214469b24_18.principal check_bb9214469b24_18.act = .yes ∧
    partnerStatus check_bb9214469b24_18 e = .yes ∧ e.recorded check_bb9214469b24_18.act = .yes :=
  seen_iff check_bb9214469b24_18 e
example : tests check_bb9214469b24_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
