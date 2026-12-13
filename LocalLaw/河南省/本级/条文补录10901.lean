import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第六条（节选）　按照统筹管理、分级负责的原则，建立权责明确、部门协调、管理高效、运行透明的自贸试验区管理体制。
明示办理依据和办理记录
-/
def check_47349151b751_6 : Rule :=
  ⟨"", .standard, "按照统筹管理、分级负责的原则", "建立权责明确、部门协调、管理高效、运行透明的自贸试验区管理体制"⟩
theorem rule_47349151b751_6 (e : Evidence) :
    review check_47349151b751_6 e = .recorded ↔ e.scope check_47349151b751_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47349151b751_6 e = .yes ∧ e.record check_47349151b751_6.action = .yes ∧
      e.follows check_47349151b751_6.basis check_47349151b751_6.action = .yes :=
  recorded_iff check_47349151b751_6 e
example : tests check_47349151b751_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十二条（节选）　根据省人民检察院检察长的建议，决定撤换下级人民检察院检察长、副检察长和检察委员会委员。
所据情况和办理记录
-/
def check_a3d9d05d8c08_32 : Rule :=
  ⟨"", .circumstance, "根据省人民检察院检察长的建议", "决定撤换下级人民检察院检察长、副检察长和检察委员会委员"⟩
theorem rule_a3d9d05d8c08_32 (e : Evidence) :
    review check_a3d9d05d8c08_32 e = .recorded ↔ e.scope check_a3d9d05d8c08_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a3d9d05d8c08_32 e = .yes ∧ e.record check_a3d9d05d8c08_32.action = .yes ∧
      e.follows check_a3d9d05d8c08_32.basis check_a3d9d05d8c08_32.action = .yes :=
  recorded_iff check_a3d9d05d8c08_32 e
example : tests check_a3d9d05d8c08_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十条（节选）　秘书处根据需要设立若干工作机构，在秘书长领导下办理主席团交付的事项和处理会议的日常事务工作。
所据情况和办理记录
-/
def check_f58f26040028_20 : Rule :=
  ⟨"秘书处", .circumstance, "根据需要", "设立若干工作机构，在秘书长领导下办理主席团交付的事项和处理会议的日常事务工作"⟩
theorem rule_f58f26040028_20 (e : Evidence) :
    review check_f58f26040028_20 e = .recorded ↔ e.scope check_f58f26040028_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f58f26040028_20 e = .yes ∧ e.record check_f58f26040028_20.action = .yes ∧
      e.follows check_f58f26040028_20.basis check_f58f26040028_20.action = .yes :=
  recorded_iff check_f58f26040028_20 e
example : tests check_f58f26040028_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第四条（节选）　各级人民政府及其有关部门按照各自职责负责本条例的贯彻实施。
授权范围和办理记录
-/
def check_f0fc8ef0cdff_4 : Rule :=
  ⟨"各级人民政府及其有关部门", .authorization, "按照各自职责", "负责本条例的贯彻实施"⟩
theorem rule_f0fc8ef0cdff_4 (e : Evidence) :
    review check_f0fc8ef0cdff_4 e = .recorded ↔ e.scope check_f0fc8ef0cdff_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f0fc8ef0cdff_4 e = .yes ∧ e.record check_f0fc8ef0cdff_4.action = .yes ∧
      e.follows check_f0fc8ef0cdff_4.basis check_f0fc8ef0cdff_4.action = .yes :=
  recorded_iff check_f0fc8ef0cdff_4 e
example : tests check_f0fc8ef0cdff_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十四条（节选）　变更或者解除集体合同，按照本条例规定的签订集体合同的程序办理。
明示办理依据和办理记录
-/
def check_7badb2e6bccf_24 : Rule :=
  ⟨"变更或者解除集体合同，", .standard, "按照本条例规定的签订集体合同的程序", "办理"⟩
theorem rule_7badb2e6bccf_24 (e : Evidence) :
    review check_7badb2e6bccf_24 e = .recorded ↔ e.scope check_7badb2e6bccf_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7badb2e6bccf_24 e = .yes ∧ e.record check_7badb2e6bccf_24.action = .yes ∧
      e.follows check_7badb2e6bccf_24.basis check_7badb2e6bccf_24.action = .yes :=
  recorded_iff check_7badb2e6bccf_24 e
