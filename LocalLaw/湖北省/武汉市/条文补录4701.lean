import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第九条（节选）　市、区人民政府应当综合运用产业、土地、教育、科技、财政、金融、税收、就业创业、社会保障、乡村振兴等政策，推进人力资源市场建设，促进人力资源服务业高质量发展。
层级履行核对
-/
def check_c217686a9158_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "综合运用产业、土地、教育、科技、财政、金融、税收、就业创业、社会保障、乡村振兴等政策，推进人力资源市场建设，促进人力资源服务业高质量发展"⟩
theorem rule_c217686a9158_9 (e : Evidence) :
    review check_c217686a9158_9 e = .differentLevel ↔
    (e check_c217686a9158_9).area = .yes ∧ ∃ k, (e check_c217686a9158_9).category = some k ∧
      k ∉ check_c217686a9158_9.named := other_level_iff check_c217686a9158_9 e
example : tests check_c217686a9158_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十二条（节选）　市、区人民政府应当完善政府购买人力资源服务政策，依法将人力资源服务纳入本级政府购买服务指导性目录，鼓励和支持经营性人力资源服务机构提供公益性人力资源服务。
层级履行核对
-/
def check_c217686a9158_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "完善政府购买人力资源服务政策，依法将人力资源服务纳入本级政府购买服务指导性目录，鼓励和支持经营性人力资源服务机构提供公益性人力资源服务"⟩
theorem rule_c217686a9158_12 (e : Evidence) :
    review check_c217686a9158_12 e = .differentLevel ↔
    (e check_c217686a9158_12).area = .yes ∧ ∃ k, (e check_c217686a9158_12).category = some k ∧
      k ∉ check_c217686a9158_12.named := other_level_iff check_c217686a9158_12 e
example : tests check_c217686a9158_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十九条（节选）　市人民政府应当将市人民代表大会及其常务委员会交办的议案和建议按照内容确定具体承办单位并交其办理。
层级履行核对
-/
def check_17f5b6d06518_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将市人民代表大会及其常务委员会交办的议案和建议按照内容确定具体承办单位并交其办理"⟩
theorem rule_17f5b6d06518_19 (e : Evidence) :
    review check_17f5b6d06518_19 e = .differentLevel ↔
    (e check_17f5b6d06518_19).area = .yes ∧ ∃ k, (e check_17f5b6d06518_19).category = some k ∧
      k ∉ check_17f5b6d06518_19.named := other_level_iff check_17f5b6d06518_19 e
example : tests check_17f5b6d06518_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十一条（节选）　市、区人民政府应当建立行政执法监督检查机制，通过选聘行政执法义务监督员、开展案件评查、专项督查、个案督办等方式，督促有关部门依法履行职责，防止、纠正违法或者不适当的行政执法行为，保障企业和企业经营者的合法权益。
层级履行核对
-/
def check_eea03cf3f952_21 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立行政执法监督检查机制，通过选聘行政执法义务监督员、开展案件评查、专项督查、个案督办等方式，督促有关部门依法履行职责，防止、纠正违法或者不适当的行政执法行为，保障企业和企业经营者的合法权益"⟩
theorem rule_eea03cf3f952_21 (e : Evidence) :
    review check_eea03cf3f952_21 e = .differentLevel ↔
    (e check_eea03cf3f952_21).area = .yes ∧ ∃ k, (e check_eea03cf3f952_21).category = some k ∧
      k ∉ check_eea03cf3f952_21.named := other_level_iff check_eea03cf3f952_21 e
example : tests check_eea03cf3f952_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十九条（节选）　市、区人民政府应当对在经济社会发展中有突出贡献的企业和企业经营者给予褒扬激励，营造重商亲商的社会氛围。
层级履行核对
-/
def check_eea03cf3f952_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在经济社会发展中有突出贡献的企业和企业经营者给予褒扬激励，营造重商亲商的社会氛围"⟩
theorem rule_eea03cf3f952_29 (e : Evidence) :
    review check_eea03cf3f952_29 e = .differentLevel ↔
    (e check_eea03cf3f952_29).area = .yes ∧ ∃ k, (e check_eea03cf3f952_29).category = some k ∧
      k ∉ check_eea03cf3f952_29.named := other_level_iff check_eea03cf3f952_29 e
example : tests check_eea03cf3f952_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十条（节选）　市、区人民政府应当安排财政性资金对农村供水设施建设予以支持。
层级履行核对
-/
def check_91bbf04d9f30_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "安排财政性资金对农村供水设施建设予以支持"⟩
theorem rule_91bbf04d9f30_10 (e : Evidence) :
    review check_91bbf04d9f30_10 e = .differentLevel ↔
    (e check_91bbf04d9f30_10).area = .yes ∧ ∃ k, (e check_91bbf04d9f30_10).category = some k ∧
      k ∉ check_91bbf04d9f30_10.named := other_level_iff check_91bbf04d9f30_10 e
