import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十八条（节选）　历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段的保护责任人应当落实保护规划要求，
同一记录办理事项核对
-/
def check_9c6f3c48c5e0_28 : Rule :=
  ⟨"历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段的保护责任人应当", false, .actImplement, "保护规划要求"⟩
theorem rule_9c6f3c48c5e0_28 (e : Evidence) :
    review check_9c6f3c48c5e0_28 e = .matched ↔ backed check_9c6f3c48c5e0_28 e :=
  matched_iff check_9c6f3c48c5e0_28 e
example : tests check_9c6f3c48c5e0_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十六条（节选）　区人民政府、江北新区管理机构应当建立健全日常巡查管理机制，
同一记录办理事项核对
-/
def check_9c6f3c48c5e0_36 : Rule :=
  ⟨"区人民政府、江北新区管理机构应当", false, .actBuildAndImprove, "日常巡查管理机制"⟩
theorem rule_9c6f3c48c5e0_36 (e : Evidence) :
    review check_9c6f3c48c5e0_36 e = .matched ↔ backed check_9c6f3c48c5e0_36 e :=
  matched_iff check_9c6f3c48c5e0_36 e
example : tests check_9c6f3c48c5e0_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十七条（节选）　对评估发现的问题，区人民政府、江北新区管理机构应当组织有关部门和单位及时制定整改措施，
同一记录办理事项核对
-/
def check_9c6f3c48c5e0_37 : Rule :=
  ⟨"对评估发现的问题，区人民政府、江北新区管理机构应当", false, .actOrganize, "有关部门和单位及时制定整改措施"⟩
theorem rule_9c6f3c48c5e0_37 (e : Evidence) :
    review check_9c6f3c48c5e0_37 e = .matched ↔ backed check_9c6f3c48c5e0_37 e :=
  matched_iff check_9c6f3c48c5e0_37 e
example : tests check_9c6f3c48c5e0_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十四条（节选）　市、区人民政府和江北新区管理机构应当建立以居民为主体的保护利用实施机制，
同一记录办理事项核对
-/
def check_9c6f3c48c5e0_44 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当", false, .actBuild, "以居民为主体的保护利用实施机制"⟩
theorem rule_9c6f3c48c5e0_44 (e : Evidence) :
    review check_9c6f3c48c5e0_44 e = .matched ↔ backed check_9c6f3c48c5e0_44 e :=
  matched_iff check_9c6f3c48c5e0_44 e
example : tests check_9c6f3c48c5e0_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十八条（节选）　市、区人民政府和江北新区管理机构应当组织实施历史文化传承利用项目，
同一记录办理事项核对
-/
def check_9c6f3c48c5e0_48 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当", false, .actOrganizeExecution, "历史文化传承利用项目"⟩
theorem rule_9c6f3c48c5e0_48 (e : Evidence) :
    review check_9c6f3c48c5e0_48 e = .matched ↔ backed check_9c6f3c48c5e0_48 e :=
  matched_iff check_9c6f3c48c5e0_48 e
example : tests check_9c6f3c48c5e0_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第六条（节选）　风景区资源的保护和利用，必须制定规划。
同一记录办理事项核对
-/
def check_df2e58e35d50_6 : Rule :=
  ⟨"风景区资源的保护和利用，必须", false, .actMake, "规划"⟩
theorem rule_df2e58e35d50_6 (e : Evidence) :
    review check_df2e58e35d50_6 e = .matched ↔ backed check_df2e58e35d50_6 e :=
  matched_iff check_df2e58e35d50_6 e
example : tests check_df2e58e35d50_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十七条（节选）　常务委员会举行会议时，应当听取市人民政府关于决算草案的报告、审计工作报告和财经委员会关于决算草案的审查报告，
同一记录办理事项核对
-/
def check_553514854e2c_27 : Rule :=
  ⟨"常务委员会举行会议时，应当", false, .actHear, "市人民政府关于决算草案的报告、审计工作报告和财经委员会关于决算草案的审查报告"⟩
theorem rule_553514854e2c_27 (e : Evidence) :
    review check_553514854e2c_27 e = .matched ↔ backed check_553514854e2c_27 e :=
  matched_iff check_553514854e2c_27 e
example : tests check_553514854e2c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十九条（节选）　财政经济委员会进行初步审查时，应当邀请有关的代表、专门委员会、常务委员会工作机构参加，
同一记录办理事项核对
-/
def check_7790d977aa8b_39 : Rule :=
  ⟨"财政经济委员会进行初步审查时，应当", false, .actInvite, "有关的代表、专门委员会、常务委员会工作机构参加"⟩