example : tests check_7badb2e6bccf_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十七条（节选）　按照国家规定或者国家授权本省规定，对小微企业有关税费予以减免。
明示办理依据和办理记录
-/
def check_79443357d75e_27 : Rule :=
  ⟨"", .standard, "按照国家规定或者国家授权本省规定", "对小微企业有关税费予以减免"⟩
theorem rule_79443357d75e_27 (e : Evidence) :
    review check_79443357d75e_27 e = .recorded ↔ e.scope check_79443357d75e_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_79443357d75e_27 e = .yes ∧ e.record check_79443357d75e_27.action = .yes ∧
      e.follows check_79443357d75e_27.basis check_79443357d75e_27.action = .yes :=
  recorded_iff check_79443357d75e_27 e
example : tests check_79443357d75e_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十条（节选）　财政经济委员会根据各代表团和有关专门委员会的审查意见，对发展规划草案进行审查，向人民代表大会主席团提出审查结果报告。
所据情况和办理记录
-/
def check_d8803f276de1_20 : Rule :=
  ⟨"财政经济委员会", .circumstance, "根据各代表团和有关专门委员会的审查意见", "对发展规划草案进行审查，向人民代表大会主席团提出审查结果报告"⟩
theorem rule_d8803f276de1_20 (e : Evidence) :
    review check_d8803f276de1_20 e = .recorded ↔ e.scope check_d8803f276de1_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d8803f276de1_20 e = .yes ∧ e.record check_d8803f276de1_20.action = .yes ∧
      e.follows check_d8803f276de1_20.basis check_d8803f276de1_20.action = .yes :=
  recorded_iff check_d8803f276de1_20 e
example : tests check_d8803f276de1_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十二条（节选）　地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_8f72b9c1c125_82 : Rule :=
  ⟨"地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_8f72b9c1c125_82 (e : Evidence) :
    review check_8f72b9c1c125_82 e = .recorded ↔ e.scope check_8f72b9c1c125_82.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f72b9c1c125_82 e = .yes ∧ e.record check_8f72b9c1c125_82.action = .yes ∧
      e.follows check_8f72b9c1c125_82.basis check_8f72b9c1c125_82.action = .yes :=
  recorded_iff check_8f72b9c1c125_82 e
example : tests check_8f72b9c1c125_82 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十三条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理，并及时予以修改或者废止。
所据情况和办理记录
-/
def check_8f72b9c1c125_93 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理，并及时予以修改或者废止"⟩
theorem rule_8f72b9c1c125_93 (e : Evidence) :
    review check_8f72b9c1c125_93 e = .recorded ↔ e.scope check_8f72b9c1c125_93.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f72b9c1c125_93 e = .yes ∧ e.record check_8f72b9c1c125_93.action = .yes ∧
      e.follows check_8f72b9c1c125_93.basis check_8f72b9c1c125_93.action = .yes :=
  recorded_iff check_8f72b9c1c125_93 e
example : tests check_8f72b9c1c125_93 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十三条（节选）　土地使用权出让审批权限按照国家和省规定的关于国家建设征用划拨土地的审批权限执行。
授权范围和办理记录
-/
def check_169e13b00238_13 : Rule :=
  ⟨"土地使用权出让审批权限", .authorization, "按照国家和省规定的关于国家建设征用划拨土地的审批权限", "执行"⟩
theorem rule_169e13b00238_13 (e : Evidence) :
    review check_169e13b00238_13 e = .recorded ↔ e.scope check_169e13b00238_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_169e13b00238_13 e = .yes ∧ e.record check_169e13b00238_13.action = .yes ∧
      e.follows check_169e13b00238_13.basis check_169e13b00238_13.action = .yes :=
  recorded_iff check_169e13b00238_13 e
example : tests check_169e13b00238_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第六条（节选）　用人单位以本单位应参保职工的缴费工资基数之和为基数，职工以本人上年度月平均缴费工资为基数，按照国家和本省规定的失业保险费的费率和缴费比例共同缴纳失业保险费。
明示办理依据和办理记录
-/
def check_7cb307de9bd4_6 : Rule :=
  ⟨"用人单位以本单位应参保职工的缴费工资基数之和为基数，职工以本人上年度月平均缴费工资为基数，", .standard, "按照国家和本省规定的失业保险费的费率和缴费比例", "共同缴纳失业保险费"⟩
