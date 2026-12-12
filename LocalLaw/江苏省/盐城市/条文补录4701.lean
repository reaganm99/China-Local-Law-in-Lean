import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当根据需要，在政府举办的非营利性养老服务机构和社区设置从事养老服务的公益性岗位。
层级履行核对
-/
def check_b2f8fe3a0bd9_54 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据需要，在政府举办的非营利性养老服务机构和社区设置从事养老服务的公益性岗位"⟩
theorem rule_b2f8fe3a0bd9_54 (e : Evidence) :
    review check_b2f8fe3a0bd9_54 e = .differentLevel ↔
    (e check_b2f8fe3a0bd9_54).area = .yes ∧ ∃ k, (e check_b2f8fe3a0bd9_54).category = some k ∧
      k ∉ check_b2f8fe3a0bd9_54.named := other_level_iff check_b2f8fe3a0bd9_54 e
example : tests check_b2f8fe3a0bd9_54 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第五条（节选）　市、县（市、区）人民政府应当制定、落实秸秆综合利用的财政、投资、土地、运输、价格等政策措施，按照合理布局、多元利用的原则，建立秸秆综合利用产业化体系。
层级履行核对
-/
def check_d2944538e56a_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定、落实秸秆综合利用的财政、投资、土地、运输、价格等政策措施，按照合理布局、多元利用的原则，建立秸秆综合利用产业化体系"⟩
theorem rule_d2944538e56a_5 (e : Evidence) :
    review check_d2944538e56a_5 e = .differentLevel ↔
    (e check_d2944538e56a_5).area = .yes ∧ ∃ k, (e check_d2944538e56a_5).category = some k ∧
      k ∉ check_d2944538e56a_5.named := other_level_iff check_d2944538e56a_5 e
example : tests check_d2944538e56a_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第九条（节选）　市、县（市、区）人民政府应当依据本地区秸秆资源情况和利用现状，合理确定秸秆用作肥料、燃料、饲料、基料和工业原料等不同用途的发展目标，统筹秸秆综合利用项目和产业布局。
层级履行核对
-/
def check_d2944538e56a_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依据本地区秸秆资源情况和利用现状，合理确定秸秆用作肥料、燃料、饲料、基料和工业原料等不同用途的发展目标，统筹秸秆综合利用项目和产业布局"⟩
theorem rule_d2944538e56a_9 (e : Evidence) :
    review check_d2944538e56a_9 e = .differentLevel ↔
    (e check_d2944538e56a_9).area = .yes ∧ ∃ k, (e check_d2944538e56a_9).category = some k ∧
      k ∉ check_d2944538e56a_9.named := other_level_iff check_d2944538e56a_9 e
example : tests check_d2944538e56a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当规划、建设专用的工程渣土等建筑垃圾处置场，规范处置行为，推进资源综合利用。
层级履行核对
-/
def check_7cea6337b33b_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划、建设专用的工程渣土等建筑垃圾处置场，规范处置行为，推进资源综合利用"⟩
theorem rule_7cea6337b33b_23 (e : Evidence) :
    review check_7cea6337b33b_23 e = .differentLevel ↔
    (e check_7cea6337b33b_23).area = .yes ∧ ∃ k, (e check_7cea6337b33b_23).category = some k ∧
      k ∉ check_7cea6337b33b_23.named := other_level_iff check_7cea6337b33b_23 e
example : tests check_7cea6337b33b_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第八条（节选）　市、县（市、区）人民政府应当对促进旅游业发展作出显著贡献的单位和个人给予表扬和奖励。
层级履行核对
-/
def check_823df23ae0bf_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对促进旅游业发展作出显著贡献的单位和个人给予表扬和奖励"⟩
theorem rule_823df23ae0bf_8 (e : Evidence) :
    review check_823df23ae0bf_8 e = .differentLevel ↔
    (e check_823df23ae0bf_8).area = .yes ∧ ∃ k, (e check_823df23ae0bf_8).category = some k ∧
      k ∉ check_823df23ae0bf_8.named := other_level_iff check_823df23ae0bf_8 e
example : tests check_823df23ae0bf_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十三条（节选）　市、县（市、区）人民政府负责组织实施本行政区域的旅游发展规划，并对实施情况进行评估，评估结果向社会公布。
层级职责核对
-/
def check_823df23ae0bf_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织实施本行政区域的旅游发展规划，并对实施情况进行评估，评估结果向社会公布"⟩
theorem rule_823df23ae0bf_13 (e : Evidence) :
    review check_823df23ae0bf_13 e = .differentLevel ↔
    (e check_823df23ae0bf_13).area = .yes ∧ ∃ k, (e check_823df23ae0bf_13).category = some k ∧
      k ∉ check_823df23ae0bf_13.named := other_level_iff check_823df23ae0bf_13 e