theorem rule_7790d977aa8b_39 (e : Evidence) :
    review check_7790d977aa8b_39 e = .matched ↔ backed check_7790d977aa8b_39 e :=
  matched_iff check_7790d977aa8b_39 e
example : tests check_7790d977aa8b_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十五条（节选）　前期物业管理阶段，建设单位应当监督物业服务企业履行前期物业服务合同。
同一记录办理事项核对
-/
def check_0d36b2fd5de1_35 : Rule :=
  ⟨"前期物业管理阶段，建设单位应当", false, .actOversee, "物业服务企业履行前期物业服务合同"⟩
theorem rule_0d36b2fd5de1_35 (e : Evidence) :
    review check_0d36b2fd5de1_35 e = .matched ↔ backed check_0d36b2fd5de1_35 e :=
  matched_iff check_0d36b2fd5de1_35 e
example : tests check_0d36b2fd5de1_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第九条（节选）　企业应当建立技术创新机制，
同一记录办理事项核对
-/
def check_69fd8b4c0f87_9 : Rule :=
  ⟨"企业应当", false, .actBuild, "技术创新机制"⟩
theorem rule_69fd8b4c0f87_9 (e : Evidence) :
    review check_69fd8b4c0f87_9 e = .matched ↔ backed check_69fd8b4c0f87_9 e :=
  matched_iff check_69fd8b4c0f87_9 e
example : tests check_69fd8b4c0f87_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第六条（节选）　老年人的子女以及其他依法负有赡养、扶养义务的人员，应当履行经济供养、生活照料、健康关心和精神慰藉等义务，
同一记录办理事项核对
-/
def check_bec7f38206cb_6 : Rule :=
  ⟨"老年人的子女以及其他依法负有赡养、扶养义务的人员，应当", false, .actFulfill, "经济供养、生活照料、健康关心和精神慰藉等义务"⟩
theorem rule_bec7f38206cb_6 (e : Evidence) :
    review check_bec7f38206cb_6 e = .matched ↔ backed check_bec7f38206cb_6 e :=
  matched_iff check_bec7f38206cb_6 e
example : tests check_bec7f38206cb_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第八条（节选）　农村公路规划应当遵循方便人民群众生产生活、有利于保护农业生态环境的原则编制，
同一记录办理事项核对
-/
def check_a7603b28a18e_8 : Rule :=
  ⟨"农村公路规划应当", false, .actFollow, "方便人民群众生产生活、有利于保护农业生态环境的原则编制"⟩
theorem rule_a7603b28a18e_8 (e : Evidence) :
    review check_a7603b28a18e_8 e = .matched ↔ backed check_a7603b28a18e_8 e :=
  matched_iff check_a7603b28a18e_8 e
example : tests check_a7603b28a18e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第三条（节选）　农田水利事业是基础性公益事业，应当遵循政府主导、部门协作、农民参与、社会支持的方针，
同一记录办理事项核对
-/
def check_48671c1c494c_3 : Rule :=
  ⟨"农田水利事业是基础性公益事业，应当", false, .actFollow, "政府主导、部门协作、农民参与、社会支持的方针"⟩
theorem rule_48671c1c494c_3 (e : Evidence) :
    review check_48671c1c494c_3 e = .matched ↔ backed check_48671c1c494c_3 e :=
  matched_iff check_48671c1c494c_3 e
example : tests check_48671c1c494c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十八条（节选）　常务委员会应当建立科学民主立法工作机制，
同一记录办理事项核对
-/
def check_6e31a4b6b7a9_68 : Rule :=
  ⟨"常务委员会应当", false, .actBuild, "科学民主立法工作机制"⟩
theorem rule_6e31a4b6b7a9_68 (e : Evidence) :
    review check_6e31a4b6b7a9_68 e = .matched ↔ backed check_6e31a4b6b7a9_68 e :=
  matched_iff check_6e31a4b6b7a9_68 e
example : tests check_6e31a4b6b7a9_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第八条（节选）　国土空间规划应当落实国家和区域发展战略，
同一记录办理事项核对
-/
def check_569a40208a01_8 : Rule :=
  ⟨"国土空间规划应当", false, .actImplement, "国家和区域发展战略"⟩
theorem rule_569a40208a01_8 (e : Evidence) :
    review check_569a40208a01_8 e = .matched ↔ backed check_569a40208a01_8 e :=
  matched_iff check_569a40208a01_8 e
example : tests check_569a40208a01_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十五条（节选）　本市行政区域内高等院校应当组织学生前往侵华日军南京大屠杀遇难同胞纪念馆，
同一记录办理事项核对
-/
def check_b818cb4a569f_35 : Rule :=
  ⟨"本市行政区域内高等院校应当", false, .actOrganize, "学生前往侵华日军南京大屠杀遇难同胞纪念馆"⟩