example : tests check_91bbf04d9f30_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十六条（节选）　市、区人民政府应当根据有关规划要求，按照相关规范在公园、江滩、河滩、湿地、生态隔离带等地，建设健身绿道、健身路径、健身广场、游泳池和球类运动场等公共体育场地设施，实现绿地与体育用地在功能上的复合利用。
层级履行核对
-/
def check_bb68b8c52b37_16 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据有关规划要求，按照相关规范在公园、江滩、河滩、湿地、生态隔离带等地，建设健身绿道、健身路径、健身广场、游泳池和球类运动场等公共体育场地设施，实现绿地与体育用地在功能上的复合利用"⟩
theorem rule_bb68b8c52b37_16 (e : Evidence) :
    review check_bb68b8c52b37_16 e = .differentLevel ↔
    (e check_bb68b8c52b37_16).area = .yes ∧ ∃ k, (e check_bb68b8c52b37_16).category = some k ∧
      k ∉ check_bb68b8c52b37_16.named := other_level_iff check_bb68b8c52b37_16 e
example : tests check_bb68b8c52b37_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十五条（节选）　市、区人民政府应当推动扩大老年教育资源供给，加强老年大学基础能力建设，支持各类教育机构及其他社会力量通过多种形式举办或者参与老年教育，满足老年人教育服务需求。
层级履行核对
-/
def check_44df46b30abd_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "推动扩大老年教育资源供给，加强老年大学基础能力建设，支持各类教育机构及其他社会力量通过多种形式举办或者参与老年教育，满足老年人教育服务需求"⟩
theorem rule_44df46b30abd_15 (e : Evidence) :
    review check_44df46b30abd_15 e = .differentLevel ↔
    (e check_44df46b30abd_15).area = .yes ∧ ∃ k, (e check_44df46b30abd_15).category = some k ∧
      k ∉ check_44df46b30abd_15.named := other_level_iff check_44df46b30abd_15 e
example : tests check_44df46b30abd_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第四条（节选）　市、区人民政府应当将再生资源回收工作作为促进循环经济发展的重要内容，纳入本地区国民经济和社会发展规划，建立健全回收管理工作协调机制，采取措施鼓励再生资源回收，保障回收管理工作经费。
层级履行核对
-/
def check_365204189779_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将再生资源回收工作作为促进循环经济发展的重要内容，纳入本地区国民经济和社会发展规划，建立健全回收管理工作协调机制，采取措施鼓励再生资源回收，保障回收管理工作经费"⟩
theorem rule_365204189779_4 (e : Evidence) :
    review check_365204189779_4 e = .differentLevel ↔
    (e check_365204189779_4).area = .yes ∧ ∃ k, (e check_365204189779_4).category = some k ∧
      k ∉ check_365204189779_4.named := other_level_iff check_365204189779_4 e
example : tests check_365204189779_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十四条（节选）　市、区人民政府应当统筹规划，逐步实行城乡垃圾分类回收和处理。
层级履行核对
-/
def check_365204189779_24 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "统筹规划，逐步实行城乡垃圾分类回收和处理"⟩
theorem rule_365204189779_24 (e : Evidence) :
    review check_365204189779_24 e = .differentLevel ↔
    (e check_365204189779_24).area = .yes ∧ ∃ k, (e check_365204189779_24).category = some k ∧
      k ∉ check_365204189779_24.named := other_level_iff check_365204189779_24 e
example : tests check_365204189779_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第十一条（节选）　市、区人民政府及其有关部门应当鼓励和扶持发展农业机械大户和农业机械专业服务组织，促进机具、资金、技术、劳动力等合理流动和优化组合，逐步形成以区为中心、乡（镇）为骨干、村为基础、多种经济组织参与的农业机械化作业服务体系。
层级履行核对
-/
def check_e964c7842c5b_11 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "鼓励和扶持发展农业机械大户和农业机械专业服务组织，促进机具、资金、技术、劳动力等合理流动和优化组合，逐步形成以区为中心、乡（镇）为骨干、村为基础、多种经济组织参与的农业机械化作业服务体系"⟩
theorem rule_e964c7842c5b_11 (e : Evidence) :
    review check_e964c7842c5b_11 e = .differentLevel ↔
    (e check_e964c7842c5b_11).area = .yes ∧ ∃ k, (e check_e964c7842c5b_11).category = some k ∧
      k ∉ check_e964c7842c5b_11.named := other_level_iff check_e964c7842c5b_11 e
example : tests check_e964c7842c5b_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十四条（节选）　区人民政府负责组织基本生态控制线内生态资源保护、生态功能建设以及绿道、郊野公园等生态型设施的规划与建设，组织村庄整治搬迁和既有项目的清理与处置，组织协调违法用地、违法建设的查处工作，维护基本生态控制线的完整。
层级职责核对
-/
def check_052e8e0f0cf3_14 : Rule :=
  ⟨"区人民政府", [.district], none, false, .assignment, "组织基本生态控制线内生态资源保护、生态功能建设以及绿道、郊野公园等生态型设施的规划与建设，组织村庄整治搬迁和既有项目的清理与处置，组织协调违法用地、违法建设的查处工作，维护基本生态控制线的完整"⟩