theorem rule_7cb307de9bd4_6 (e : Evidence) :
    review check_7cb307de9bd4_6 e = .recorded ↔ e.scope check_7cb307de9bd4_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7cb307de9bd4_6 e = .yes ∧ e.record check_7cb307de9bd4_6.action = .yes ∧
      e.follows check_7cb307de9bd4_6.basis check_7cb307de9bd4_6.action = .yes :=
  recorded_iff check_7cb307de9bd4_6 e
example : tests check_7cb307de9bd4_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十八条（节选）　在国土空间规划实施以前，继续按照城乡规划和土地利用总体规划执行。
明示办理依据和办理记录
-/
def check_8ac7202f8442_68 : Rule :=
  ⟨"在国土空间规划实施以前，继续", .standard, "按照城乡规划和土地利用总体规划", "执行"⟩
theorem rule_8ac7202f8442_68 (e : Evidence) :
    review check_8ac7202f8442_68 e = .recorded ↔ e.scope check_8ac7202f8442_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ac7202f8442_68 e = .yes ∧ e.record check_8ac7202f8442_68.action = .yes ∧
      e.follows check_8ac7202f8442_68.basis check_8ac7202f8442_68.action = .yes :=
  recorded_iff check_8ac7202f8442_68 e
example : tests check_8ac7202f8442_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十一条（节选）　对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府在公告送达当事人十个工作日内仍达不成协议的，依据征地补偿安置方案、土地现状调查结果等作出征地补偿安置决定，明确补偿、安置的方式和标准，社会保障以及交地期限等内容，并依法组织实施。
明示办理依据和办理记录
-/
def check_c587b7d92cc5_41 : Rule :=
  ⟨"对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府在公告送达当事人十个工作日内仍达不成协议的，", .standard, "依据征地补偿安置方案、土地现状调查结果等作出征地补偿安置决定", "明确补偿、安置的方式和标准，社会保障以及交地期限等内容，并依法组织实施"⟩
theorem rule_c587b7d92cc5_41 (e : Evidence) :
    review check_c587b7d92cc5_41 e = .recorded ↔ e.scope check_c587b7d92cc5_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c587b7d92cc5_41 e = .yes ∧ e.record check_c587b7d92cc5_41.action = .yes ∧
      e.follows check_c587b7d92cc5_41.basis check_c587b7d92cc5_41.action = .yes :=
  recorded_iff check_c587b7d92cc5_41 e
example : tests check_c587b7d92cc5_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第四条（节选）　县级以上人民政府其他有关部门在本级人民政府的领导下，按照各自的职责，负责有关的防洪工作。
授权范围和办理记录
-/
def check_2c856d295ec0_4 : Rule :=
  ⟨"县级以上人民政府其他有关部门在本级人民政府的领导下，", .authorization, "按照各自的职责", "负责有关的防洪工作"⟩
theorem rule_2c856d295ec0_4 (e : Evidence) :
    review check_2c856d295ec0_4 e = .recorded ↔ e.scope check_2c856d295ec0_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2c856d295ec0_4 e = .yes ∧ e.record check_2c856d295ec0_4.action = .yes ∧
      e.follows check_2c856d295ec0_4.basis check_2c856d295ec0_4.action = .yes :=
  recorded_iff check_2c856d295ec0_4 e
example : tests check_2c856d295ec0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十条（节选）　矿产资源的勘查登记管理，按照国务院《矿产资源勘查区块登记管理办法》执行。
明示办理依据和办理记录
-/
def check_82a48a07c49f_10 : Rule :=
  ⟨"矿产资源的勘查登记管理，", .standard, "按照国务院《矿产资源勘查区块登记管理办法》", "执行"⟩
theorem rule_82a48a07c49f_10 (e : Evidence) :
    review check_82a48a07c49f_10 e = .recorded ↔ e.scope check_82a48a07c49f_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_82a48a07c49f_10 e = .yes ∧ e.record check_82a48a07c49f_10.action = .yes ∧
      e.follows check_82a48a07c49f_10.basis check_82a48a07c49f_10.action = .yes :=
  recorded_iff check_82a48a07c49f_10 e
example : tests check_82a48a07c49f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十一条（节选）　省地质矿产主管部门按照规定权限和国务院地质矿产主管部门的授权，负责本省行政区域内的矿产资源勘查登记管理工作。
授权范围和办理记录
-/
def check_82a48a07c49f_11 : Rule :=
  ⟨"省地质矿产主管部门", .authorization, "按照规定权限和国务院地质矿产主管部门的授权", "负责本省行政区域内的矿产资源勘查登记管理工作"⟩