example : tests check_823df23ae0bf_13 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定并落实促进旅游业持续健康发展的产业政策，围绕接轨上海和融入长江三角洲地区城市群目标，培育和引进旅游创新业态项目，发展全域旅游。
层级履行核对
-/
def check_823df23ae0bf_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并落实促进旅游业持续健康发展的产业政策，围绕接轨上海和融入长江三角洲地区城市群目标，培育和引进旅游创新业态项目，发展全域旅游"⟩
theorem rule_823df23ae0bf_17 (e : Evidence) :
    review check_823df23ae0bf_17 e = .differentLevel ↔
    (e check_823df23ae0bf_17).area = .yes ∧ ∃ k, (e check_823df23ae0bf_17).category = some k ∧
      k ∉ check_823df23ae0bf_17.named := other_level_iff check_823df23ae0bf_17 e
example : tests check_823df23ae0bf_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当开发建设生态旅游区、森林公园、湿地公园，利用水域和水利工程，发展湖荡旅游、海洋旅游等，打造生态观光休闲旅游目的地。
层级履行核对
-/
def check_823df23ae0bf_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "开发建设生态旅游区、森林公园、湿地公园，利用水域和水利工程，发展湖荡旅游、海洋旅游等，打造生态观光休闲旅游目的地"⟩
theorem rule_823df23ae0bf_21 (e : Evidence) :
    review check_823df23ae0bf_21 e = .differentLevel ↔
    (e check_823df23ae0bf_21).area = .yes ∧ ∃ k, (e check_823df23ae0bf_21).category = some k ∧
      k ∉ check_823df23ae0bf_21.named := other_level_iff check_823df23ae0bf_21 e
example : tests check_823df23ae0bf_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当挖掘历史文化、地域文化、民俗文化，利用传统村落、文化遗迹以及博物馆、纪念馆、非物质文化遗产等人文资源，开发文化体验旅游。
层级履行核对
-/
def check_823df23ae0bf_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "挖掘历史文化、地域文化、民俗文化，利用传统村落、文化遗迹以及博物馆、纪念馆、非物质文化遗产等人文资源，开发文化体验旅游"⟩
theorem rule_823df23ae0bf_22 (e : Evidence) :
    review check_823df23ae0bf_22 e = .differentLevel ↔
    (e check_823df23ae0bf_22).area = .yes ∧ ∃ k, (e check_823df23ae0bf_22).category = some k ∧
      k ∉ check_823df23ae0bf_22.named := other_level_iff check_823df23ae0bf_22 e
example : tests check_823df23ae0bf_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当扶持旅游商品研发和旅游装备制造业发展，开发商务会展旅游，完善城市商业区旅游服务功能。
层级履行核对
-/
def check_823df23ae0bf_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "扶持旅游商品研发和旅游装备制造业发展，开发商务会展旅游，完善城市商业区旅游服务功能"⟩
theorem rule_823df23ae0bf_24 (e : Evidence) :
    review check_823df23ae0bf_24 e = .differentLevel ↔
    (e check_823df23ae0bf_24).area = .yes ∧ ∃ k, (e check_823df23ae0bf_24).category = some k ∧
      k ∉ check_823df23ae0bf_24.named := other_level_iff check_823df23ae0bf_24 e
example : tests check_823df23ae0bf_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当支持和引导社会资本参与旅游业发展，开发旅游项目，建设旅游基础设施，兴办旅游企业。
层级履行核对
-/
def check_823df23ae0bf_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持和引导社会资本参与旅游业发展，开发旅游项目，建设旅游基础设施，兴办旅游企业"⟩
theorem rule_823df23ae0bf_28 (e : Evidence) :
    review check_823df23ae0bf_28 e = .differentLevel ↔
    (e check_823df23ae0bf_28).area = .yes ∧ ∃ k, (e check_823df23ae0bf_28).category = some k ∧
      k ∉ check_823df23ae0bf_28.named := other_level_iff check_823df23ae0bf_28 e
example : tests check_823df23ae0bf_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，按照国家、省和市规定给予表扬和奖励。
层级履行核对
-/
def check_2b8fd40a3316_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，按照国家、省和市规定给予表扬和奖励"⟩
theorem rule_2b8fd40a3316_10 (e : Evidence) :
    review check_2b8fd40a3316_10 e = .differentLevel ↔
    (e check_2b8fd40a3316_10).area = .yes ∧ ∃ k, (e check_2b8fd40a3316_10).category = some k ∧
      k ∉ check_2b8fd40a3316_10.named := other_level_iff check_2b8fd40a3316_10 e