theorem rule_052e8e0f0cf3_14 (e : Evidence) :
    review check_052e8e0f0cf3_14 e = .differentLevel ↔
    (e check_052e8e0f0cf3_14).area = .yes ∧ ∃ k, (e check_052e8e0f0cf3_14).category = some k ∧
      k ∉ check_052e8e0f0cf3_14.named := other_level_iff check_052e8e0f0cf3_14 e
example : tests check_052e8e0f0cf3_14 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五条（节选）　市人民政府应当制订城市综合管理工作目标，建立城市综合管理协调和调度机制，研究解决城市综合管理中的重大问题，组织管理全市城市综合管理工作。
层级履行核对
-/
def check_3af3303b7a9b_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "制订城市综合管理工作目标，建立城市综合管理协调和调度机制，研究解决城市综合管理中的重大问题，组织管理全市城市综合管理工作"⟩
theorem rule_3af3303b7a9b_5 (e : Evidence) :
    review check_3af3303b7a9b_5 e = .differentLevel ↔
    (e check_3af3303b7a9b_5).area = .yes ∧ ∃ k, (e check_3af3303b7a9b_5).category = some k ∧
      k ∉ check_3af3303b7a9b_5.named := other_level_iff check_3af3303b7a9b_5 e
example : tests check_3af3303b7a9b_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十条（节选）　市、区人民政府应当创新城市综合管理运行服务机制，实行环境卫生作业、园林绿化养护、市政设施维护、排水疏涝、公共信息标志设置等事项的市场化运作，降低管理成本，提高作业质量和效率。
层级履行核对
-/
def check_3af3303b7a9b_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "创新城市综合管理运行服务机制，实行环境卫生作业、园林绿化养护、市政设施维护、排水疏涝、公共信息标志设置等事项的市场化运作，降低管理成本，提高作业质量和效率"⟩
theorem rule_3af3303b7a9b_10 (e : Evidence) :
    review check_3af3303b7a9b_10 e = .differentLevel ↔
    (e check_3af3303b7a9b_10).area = .yes ∧ ∃ k, (e check_3af3303b7a9b_10).category = some k ∧
      k ∉ check_3af3303b7a9b_10.named := other_level_iff check_3af3303b7a9b_10 e
example : tests check_3af3303b7a9b_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十三条（节选）　市、区人民政府及相关部门应当鼓励、引导公众有序参与城市综合管理，对在城市综合管理工作中做出显著成绩的单位和个人予以表彰和奖励。
层级履行核对
-/
def check_3af3303b7a9b_13 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "相关部门"), true, .duty, "鼓励、引导公众有序参与城市综合管理，对在城市综合管理工作中做出显著成绩的单位和个人予以表彰和奖励"⟩
theorem rule_3af3303b7a9b_13 (e : Evidence) :
    review check_3af3303b7a9b_13 e = .differentLevel ↔
    (e check_3af3303b7a9b_13).area = .yes ∧ ∃ k, (e check_3af3303b7a9b_13).category = some k ∧
      k ∉ check_3af3303b7a9b_13.named := other_level_iff check_3af3303b7a9b_13 e
example : tests check_3af3303b7a9b_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十三条（节选）　市、区人民政府应当推行网格化城市综合管理，划定网格区域，细化管理责任，实现城市综合管理全覆盖。
层级履行核对
-/
def check_3af3303b7a9b_43 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "推行网格化城市综合管理，划定网格区域，细化管理责任，实现城市综合管理全覆盖"⟩
theorem rule_3af3303b7a9b_43 (e : Evidence) :
    review check_3af3303b7a9b_43 e = .differentLevel ↔
    (e check_3af3303b7a9b_43).area = .yes ∧ ∃ k, (e check_3af3303b7a9b_43).category = some k ∧
      k ∉ check_3af3303b7a9b_43.named := other_level_iff check_3af3303b7a9b_43 e
example : tests check_3af3303b7a9b_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第八条（节选）　市、区人民政府应当对在城市绿化工作中做出显著成绩的单位和个人予以表彰和奖励。
层级履行核对
-/
def check_141d63126827_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在城市绿化工作中做出显著成绩的单位和个人予以表彰和奖励"⟩
theorem rule_141d63126827_8 (e : Evidence) :
    review check_141d63126827_8 e = .differentLevel ↔
    (e check_141d63126827_8).area = .yes ∧ ∃ k, (e check_141d63126827_8).category = some k ∧
      k ∉ check_141d63126827_8.named := other_level_iff check_141d63126827_8 e