theorem rule_82a48a07c49f_11 (e : Evidence) :
    review check_82a48a07c49f_11 e = .recorded ↔ e.scope check_82a48a07c49f_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_82a48a07c49f_11 e = .yes ∧ e.record check_82a48a07c49f_11.action = .yes ∧
      e.follows check_82a48a07c49f_11.basis check_82a48a07c49f_11.action = .yes :=
  recorded_iff check_82a48a07c49f_11 e
example : tests check_82a48a07c49f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第七条（节选）　各级人民政府发展改革、教育、财政、劳动行政等部门，按照工作职责，加强协作、密切配合，完善支持政策，共同推动产业工人队伍建设改革。
授权范围和办理记录
-/
def check_7ed7c9915be5_7 : Rule :=
  ⟨"各级人民政府发展改革、教育、财政、劳动行政等部门，", .authorization, "按照工作职责", "加强协作、密切配合，完善支持政策，共同推动产业工人队伍建设改革"⟩
theorem rule_7ed7c9915be5_7 (e : Evidence) :
    review check_7ed7c9915be5_7 e = .recorded ↔ e.scope check_7ed7c9915be5_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ed7c9915be5_7 e = .yes ∧ e.record check_7ed7c9915be5_7.action = .yes ∧
      e.follows check_7ed7c9915be5_7.basis check_7ed7c9915be5_7.action = .yes :=
  recorded_iff check_7ed7c9915be5_7 e
example : tests check_7ed7c9915be5_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第四条（节选）　开封城墙的保护范围和建设控制地带按照省人民政府批准的范围执行。
明示办理依据和办理记录
-/
def check_56719b7be624_4 : Rule :=
  ⟨"开封城墙的保护范围和建设控制地带", .standard, "按照省人民政府批准的范围", "执行"⟩
theorem rule_56719b7be624_4 (e : Evidence) :
    review check_56719b7be624_4 e = .recorded ↔ e.scope check_56719b7be624_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_56719b7be624_4 e = .yes ∧ e.record check_56719b7be624_4.action = .yes ∧
      e.follows check_56719b7be624_4.basis check_56719b7be624_4.action = .yes :=
  recorded_iff check_56719b7be624_4 e
example : tests check_56719b7be624_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第一百零二条（节选）　在国土空间规划实施以前，继续按照城乡规划和土地利用总体规划执行。
明示办理依据和办理记录
-/
def check_3a12a0ee0679_102 : Rule :=
  ⟨"在国土空间规划实施以前，继续", .standard, "按照城乡规划和土地利用总体规划", "执行"⟩
theorem rule_3a12a0ee0679_102 (e : Evidence) :
    review check_3a12a0ee0679_102 e = .recorded ↔ e.scope check_3a12a0ee0679_102.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3a12a0ee0679_102 e = .yes ∧ e.record check_3a12a0ee0679_102.action = .yes ∧
      e.follows check_3a12a0ee0679_102.basis check_3a12a0ee0679_102.action = .yes :=
  recorded_iff check_3a12a0ee0679_102 e
example : tests check_3a12a0ee0679_102 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十一条（节选）　机关运行经费按照事权财权相统一的原则进行管理。
明示办理依据和办理记录
-/
def check_adac27b83a11_11 : Rule :=
  ⟨"机关运行经费", .standard, "按照事权财权相统一的原则", "进行管理"⟩
theorem rule_adac27b83a11_11 (e : Evidence) :
    review check_adac27b83a11_11 e = .recorded ↔ e.scope check_adac27b83a11_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_adac27b83a11_11 e = .yes ∧ e.record check_adac27b83a11_11.action = .yes ∧
      e.follows check_adac27b83a11_11.basis check_adac27b83a11_11.action = .yes :=
  recorded_iff check_adac27b83a11_11 e
example : tests check_adac27b83a11_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十条（节选）　县级以上气象主管机构所属气象台站按照职责承担气候资源的探测任务。
授权范围和办理记录
-/
def check_aa763e748043_10 : Rule :=
  ⟨"县级以上气象主管机构所属气象台站", .authorization, "按照职责", "承担气候资源的探测任务"⟩