example : tests check_2b8fd40a3316_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当按照规定项目和标准，为符合条件的残疾人家庭实施无障碍改造。
层级履行核对
-/
def check_2b8fd40a3316_49 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照规定项目和标准，为符合条件的残疾人家庭实施无障碍改造"⟩
theorem rule_2b8fd40a3316_49 (e : Evidence) :
    review check_2b8fd40a3316_49 e = .differentLevel ↔
    (e check_2b8fd40a3316_49).area = .yes ∧ ∃ k, (e check_2b8fd40a3316_49).category = some k ∧
      k ∉ check_2b8fd40a3316_49.named := other_level_iff check_2b8fd40a3316_49 e
example : tests check_2b8fd40a3316_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当围绕绿色低碳发展示范区建设，培育海洋绿色低碳产业，推进零碳产业园和新型电力系统建设，促进新兴技术和绿色低碳产业融合发展。
层级履行核对
-/
def check_a50627bafb6b_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕绿色低碳发展示范区建设，培育海洋绿色低碳产业，推进零碳产业园和新型电力系统建设，促进新兴技术和绿色低碳产业融合发展"⟩
theorem rule_a50627bafb6b_28 (e : Evidence) :
    review check_a50627bafb6b_28 e = .differentLevel ↔
    (e check_a50627bafb6b_28).area = .yes ∧ ∃ k, (e check_a50627bafb6b_28).category = some k ∧
      k ∉ check_a50627bafb6b_28.named := other_level_iff check_a50627bafb6b_28 e
example : tests check_a50627bafb6b_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当扩大全球滨海论坛品牌影响，搭建交流展示、交易合作等平台载体，引进资金、技术和人才，深化海洋经济对外交流合作。
层级履行核对
-/
def check_a50627bafb6b_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "扩大全球滨海论坛品牌影响，搭建交流展示、交易合作等平台载体，引进资金、技术和人才，深化海洋经济对外交流合作"⟩
theorem rule_a50627bafb6b_38 (e : Evidence) :
    review check_a50627bafb6b_38 e = .differentLevel ↔
    (e check_a50627bafb6b_38).area = .yes ∧ ∃ k, (e check_a50627bafb6b_38).category = some k ∧
      k ∉ check_a50627bafb6b_38.named := other_level_iff check_a50627bafb6b_38 e
example : tests check_a50627bafb6b_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门应当常态化组织开展消防安全宣传教育和应急演练，加强消防宣传教育培训场所建设，提升公民防火、灭火和逃生技能，增强公民的消防法治观念和消防安全素质。
层级履行核对
-/
def check_95551916b0be_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "常态化组织开展消防安全宣传教育和应急演练，加强消防宣传教育培训场所建设，提升公民防火、灭火和逃生技能，增强公民的消防法治观念和消防安全素质"⟩
theorem rule_95551916b0be_5 (e : Evidence) :
    review check_95551916b0be_5 e = .differentLevel ↔
    (e check_95551916b0be_5).area = .yes ∧ ∃ k, (e check_95551916b0be_5).category = some k ∧
      k ∉ check_95551916b0be_5.named := other_level_iff check_95551916b0be_5 e
example : tests check_95551916b0be_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第五条（节选）　市、县（市、区）人民政府负责组织领导本行政区域内畜禽养殖污染防治以及畜禽养殖废弃物综合利用工作，采取有效措施，加大资金投入。
层级职责核对
-/
def check_7429da386683_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织领导本行政区域内畜禽养殖污染防治以及畜禽养殖废弃物综合利用工作，采取有效措施，加大资金投入"⟩
theorem rule_7429da386683_5 (e : Evidence) :
    review check_7429da386683_5 e = .differentLevel ↔
    (e check_7429da386683_5).area = .yes ∧ ∃ k, (e check_7429da386683_5).category = some k ∧
      k ∉ check_7429da386683_5.named := other_level_iff check_7429da386683_5 e
example : tests check_7429da386683_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当在本级财政预算中安排资金，支持畜禽养殖污染防治以及畜禽养殖废弃物无害化处理和综合利用工作。
层级履行核对
-/
def check_7429da386683_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在本级财政预算中安排资金，支持畜禽养殖污染防治以及畜禽养殖废弃物无害化处理和综合利用工作"⟩
theorem rule_7429da386683_28 (e : Evidence) :
    review check_7429da386683_28 e = .differentLevel ↔
    (e check_7429da386683_28).area = .yes ∧ ∃ k, (e check_7429da386683_28).category = some k ∧
      k ∉ check_7429da386683_28.named := other_level_iff check_7429da386683_28 e