example : tests check_141d63126827_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二条（节选）　市人民政府负责组织实施本办法，制定本行政区域内促进中小企业发展的政策并督促有关部门组织实施。
层级职责核对
-/
def check_c73a0e131120_2 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织实施本办法，制定本行政区域内促进中小企业发展的政策并督促有关部门组织实施"⟩
theorem rule_c73a0e131120_2 (e : Evidence) :
    review check_c73a0e131120_2 e = .differentLevel ↔
    (e check_c73a0e131120_2).area = .yes ∧ ∃ k, (e check_c73a0e131120_2).category = some k ∧
      k ∉ check_c73a0e131120_2.named := other_level_iff check_c73a0e131120_2 e
example : tests check_c73a0e131120_2 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第六条（节选）　市、区人民政府及有关部门应当按照国家有关规定，在用地、用水、用电、用气等公共资源配置方面为中小企业发展提供平等的服务和支持。
层级履行核对
-/
def check_c73a0e131120_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "按照国家有关规定，在用地、用水、用电、用气等公共资源配置方面为中小企业发展提供平等的服务和支持"⟩
theorem rule_c73a0e131120_6 (e : Evidence) :
    review check_c73a0e131120_6 e = .differentLevel ↔
    (e check_c73a0e131120_6).area = .yes ∧ ∃ k, (e check_c73a0e131120_6).category = some k ∧
      k ∉ check_c73a0e131120_6.named := other_level_iff check_c73a0e131120_6 e
example : tests check_c73a0e131120_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十七条（节选）　市、区人民政府应当建立专门的残疾人托养照料机构，对符合条件的残疾人逐步实行集中托养服务、居家照料服务或者日间生活照料服务，并给予适当补贴。
层级履行核对
-/
def check_088f7da97324_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立专门的残疾人托养照料机构，对符合条件的残疾人逐步实行集中托养服务、居家照料服务或者日间生活照料服务，并给予适当补贴"⟩
theorem rule_088f7da97324_17 (e : Evidence) :
    review check_088f7da97324_17 e = .differentLevel ↔
    (e check_088f7da97324_17).area = .yes ∧ ∃ k, (e check_088f7da97324_17).category = some k ∧
      k ∉ check_088f7da97324_17.named := other_level_iff check_088f7da97324_17 e
example : tests check_088f7da97324_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十七条（节选）　市、区人民政府应当对残疾人劳动就业进行统筹规划，对具有一定劳动能力、生活能够自理、达到法定就业年龄的残疾人，开展适合残疾人就业的职业培训、职业指导和就业服务，通过多种渠道安排劳动就业。
层级履行核对
-/
def check_088f7da97324_27 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对残疾人劳动就业进行统筹规划，对具有一定劳动能力、生活能够自理、达到法定就业年龄的残疾人，开展适合残疾人就业的职业培训、职业指导和就业服务，通过多种渠道安排劳动就业"⟩
theorem rule_088f7da97324_27 (e : Evidence) :
    review check_088f7da97324_27 e = .differentLevel ↔
    (e check_088f7da97324_27).area = .yes ∧ ∃ k, (e check_088f7da97324_27).category = some k ∧
      k ∉ check_088f7da97324_27.named := other_level_iff check_088f7da97324_27 e
example : tests check_088f7da97324_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十五条（节选）　市、区人民政府应当组织和扶持农村残疾人从事种植业、养殖业、手工业和其他适合残疾人从事的生产劳动。
层级履行核对
-/
def check_088f7da97324_35 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "组织和扶持农村残疾人从事种植业、养殖业、手工业和其他适合残疾人从事的生产劳动"⟩
theorem rule_088f7da97324_35 (e : Evidence) :
    review check_088f7da97324_35 e = .differentLevel ↔
    (e check_088f7da97324_35).area = .yes ∧ ∃ k, (e check_088f7da97324_35).category = some k ∧
      k ∉ check_088f7da97324_35.named := other_level_iff check_088f7da97324_35 e
example : tests check_088f7da97324_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十二条（节选）　市、区人民政府应当规划和建设示范性托育综合服务中心，提供托育服务业务指导、技术支撑、人员培训和家庭养育指导、婴幼儿早期发展等服务，并根据需要设置普惠托位。
层级履行核对
-/
def check_a361da0f0272_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "规划和建设示范性托育综合服务中心，提供托育服务业务指导、技术支撑、人员培训和家庭养育指导、婴幼儿早期发展等服务，并根据需要设置普惠托位"⟩
theorem rule_a361da0f0272_12 (e : Evidence) :
    review check_a361da0f0272_12 e = .differentLevel ↔
    (e check_a361da0f0272_12).area = .yes ∧ ∃ k, (e check_a361da0f0272_12).category = some k ∧
      k ∉ check_a361da0f0272_12.named := other_level_iff check_a361da0f0272_12 e