theorem rule_aa763e748043_10 (e : Evidence) :
    review check_aa763e748043_10 e = .recorded ↔ e.scope check_aa763e748043_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aa763e748043_10 e = .yes ∧ e.record check_aa763e748043_10.action = .yes ∧
      e.follows check_aa763e748043_10.basis check_aa763e748043_10.action = .yes :=
  recorded_iff check_aa763e748043_10 e
example : tests check_aa763e748043_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第五条（节选）　省人民政府水行政主管部门按照国民经济发展总体规划的要求，组织编制全省的水文规划，报省人民政府批准。
明示办理依据和办理记录
-/
def check_458597ad7836_5 : Rule :=
  ⟨"省人民政府水行政主管部门", .standard, "按照国民经济发展总体规划的要求", "组织编制全省的水文规划，报省人民政府批准"⟩
theorem rule_458597ad7836_5 (e : Evidence) :
    review check_458597ad7836_5 e = .recorded ↔ e.scope check_458597ad7836_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_458597ad7836_5 e = .yes ∧ e.record check_458597ad7836_5.action = .yes ∧
      e.follows check_458597ad7836_5.basis check_458597ad7836_5.action = .yes :=
  recorded_iff check_458597ad7836_5 e
example : tests check_458597ad7836_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六条（节选）　村民委员会根据上级人民政府的要求，做好水污染防治工作，保护和改善村水环境。
明示办理依据和办理记录
-/
def check_59572cad7cb7_6 : Rule :=
  ⟨"村民委员会", .standard, "根据上级人民政府的要求", "做好水污染防治工作，保护和改善村水环境"⟩
theorem rule_59572cad7cb7_6 (e : Evidence) :
    review check_59572cad7cb7_6 e = .recorded ↔ e.scope check_59572cad7cb7_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_59572cad7cb7_6 e = .yes ∧ e.record check_59572cad7cb7_6.action = .yes ∧
      e.follows check_59572cad7cb7_6.basis check_59572cad7cb7_6.action = .yes :=
  recorded_iff check_59572cad7cb7_6 e
example : tests check_59572cad7cb7_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五条（节选）　县级以上人民政府工业和信息化、民政、生态环境、住房城乡建设、交通运输、水利、农业农村等有关部门按照职责分工，负责相关测绘工作。
授权范围和办理记录
-/
def check_8d56befcd458_5 : Rule :=
  ⟨"县级以上人民政府工业和信息化、民政、生态环境、住房城乡建设、交通运输、水利、农业农村等有关部门", .authorization, "按照职责分工", "负责相关测绘工作"⟩
theorem rule_8d56befcd458_5 (e : Evidence) :
    review check_8d56befcd458_5 e = .recorded ↔ e.scope check_8d56befcd458_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d56befcd458_5 e = .yes ∧ e.record check_8d56befcd458_5.action = .yes ∧
      e.follows check_8d56befcd458_5.basis check_8d56befcd458_5.action = .yes :=
  recorded_iff check_8d56befcd458_5 e
example : tests check_8d56befcd458_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第六十二条（节选）　在国土空间规划实施以前，本条例涉及的电信规划建设继续按照城乡规划和土地利用总体规划执行。
明示办理依据和办理记录
-/
def check_c2668f00ea28_62 : Rule :=
  ⟨"在国土空间规划实施以前，本条例涉及的电信规划建设继续", .standard, "按照城乡规划和土地利用总体规划", "执行"⟩
theorem rule_c2668f00ea28_62 (e : Evidence) :
    review check_c2668f00ea28_62 e = .recorded ↔ e.scope check_c2668f00ea28_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2668f00ea28_62 e = .yes ∧ e.record check_c2668f00ea28_62.action = .yes ∧
      e.follows check_c2668f00ea28_62.basis check_c2668f00ea28_62.action = .yes :=
  recorded_iff check_c2668f00ea28_62 e
example : tests check_c2668f00ea28_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第七十一条（节选）　按照属地管理、谁主管谁负责的原则，加强对社会治理工作的监督管理。
明示办理依据和办理记录
-/
def check_414b8e932f98_71 : Rule :=
  ⟨"", .standard, "按照属地管理、谁主管谁负责的原则", "加强对社会治理工作的监督管理"⟩