theorem rule_b818cb4a569f_35 (e : Evidence) :
    review check_b818cb4a569f_35 e = .matched ↔ backed check_b818cb4a569f_35 e :=
  matched_iff check_b818cb4a569f_35 e
example : tests check_b818cb4a569f_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第四条（节选）　城市治理应当遵循依法行政、服务优先、公众参与、共同治理、柔性管理、最小损害的原则，
同一记录办理事项核对
-/
def check_d8a6dd6de064_4 : Rule :=
  ⟨"城市治理应当", false, .actFollow, "依法行政、服务优先、公众参与、共同治理、柔性管理、最小损害的原则"⟩
theorem rule_d8a6dd6de064_4 (e : Evidence) :
    review check_d8a6dd6de064_4 e = .matched ↔ backed check_d8a6dd6de064_4 e :=
  matched_iff check_d8a6dd6de064_4 e
example : tests check_d8a6dd6de064_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、诚信、平等的原则。
同一记录办理事项核对
-/
def check_da3237635d9a_4 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、诚信、平等的原则"⟩
theorem rule_da3237635d9a_4 (e : Evidence) :
    review check_da3237635d9a_4 e = .matched ↔ backed check_da3237635d9a_4 e :=
  matched_iff check_da3237635d9a_4 e
example : tests check_da3237635d9a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十六条（节选）　新闻媒体应当开展志愿服务的公益性宣传。
同一记录办理事项核对
-/
def check_da3237635d9a_26 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "志愿服务的公益性宣传"⟩
theorem rule_da3237635d9a_26 (e : Evidence) :
    review check_da3237635d9a_26 e = .matched ↔ backed check_da3237635d9a_26 e :=
  matched_iff check_da3237635d9a_26 e
example : tests check_da3237635d9a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四十条（节选）　电力、通信、交通运输等行政主管部门和单位应当配合排水行政主管部门做好排水设施安全运行的保障工作，
同一记录办理事项核对
-/
def check_6c0d80ebec7c_40 : Rule :=
  ⟨"电力、通信、交通运输等行政主管部门和单位应当", false, .actAssist, "排水行政主管部门做好排水设施安全运行的保障工作"⟩
theorem rule_6c0d80ebec7c_40 (e : Evidence) :
    review check_6c0d80ebec7c_40 e = .matched ↔ backed check_6c0d80ebec7c_40 e :=
  matched_iff check_6c0d80ebec7c_40 e
example : tests check_6c0d80ebec7c_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十三条（节选）　督学应当遵守教育督导的有关规定，
同一记录办理事项核对
-/
def check_b2eec7f81bf0_13 : Rule :=
  ⟨"督学应当", false, .actObserve, "教育督导的有关规定"⟩
theorem rule_b2eec7f81bf0_13 (e : Evidence) :
    review check_b2eec7f81bf0_13 e = .matched ↔ backed check_b2eec7f81bf0_13 e :=
  matched_iff check_b2eec7f81bf0_13 e
example : tests check_b2eec7f81bf0_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当完善公共服务设施，
同一记录办理事项核对
-/
def check_df0d94c62513_40 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门应当", false, .actImprove, "公共服务设施"⟩
theorem rule_df0d94c62513_40 (e : Evidence) :
    review check_df0d94c62513_40 e = .matched ↔ backed check_df0d94c62513_40 e :=
  matched_iff check_df0d94c62513_40 e
example : tests check_df0d94c62513_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三条（节选）　本市旅游业发展应当遵循社会效益、经济效益和生态效益相统一，
同一记录办理事项核对
-/
def check_f4392cc579cb_3 : Rule :=
  ⟨"本市旅游业发展应当", false, .actFollow, "社会效益、经济效益和生态效益相统一"⟩
theorem rule_f4392cc579cb_3 (e : Evidence) :
    review check_f4392cc579cb_3 e = .matched ↔ backed check_f4392cc579cb_3 e :=
  matched_iff check_f4392cc579cb_3 e
example : tests check_f4392cc579cb_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十条（节选）　人民法院在审理离婚及其他涉及未成年人利益的民事案件中，应当采取适当方式听取有表达能力的未成年人陈述。
同一记录办理事项核对
-/
def check_5e2eff7eb2ce_40 : Rule :=
  ⟨"人民法院在审理离婚及其他涉及未成年人利益的民事案件中，应当", false, .actTake, "适当方式听取有表达能力的未成年人陈述"⟩