example : tests check_a361da0f0272_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十八条（节选）　市、区人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，通过财政补助、购买服务、减免租金等方式，支持兴办普惠托育机构，推动普惠托育事业发展。
层级履行核对
-/
def check_a361da0f0272_18 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "综合采取规划、土地、住房、财政、金融、人才等措施，通过财政补助、购买服务、减免租金等方式，支持兴办普惠托育机构，推动普惠托育事业发展"⟩
theorem rule_a361da0f0272_18 (e : Evidence) :
    review check_a361da0f0272_18 e = .differentLevel ↔
    (e check_a361da0f0272_18).area = .yes ∧ ∃ k, (e check_a361da0f0272_18).category = some k ∧
      k ∉ check_a361da0f0272_18.named := other_level_iff check_a361da0f0272_18 e
example : tests check_a361da0f0272_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第四条（节选）　市、区人民政府应当建设公平竞争、规范有序的技术市场发展环境。
层级履行核对
-/
def check_95c40482375e_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建设公平竞争、规范有序的技术市场发展环境"⟩
theorem rule_95c40482375e_4 (e : Evidence) :
    review check_95c40482375e_4 e = .differentLevel ↔
    (e check_95c40482375e_4).area = .yes ∧ ∃ k, (e check_95c40482375e_4).category = some k ∧
      k ∉ check_95c40482375e_4.named := other_level_iff check_95c40482375e_4 e
example : tests check_95c40482375e_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十七条（节选）　市、区人民政府应当组织科学技术、发展计划等有关部门根据社会经济发展的实际，编制并实施本地区技术市场发展规划，引导和扶持建立综合性或者专业性技术市场。
层级履行核对
-/
def check_95c40482375e_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "组织科学技术、发展计划等有关部门根据社会经济发展的实际，编制并实施本地区技术市场发展规划，引导和扶持建立综合性或者专业性技术市场"⟩
theorem rule_95c40482375e_17 (e : Evidence) :
    review check_95c40482375e_17 e = .differentLevel ↔
    (e check_95c40482375e_17).area = .yes ∧ ∃ k, (e check_95c40482375e_17).category = some k ∧
      k ∉ check_95c40482375e_17.named := other_level_iff check_95c40482375e_17 e
example : tests check_95c40482375e_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十六条（节选）　市、区人民政府应当通过政府网站、办事大厅、服务窗口或者媒体等平台，依法向社会公布违法建设及查处情况。
层级履行核对
-/
def check_382b34c31b66_26 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "通过政府网站、办事大厅、服务窗口或者媒体等平台，依法向社会公布违法建设及查处情况"⟩
theorem rule_382b34c31b66_26 (e : Evidence) :
    review check_382b34c31b66_26 e = .differentLevel ↔
    (e check_382b34c31b66_26).area = .yes ∧ ∃ k, (e check_382b34c31b66_26).category = some k ∧
      k ∉ check_382b34c31b66_26.named := other_level_iff check_382b34c31b66_26 e
example : tests check_382b34c31b66_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第七条（节选）　市、区人民政府应当将科技创新投入作为本级财政预算保障的重点，保持科技创新财政投入增长幅度高于本级财政经常性收入的增长幅度。
层级履行核对
-/
def check_0a33ebb02b22_7 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将科技创新投入作为本级财政预算保障的重点，保持科技创新财政投入增长幅度高于本级财政经常性收入的增长幅度"⟩
theorem rule_0a33ebb02b22_7 (e : Evidence) :
    review check_0a33ebb02b22_7 e = .differentLevel ↔
    (e check_0a33ebb02b22_7).area = .yes ∧ ∃ k, (e check_0a33ebb02b22_7).category = some k ∧
      k ∉ check_0a33ebb02b22_7.named := other_level_iff check_0a33ebb02b22_7 e
example : tests check_0a33ebb02b22_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第八条（节选）　市、区人民政府应当在年度财政预算中安排旅游发展专项资金，用于城市形象宣传、旅游公共服务设施建设、重大旅游促进活动的组织以及重点旅游项目的引导性投入。
层级履行核对
-/
def check_8ae7d6606ffe_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在年度财政预算中安排旅游发展专项资金，用于城市形象宣传、旅游公共服务设施建设、重大旅游促进活动的组织以及重点旅游项目的引导性投入"⟩
theorem rule_8ae7d6606ffe_8 (e : Evidence) :
    review check_8ae7d6606ffe_8 e = .differentLevel ↔
    (e check_8ae7d6606ffe_8).area = .yes ∧ ∃ k, (e check_8ae7d6606ffe_8).category = some k ∧
      k ∉ check_8ae7d6606ffe_8.named := other_level_iff check_8ae7d6606ffe_8 e
example : tests check_8ae7d6606ffe_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十九条（节选）　市、区人民政府应当在本级财政预算中安排资金支持智能网联汽车产业发展，统筹运用财政性资金、产业发展基金，支持智能网联汽车关键核心技术研发和产业化、新型基础设施建设、运营服务等领域重大项目。
层级履行核对
-/
def check_b436d893e56e_39 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在本级财政预算中安排资金支持智能网联汽车产业发展，统筹运用财政性资金、产业发展基金，支持智能网联汽车关键核心技术研发和产业化、新型基础设施建设、运营服务等领域重大项目"⟩
theorem rule_b436d893e56e_39 (e : Evidence) :
    review check_b436d893e56e_39 e = .differentLevel ↔
    (e check_b436d893e56e_39).area = .yes ∧ ∃ k, (e check_b436d893e56e_39).category = some k ∧
      k ∉ check_b436d893e56e_39.named := other_level_iff check_b436d893e56e_39 e