example : tests check_7429da386683_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当为畜禽养殖场（小区）、养殖户以及其他生产经营者进行畜禽养殖废弃物无害化处理和综合利用提供便利条件，予以激励和扶持。
层级履行核对
-/
def check_7429da386683_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "为畜禽养殖场（小区）、养殖户以及其他生产经营者进行畜禽养殖废弃物无害化处理和综合利用提供便利条件，予以激励和扶持"⟩
theorem rule_7429da386683_30 (e : Evidence) :
    review check_7429da386683_30 e = .differentLevel ↔
    (e check_7429da386683_30).area = .yes ∧ ∃ k, (e check_7429da386683_30).category = some k ∧
      k ∉ check_7429da386683_30.named := other_level_iff check_7429da386683_30 e
example : tests check_7429da386683_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当对在革命遗址和纪念设施保护中作出突出贡献和成绩的单位、个人给予精神鼓励或者物质奖励。
层级履行核对
-/
def check_5af94f86c7f5_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在革命遗址和纪念设施保护中作出突出贡献和成绩的单位、个人给予精神鼓励或者物质奖励"⟩
theorem rule_5af94f86c7f5_10 (e : Evidence) :
    review check_5af94f86c7f5_10 e = .differentLevel ↔
    (e check_5af94f86c7f5_10).area = .yes ∧ ∃ k, (e check_5af94f86c7f5_10).category = some k ∧
      k ∉ check_5af94f86c7f5_10.named := other_level_iff check_5af94f86c7f5_10 e
example : tests check_5af94f86c7f5_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十八条（节选）　市、县（市、区）人民政府应当为革命遗址和纪念设施划定必要的保护范围，并根据情况设置专门机构或者配备专门人员负责管理，所需费用由本级财政予以保障。
层级履行核对
-/
def check_5af94f86c7f5_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "为革命遗址和纪念设施划定必要的保护范围，并根据情况设置专门机构或者配备专门人员负责管理，所需费用由本级财政予以保障"⟩
theorem rule_5af94f86c7f5_18 (e : Evidence) :
    review check_5af94f86c7f5_18 e = .differentLevel ↔
    (e check_5af94f86c7f5_18).area = .yes ∧ ∃ k, (e check_5af94f86c7f5_18).category = some k ∧
      k ∉ check_5af94f86c7f5_18.named := other_level_iff check_5af94f86c7f5_18 e
example : tests check_5af94f86c7f5_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当对饮用水安全保护工作成绩显著的单位和个人给予奖励。
层级履行核对
-/
def check_10e8fa9cbdc0_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对饮用水安全保护工作成绩显著的单位和个人给予奖励"⟩
theorem rule_10e8fa9cbdc0_8 (e : Evidence) :
    review check_10e8fa9cbdc0_8 e = .differentLevel ↔
    (e check_10e8fa9cbdc0_8).area = .yes ∧ ∃ k, (e check_10e8fa9cbdc0_8).category = some k ∧
      k ∉ check_10e8fa9cbdc0_8.named := other_level_iff check_10e8fa9cbdc0_8 e
example : tests check_10e8fa9cbdc0_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当规划、建设地面应急饮用水水源，保证应急饮用水水源能在应急状态下、规定时间内正常启用。
层级履行核对
-/
def check_10e8fa9cbdc0_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划、建设地面应急饮用水水源，保证应急饮用水水源能在应急状态下、规定时间内正常启用"⟩
theorem rule_10e8fa9cbdc0_24 (e : Evidence) :
    review check_10e8fa9cbdc0_24 e = .differentLevel ↔
    (e check_10e8fa9cbdc0_24).area = .yes ∧ ∃ k, (e check_10e8fa9cbdc0_24).category = some k ∧
      k ∉ check_10e8fa9cbdc0_24.named := other_level_iff check_10e8fa9cbdc0_24 e
example : tests check_10e8fa9cbdc0_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第六条（节选）　市、县（市、区）人民政府林业主管部门负责本行政区域内黄海湿地资源的监督管理，负责湿地保护规划的拟定和组织实施、湿地开发利用的监督管理、湿地生态保护修复工作。
层级职责核对
-/
def check_621d53efe274_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "林业主管部门"), false, .assignment, "本行政区域内黄海湿地资源的监督管理，负责湿地保护规划的拟定和组织实施、湿地开发利用的监督管理、湿地生态保护修复工作"⟩
theorem rule_621d53efe274_6 (e : Evidence) :
    review check_621d53efe274_6 e = .differentLevel ↔
    (e check_621d53efe274_6).area = .yes ∧ ∃ k, (e check_621d53efe274_6).category = some k ∧
      k ∉ check_621d53efe274_6.named := other_level_iff check_621d53efe274_6 e
example : tests check_621d53efe274_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