theorem rule_5e2eff7eb2ce_40 (e : Evidence) :
    review check_5e2eff7eb2ce_40 e = .matched ↔ backed check_5e2eff7eb2ce_40 e :=
  matched_iff check_5e2eff7eb2ce_40 e
example : tests check_5e2eff7eb2ce_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五十一条（节选）　实施侵害行为的监护人应当接受心理辅导，
同一记录办理事项核对
-/
def check_5e2eff7eb2ce_51 : Rule :=
  ⟨"实施侵害行为的监护人应当", false, .actUndergo, "心理辅导"⟩
theorem rule_5e2eff7eb2ce_51 (e : Evidence) :
    review check_5e2eff7eb2ce_51 e = .matched ↔ backed check_5e2eff7eb2ce_51 e :=
  matched_iff check_5e2eff7eb2ce_51 e
example : tests check_5e2eff7eb2ce_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第六条（节选）　各级各类档案馆应当接受同级档案行政管理部门的业务指导和监督，
同一记录办理事项核对
-/
def check_9e9aaedc9ae2_6 : Rule :=
  ⟨"各级各类档案馆应当", false, .actUndergo, "同级档案行政管理部门的业务指导和监督"⟩
theorem rule_9e9aaedc9ae2_6 (e : Evidence) :
    review check_9e9aaedc9ae2_6 e = .matched ↔ backed check_9e9aaedc9ae2_6 e :=
  matched_iff check_9e9aaedc9ae2_6 e
example : tests check_9e9aaedc9ae2_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十八条（节选）　教育行政主管部门和残疾人联合会应当完善扶残助学制度，
同一记录办理事项核对
-/
def check_b6dd69a2af10_18 : Rule :=
  ⟨"教育行政主管部门和残疾人联合会应当", false, .actImprove, "扶残助学制度"⟩
theorem rule_b6dd69a2af10_18 (e : Evidence) :
    review check_b6dd69a2af10_18 e = .matched ↔ backed check_b6dd69a2af10_18 e :=
  matched_iff check_b6dd69a2af10_18 e
example : tests check_b6dd69a2af10_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十七条（节选）　体育、人力资源和社会保障、教育、财政等行政主管部门和残疾人联合会应当完善残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施。
同一记录办理事项核对
-/
def check_b6dd69a2af10_37 : Rule :=
  ⟨"体育、人力资源和社会保障、教育、财政等行政主管部门和残疾人联合会应当", false, .actImprove, "残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施"⟩
theorem rule_b6dd69a2af10_37 (e : Evidence) :
    review check_b6dd69a2af10_37 e = .matched ↔ backed check_b6dd69a2af10_37 e :=
  matched_iff check_b6dd69a2af10_37 e
example : tests check_b6dd69a2af10_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十九条（节选）　水库集水区域内的城镇、旅游度假区、宾馆、饭店、房地产开发、居民小区以及其他设施排放的生活污水，应当处理达标后排放。
同一记录办理事项核对
-/
def check_92795730f937_29 : Rule :=
  ⟨"水库集水区域内的城镇、旅游度假区、宾馆、饭店、房地产开发、居民小区以及其他设施排放的生活污水，应当", false, .actHandle, "达标后排放"⟩
theorem rule_92795730f937_29 (e : Evidence) :
    review check_92795730f937_29 e = .matched ↔ backed check_92795730f937_29 e :=
  matched_iff check_92795730f937_29 e
example : tests check_92795730f937_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四十条（节选）　对仍然发挥珍稀、濒危野生动植物栖息地功能的小微湿地，应当采取生态保育措施，
同一记录办理事项核对
-/
def check_917950f65257_40 : Rule :=
  ⟨"对仍然发挥珍稀、濒危野生动植物栖息地功能的小微湿地，应当", false, .actTake, "生态保育措施"⟩
theorem rule_917950f65257_40 (e : Evidence) :
    review check_917950f65257_40 e = .matched ↔ backed check_917950f65257_40 e :=
  matched_iff check_917950f65257_40 e
example : tests check_917950f65257_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十四条（节选）　新安装的乘客电梯，建设单位应当配备电梯自动救援操作装置。
同一记录办理事项核对
-/
def check_f55a0c3ff2b0_14 : Rule :=
  ⟨"新安装的乘客电梯，建设单位应当", false, .actEquip, "电梯自动救援操作装置"⟩
theorem rule_f55a0c3ff2b0_14 (e : Evidence) :
    review check_f55a0c3ff2b0_14 e = .matched ↔ backed check_f55a0c3ff2b0_14 e :=
  matched_iff check_f55a0c3ff2b0_14 e