example : tests check_b436d893e56e_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十六条（节选）　市、区人民政府应当对在智能网联汽车发展促进工作中作出突出贡献的单位和个人，按照有关规定给予奖励。
层级履行核对
-/
def check_b436d893e56e_46 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在智能网联汽车发展促进工作中作出突出贡献的单位和个人，按照有关规定给予奖励"⟩
theorem rule_b436d893e56e_46 (e : Evidence) :
    review check_b436d893e56e_46 e = .differentLevel ↔
    (e check_b436d893e56e_46).area = .yes ∧ ∃ k, (e check_b436d893e56e_46).category = some k ∧
      k ∉ check_b436d893e56e_46.named := other_level_iff check_b436d893e56e_46 e
example : tests check_b436d893e56e_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第九条（节选）　市、区人民政府应当组织气象主管机构或者气象灾害综合防御机构及相关部门开展气象灾害普查，进行气象灾害风险评估，划定气象灾害风险区域并予以公布。
层级履行核对
-/
def check_319b0441d5e1_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "组织气象主管机构或者气象灾害综合防御机构及相关部门开展气象灾害普查，进行气象灾害风险评估，划定气象灾害风险区域并予以公布"⟩
theorem rule_319b0441d5e1_9 (e : Evidence) :
    review check_319b0441d5e1_9 e = .differentLevel ↔
    (e check_319b0441d5e1_9).area = .yes ∧ ∃ k, (e check_319b0441d5e1_9).category = some k ∧
      k ∉ check_319b0441d5e1_9.named := other_level_iff check_319b0441d5e1_9 e
example : tests check_319b0441d5e1_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十三条（节选）　市、区人民政府应当根据气象灾害防御的需要，在桥梁、隧道、高速公路、山区、湖区、景区等气象灾害易发区域和气象灾害防御重点区域增设气象监测站（点），提高气象监测设施智能化水平。
层级履行核对
-/
def check_319b0441d5e1_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据气象灾害防御的需要，在桥梁、隧道、高速公路、山区、湖区、景区等气象灾害易发区域和气象灾害防御重点区域增设气象监测站（点），提高气象监测设施智能化水平"⟩
theorem rule_319b0441d5e1_23 (e : Evidence) :
    review check_319b0441d5e1_23 e = .differentLevel ↔
    (e check_319b0441d5e1_23).area = .yes ∧ ∃ k, (e check_319b0441d5e1_23).category = some k ∧
      k ∉ check_319b0441d5e1_23.named := other_level_iff check_319b0441d5e1_23 e
example : tests check_319b0441d5e1_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十八条（节选）　市、区人民政府应当根据气象主管机构所属气象台（站）发布的灾害性天气预警信号和可能造成的危害，适时启动相应级别的应急预案；
层级履行核对
-/
def check_319b0441d5e1_28 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据气象主管机构所属气象台（站）发布的灾害性天气预警信号和可能造成的危害，适时启动相应级别的应急预案"⟩
theorem rule_319b0441d5e1_28 (e : Evidence) :
    review check_319b0441d5e1_28 e = .differentLevel ↔
    (e check_319b0441d5e1_28).area = .yes ∧ ∃ k, (e check_319b0441d5e1_28).category = some k ∧
      k ∉ check_319b0441d5e1_28.named := other_level_iff check_319b0441d5e1_28 e
example : tests check_319b0441d5e1_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十二条（节选）　市、区人民政府应当保障生活、生产用水，优先使用地表水，严格控制利用地下水，鼓励污水处理再利用。
层级履行核对
-/
def check_41e768e84e07_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "保障生活、生产用水，优先使用地表水，严格控制利用地下水，鼓励污水处理再利用"⟩
theorem rule_41e768e84e07_12 (e : Evidence) :
    review check_41e768e84e07_12 e = .differentLevel ↔
    (e check_41e768e84e07_12).area = .yes ∧ ∃ k, (e check_41e768e84e07_12).category = some k ∧
      k ∉ check_41e768e84e07_12.named := other_level_iff check_41e768e84e07_12 e
example : tests check_41e768e84e07_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十八条（节选）　市、区人民政府应当按照因地制宜、统筹规划、城乡一体的原则，通过采取水资源合理配置、水环境治理、水生态系统修复等措施，改善水生态系统，逐步实现水功能区的保护目标和水生态系统的良性循环。
层级履行核对
-/
def check_41e768e84e07_38 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照因地制宜、统筹规划、城乡一体的原则，通过采取水资源合理配置、水环境治理、水生态系统修复等措施，改善水生态系统，逐步实现水功能区的保护目标和水生态系统的良性循环"⟩
theorem rule_41e768e84e07_38 (e : Evidence) :
    review check_41e768e84e07_38 e = .differentLevel ↔
    (e check_41e768e84e07_38).area = .yes ∧ ∃ k, (e check_41e768e84e07_38).category = some k ∧
      k ∉ check_41e768e84e07_38.named := other_level_iff check_41e768e84e07_38 e