theorem rule_414b8e932f98_71 (e : Evidence) :
    review check_414b8e932f98_71 e = .recorded ↔ e.scope check_414b8e932f98_71.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_414b8e932f98_71 e = .yes ∧ e.record check_414b8e932f98_71.action = .yes ∧
      e.follows check_414b8e932f98_71.basis check_414b8e932f98_71.action = .yes :=
  recorded_iff check_414b8e932f98_71 e
example : tests check_414b8e932f98_71 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十六条（节选）　各级人民政府和有关部门根据本行政区域农业经济和科学技术发展的实际需要，制定和组织实施科学技术攻关计划和农业科学技术成果推广，发展高产、优质、高效的现代化农业，发展科学技术含量高的农村支柱产业。
所据情况和办理记录
-/
def check_5f8c0b41b568_16 : Rule :=
  ⟨"各级人民政府和有关部门", .circumstance, "根据本行政区域农业经济和科学技术发展的实际需要", "制定和组织实施科学技术攻关计划和农业科学技术成果推广，发展高产、优质、高效的现代化农业，发展科学技术含量高的农村支柱产业"⟩
theorem rule_5f8c0b41b568_16 (e : Evidence) :
    review check_5f8c0b41b568_16 e = .recorded ↔ e.scope check_5f8c0b41b568_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5f8c0b41b568_16 e = .yes ∧ e.record check_5f8c0b41b568_16.action = .yes ∧
      e.follows check_5f8c0b41b568_16.basis check_5f8c0b41b568_16.action = .yes :=
  recorded_iff check_5f8c0b41b568_16 e
example : tests check_5f8c0b41b568_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十一条（节选）　县级以上人民政府有关部门根据各自职责和统计任务的需要，设立统计机构或者明确承担统计工作职责的机构，配备相适应的统计人员，在本级人民政府统计机构的指导下负责本部门、本行业的统计工作。
所据情况和办理记录
-/
def check_13b32714f667_11 : Rule :=
  ⟨"县级以上人民政府有关部门", .circumstance, "根据各自职责和统计任务的需要", "设立统计机构或者明确承担统计工作职责的机构，配备相适应的统计人员，在本级人民政府统计机构的指导下负责本部门、本行业的统计工作"⟩
theorem rule_13b32714f667_11 (e : Evidence) :
    review check_13b32714f667_11 e = .recorded ↔ e.scope check_13b32714f667_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_13b32714f667_11 e = .yes ∧ e.record check_13b32714f667_11.action = .yes ∧
      e.follows check_13b32714f667_11.basis check_13b32714f667_11.action = .yes :=
  recorded_iff check_13b32714f667_11 e
example : tests check_13b32714f667_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第五条（节选）　县级以上其他有关部门依照职责分工负责有关的野生植物保护工作。
授权范围和办理记录
-/
def check_172c9066cf00_5 : Rule :=
  ⟨"县级以上其他有关部门", .authorization, "依照职责分工", "负责有关的野生植物保护工作"⟩
theorem rule_172c9066cf00_5 (e : Evidence) :
    review check_172c9066cf00_5 e = .recorded ↔ e.scope check_172c9066cf00_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_172c9066cf00_5 e = .yes ∧ e.record check_172c9066cf00_5.action = .yes ∧
      e.follows check_172c9066cf00_5.basis check_172c9066cf00_5.action = .yes :=
  recorded_iff check_172c9066cf00_5 e
example : tests check_172c9066cf00_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十六条（节选）　省人民政府自然资源主管部门根据省人民政府授权，对市、县级人民政府露天矿山综合治理和生态修复情况进行督察。
授权范围和办理记录
-/
def check_b8bf1e4c36dc_26 : Rule :=
  ⟨"省人民政府自然资源主管部门", .authorization, "根据省人民政府授权", "对市、县级人民政府露天矿山综合治理和生态修复情况进行督察"⟩
theorem rule_b8bf1e4c36dc_26 (e : Evidence) :
    review check_b8bf1e4c36dc_26 e = .recorded ↔ e.scope check_b8bf1e4c36dc_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8bf1e4c36dc_26 e = .yes ∧ e.record check_b8bf1e4c36dc_26.action = .yes ∧
      e.follows check_b8bf1e4c36dc_26.basis check_b8bf1e4c36dc_26.action = .yes :=
  recorded_iff check_b8bf1e4c36dc_26 e
example : tests check_b8bf1e4c36dc_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