example : tests check_f55a0c3ff2b0_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第八条（节选）　归集、采集、披露、使用社会信用信息，提供信用产品，应当遵循合法、客观、准确、必要的要求，
同一记录办理事项核对
-/
def check_515e0fb155dc_8 : Rule :=
  ⟨"归集、采集、披露、使用社会信用信息，提供信用产品，应当", false, .actFollow, "合法、客观、准确、必要的要求"⟩
theorem rule_515e0fb155dc_8 (e : Evidence) :
    review check_515e0fb155dc_8 e = .matched ↔ backed check_515e0fb155dc_8 e :=
  matched_iff check_515e0fb155dc_8 e
example : tests check_515e0fb155dc_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十六条（节选）　市、区和江北新区司法行政主管部门应当设立非诉讼服务中心，
同一记录办理事项核对
-/
def check_5567adcc145b_16 : Rule :=
  ⟨"市、区和江北新区司法行政主管部门应当", false, .actCreate, "非诉讼服务中心"⟩
theorem rule_5567adcc145b_16 (e : Evidence) :
    review check_5567adcc145b_16 e = .matched ↔ backed check_5567adcc145b_16 e :=
  matched_iff check_5567adcc145b_16 e
example : tests check_5567adcc145b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十九条（节选）　市、区、县应当配备科普宣传车，
同一记录办理事项核对
-/
def check_f49981c16bb1_29 : Rule :=
  ⟨"市、区、县应当", false, .actEquip, "科普宣传车"⟩
theorem rule_f49981c16bb1_29 (e : Evidence) :
    review check_f49981c16bb1_29 e = .matched ↔ backed check_f49981c16bb1_29 e :=
  matched_iff check_f49981c16bb1_29 e
example : tests check_f49981c16bb1_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十五条（节选）　管线工程设计单位编制设计文件时应当调查管线工程范围内的管线现状，
同一记录办理事项核对
-/
def check_6713cf1183f8_25 : Rule :=
  ⟨"管线工程设计单位编制设计文件时应当", false, .actInvestigate, "管线工程范围内的管线现状"⟩
theorem rule_6713cf1183f8_25 (e : Evidence) :
    review check_6713cf1183f8_25 e = .matched ↔ backed check_6713cf1183f8_25 e :=
  matched_iff check_6713cf1183f8_25 e
example : tests check_6713cf1183f8_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第四条（节选）　红色文化资源保护利用工作应当遵循党委领导、政府负责、部门协同、社会参与的原则。
同一记录办理事项核对
-/
def check_95c5d8b0a110_4 : Rule :=
  ⟨"红色文化资源保护利用工作应当", false, .actFollow, "党委领导、政府负责、部门协同、社会参与的原则"⟩
theorem rule_95c5d8b0a110_4 (e : Evidence) :
    review check_95c5d8b0a110_4 e = .matched ↔ backed check_95c5d8b0a110_4 e :=
  matched_iff check_95c5d8b0a110_4 e
example : tests check_95c5d8b0a110_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当开展遗体和器官捐献的公益性宣传，
同一记录办理事项核对
-/
def check_54df3155a453_8 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", false, .actCarryOut, "遗体和器官捐献的公益性宣传"⟩
theorem rule_54df3155a453_8 (e : Evidence) :
    review check_54df3155a453_8 e = .matched ↔ backed check_54df3155a453_8 e :=
  matched_iff check_54df3155a453_8 e
example : tests check_54df3155a453_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第四条（节选）　雨花台烈士陵园保护应当遵循党委领导、政府负责、部门协同、社会参与的原则，
同一记录办理事项核对
-/
def check_3cadbf8f573a_4 : Rule :=
  ⟨"雨花台烈士陵园保护应当", false, .actFollow, "党委领导、政府负责、部门协同、社会参与的原则"⟩
theorem rule_3cadbf8f573a_4 (e : Evidence) :
    review check_3cadbf8f573a_4 e = .matched ↔ backed check_3cadbf8f573a_4 e :=
  matched_iff check_3cadbf8f573a_4 e
example : tests check_3cadbf8f573a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十四条（节选）　国家机关及人民团体应当执行重点岗位和重点部门人员定期轮岗制度。
同一记录办理事项核对
-/
def check_05ec6cf29c2d_14 : Rule :=
  ⟨"国家机关及人民团体应当", false, .actExecute, "重点岗位和重点部门人员定期轮岗制度"⟩
theorem rule_05ec6cf29c2d_14 (e : Evidence) :
    review check_05ec6cf29c2d_14 e = .matched ↔ backed check_05ec6cf29c2d_14 e :=
  matched_iff check_05ec6cf29c2d_14 e
example : tests check_05ec6cf29c2d_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