example : tests check_41e768e84e07_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十四条（节选）　市、区人民政府应当大力推广水生态修复新技术、新工艺，培育和发展水生态修复和水环境治理产业。
层级履行核对
-/
def check_41e768e84e07_44 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "大力推广水生态修复新技术、新工艺，培育和发展水生态修复和水环境治理产业"⟩
theorem rule_41e768e84e07_44 (e : Evidence) :
    review check_41e768e84e07_44 e = .differentLevel ↔
    (e check_41e768e84e07_44).area = .yes ∧ ∃ k, (e check_41e768e84e07_44).category = some k ∧
      k ∉ check_41e768e84e07_44.named := other_level_iff check_41e768e84e07_44 e
example : tests check_41e768e84e07_44 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第十条（节选）　市、区人民政府应当对在汉剧保护传承工作中做出突出贡献的单位和个人，按照有关规定予以褒扬激励。
层级履行核对
-/
def check_2113465f2545_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在汉剧保护传承工作中做出突出贡献的单位和个人，按照有关规定予以褒扬激励"⟩
theorem rule_2113465f2545_10 (e : Evidence) :
    review check_2113465f2545_10 e = .differentLevel ↔
    (e check_2113465f2545_10).area = .yes ∧ ∃ k, (e check_2113465f2545_10).category = some k ∧
      k ∉ check_2113465f2545_10.named := other_level_iff check_2113465f2545_10 e
example : tests check_2113465f2545_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二十条（节选）　市、区人民政府及其有关部门应当科学合理调整湖泊周边的产业结构和布局，禁止有污染的企业在湖泊规划控制范围内选址，依法关闭、停办、迁移、转产湖泊周边污染环境的企业；
层级履行核对
-/
def check_5f86a9b1f830_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "科学合理调整湖泊周边的产业结构和布局，禁止有污染的企业在湖泊规划控制范围内选址，依法关闭、停办、迁移、转产湖泊周边污染环境的企业"⟩
theorem rule_5f86a9b1f830_20 (e : Evidence) :
    review check_5f86a9b1f830_20 e = .differentLevel ↔
    (e check_5f86a9b1f830_20).area = .yes ∧ ∃ k, (e check_5f86a9b1f830_20).category = some k ∧
      k ∉ check_5f86a9b1f830_20.named := other_level_iff check_5f86a9b1f830_20 e
example : tests check_5f86a9b1f830_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第六条（节选）　市、区人民政府应当为爱卫办配备与其职责相适应的专职工作人员。
层级履行核对
-/
def check_bdb807bda002_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "为爱卫办配备与其职责相适应的专职工作人员"⟩
theorem rule_bdb807bda002_6 (e : Evidence) :
    review check_bdb807bda002_6 e = .differentLevel ↔
    (e check_bdb807bda002_6).area = .yes ∧ ∃ k, (e check_bdb807bda002_6).category = some k ∧
      k ∉ check_bdb807bda002_6.named := other_level_iff check_bdb807bda002_6 e
example : tests check_bdb807bda002_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十条（节选）　市、区人民政府应当将健康理念融入城市规划、市政建设、道路交通、社会保障等各项公共政策，制定健康城市建设规划，实施健康城区项目，开展健康城市建设评价，促进城市规划、建设、管理与公民健康协调发展。
层级履行核对
-/
def check_bdb807bda002_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将健康理念融入城市规划、市政建设、道路交通、社会保障等各项公共政策，制定健康城市建设规划，实施健康城区项目，开展健康城市建设评价，促进城市规划、建设、管理与公民健康协调发展"⟩
theorem rule_bdb807bda002_20 (e : Evidence) :
    review check_bdb807bda002_20 e = .differentLevel ↔
    (e check_bdb807bda002_20).area = .yes ∧ ∃ k, (e check_bdb807bda002_20).category = some k ∧
      k ∉ check_bdb807bda002_20.named := other_level_iff check_bdb807bda002_20 e
example : tests check_bdb807bda002_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十二条（节选）　市、区人民政府应当制订和实施卫生创建计划，发动街道（乡镇）、社区（村）和单位广泛参与卫生创建活动。
层级履行核对
-/
def check_bdb807bda002_32 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "制订和实施卫生创建计划，发动街道（乡镇）、社区（村）和单位广泛参与卫生创建活动"⟩
theorem rule_bdb807bda002_32 (e : Evidence) :
    review check_bdb807bda002_32 e = .differentLevel ↔
    (e check_bdb807bda002_32).area = .yes ∧ ∃ k, (e check_bdb807bda002_32).category = some k ∧
      k ∉ check_bdb807bda002_32.named := other_level_iff check_bdb807bda002_32 e
example : tests check_bdb807bda002_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十八条（节选）　市、区人民政府及其有关部门应当综合运用财政、税收、金融、产业、科技、人才等政策措施，健全知识产权激励和保障机制。
层级履行核对
-/
def check_be4e22bd5afe_48 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "综合运用财政、税收、金融、产业、科技、人才等政策措施，健全知识产权激励和保障机制"⟩
theorem rule_be4e22bd5afe_48 (e : Evidence) :
    review check_be4e22bd5afe_48 e = .differentLevel ↔
    (e check_be4e22bd5afe_48).area = .yes ∧ ∃ k, (e check_be4e22bd5afe_48).category = some k ∧
      k ∉ check_be4e22bd5afe_48.named := other_level_iff check_be4e22bd5afe_48 e
example : tests check_be4e22bd5afe_48 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十七条（节选）　市、区人民政府应当将重大灾害的心理危机干预列入突发公共事件的应急预案，在重大灾害处理过程中，组织开展心理危机干预，降低灾后精神障碍发生率。
层级履行核对
-/
def check_61745e5b11f8_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将重大灾害的心理危机干预列入突发公共事件的应急预案，在重大灾害处理过程中，组织开展心理危机干预，降低灾后精神障碍发生率"⟩
theorem rule_61745e5b11f8_17 (e : Evidence) :
    review check_61745e5b11f8_17 e = .differentLevel ↔
    (e check_61745e5b11f8_17).area = .yes ∧ ∃ k, (e check_61745e5b11f8_17).category = some k ∧
      k ∉ check_61745e5b11f8_17.named := other_level_iff check_61745e5b11f8_17 e
example : tests check_61745e5b11f8_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十九条（节选）　市、区人民政府应当在每年的财政预算中安排专项经费，用于对见义勇为人员的奖励和保护以及开展有关工作。
层级履行核对
-/
def check_1de8a7f27c28_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在每年的财政预算中安排专项经费，用于对见义勇为人员的奖励和保护以及开展有关工作"⟩
theorem rule_1de8a7f27c28_29 (e : Evidence) :
    review check_1de8a7f27c28_29 e = .differentLevel ↔
    (e check_1de8a7f27c28_29).area = .yes ∧ ∃ k, (e check_1de8a7f27c28_29).category = some k ∧
      k ∉ check_1de8a7f27c28_29.named := other_level_iff check_1de8a7f27c28_29 e
example : tests check_1de8a7f27c28_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第十条（节选）　市人民政府有关部门应当通过预算联网监督系统，及时、规范推送宏观经济、财政、税务、金融、审计、社会保障、国有资产等与预算相关的信息。
层级履行核对
-/
def check_335eeeeaddca_10 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "通过预算联网监督系统，及时、规范推送宏观经济、财政、税务、金融、审计、社会保障、国有资产等与预算相关的信息"⟩
theorem rule_335eeeeaddca_10 (e : Evidence) :
    review check_335eeeeaddca_10 e = .differentLevel ↔
    (e check_335eeeeaddca_10).area = .yes ∧ ∃ k, (e check_335eeeeaddca_10).category = some k ∧
      k ∉ check_335eeeeaddca_10.named := other_level_iff check_335eeeeaddca_10 e
example : tests check_335eeeeaddca_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第十一条（节选）　市人民政府应当在其门户网站设立预算公开专栏，依法及时将预算、预算执行、预算调整、决算及相关审计、绩效管理等信息向社会公开。
层级履行核对
-/
def check_335eeeeaddca_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在其门户网站设立预算公开专栏，依法及时将预算、预算执行、预算调整、决算及相关审计、绩效管理等信息向社会公开"⟩
theorem rule_335eeeeaddca_11 (e : Evidence) :
    review check_335eeeeaddca_11 e = .differentLevel ↔
    (e check_335eeeeaddca_11).area = .yes ∧ ∃ k, (e check_335eeeeaddca_11).category = some k ∧
      k ∉ check_335eeeeaddca_11.named := other_level_iff check_335eeeeaddca_11 e
example : tests check_335eeeeaddca_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十条（节选）　市、区人民政府及其有关部门应当为台湾同胞投资者和台湾同胞投资企业的台湾籍员工的子女就学、就业提供便利。
层级履行核对
-/
def check_22888001b60e_30 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "为台湾同胞投资者和台湾同胞投资企业的台湾籍员工的子女就学、就业提供便利"⟩
theorem rule_22888001b60e_30 (e : Evidence) :
    review check_22888001b60e_30 e = .differentLevel ↔
    (e check_22888001b60e_30).area = .yes ∧ ∃ k, (e check_22888001b60e_30).category = some k ∧
      k ∉ check_22888001b60e_30.named := other_level_iff check_22888001b60e_30 e
example : tests check_22888001b60e_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
