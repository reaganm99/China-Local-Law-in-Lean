import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五条（节选）　市人民政府负责南京历史文化名城保护工作，将其纳入本市国民经济和社会发展规划、计划，加大政策支持和资金保障力度。
层级职责核对
-/
def check_9c6f3c48c5e0_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "南京历史文化名城保护工作，将其纳入本市国民经济和社会发展规划、计划，加大政策支持和资金保障力度"⟩
theorem rule_9c6f3c48c5e0_5 (e : Evidence) :
    review check_9c6f3c48c5e0_5 e = .differentLevel ↔
    (e check_9c6f3c48c5e0_5).area = .yes ∧ ∃ k, (e check_9c6f3c48c5e0_5).category = some k ∧
      k ∉ check_9c6f3c48c5e0_5.named := other_level_iff check_9c6f3c48c5e0_5 e
example : tests check_9c6f3c48c5e0_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十三条（节选）　市、区人民政府应当根据经济和社会发展水平逐年增加促进技术转移的经费投入。
层级履行核对
-/
def check_69fd8b4c0f87_33 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据经济和社会发展水平逐年增加促进技术转移的经费投入"⟩
theorem rule_69fd8b4c0f87_33 (e : Evidence) :
    review check_69fd8b4c0f87_33 e = .differentLevel ↔
    (e check_69fd8b4c0f87_33).area = .yes ∧ ∃ k, (e check_69fd8b4c0f87_33).category = some k ∧
      k ∉ check_69fd8b4c0f87_33.named := other_level_iff check_69fd8b4c0f87_33 e
example : tests check_69fd8b4c0f87_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五条（节选）　市、区、县人民政府应当扶持城乡公共客运一体化发展，整合城乡客运资源，优化客运网络衔接，完善配套基础设施，形成城市、县乡、镇村公共汽车以及其他客运服务有机衔接的城乡公共客运体系。
层级履行核对
-/
def check_ea838167428b_5 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "扶持城乡公共客运一体化发展，整合城乡客运资源，优化客运网络衔接，完善配套基础设施，形成城市、县乡、镇村公共汽车以及其他客运服务有机衔接的城乡公共客运体系"⟩
theorem rule_ea838167428b_5 (e : Evidence) :
    review check_ea838167428b_5 e = .differentLevel ↔
    (e check_ea838167428b_5).area = .yes ∧ ∃ k, (e check_ea838167428b_5).category = some k ∧
      k ∉ check_ea838167428b_5.named := other_level_iff check_ea838167428b_5 e
example : tests check_ea838167428b_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第六条（节选）　市、区、县人民政府应当推进公共客运智能化，逐步建立线路运行系统、综合查询系统、服务信息系统，方便公众了解公共客运信息，合理安排出行。
层级履行核对
-/
def check_ea838167428b_6 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "推进公共客运智能化，逐步建立线路运行系统、综合查询系统、服务信息系统，方便公众了解公共客运信息，合理安排出行"⟩
theorem rule_ea838167428b_6 (e : Evidence) :
    review check_ea838167428b_6 e = .differentLevel ↔
    (e check_ea838167428b_6).area = .yes ∧ ∃ k, (e check_ea838167428b_6).category = some k ∧
      k ∉ check_ea838167428b_6.named := other_level_iff check_ea838167428b_6 e
example : tests check_ea838167428b_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第三十四条（节选）　市、区、县人民政府应当根据情况给予相应补偿。
层级履行核对
-/
def check_ea838167428b_34 : Rule :=
  ⟨"市、区、县人民政府", [.city, .county, .district], none, false, .duty, "根据情况给予相应补偿"⟩
theorem rule_ea838167428b_34 (e : Evidence) :
    review check_ea838167428b_34 e = .differentLevel ↔
    (e check_ea838167428b_34).area = .yes ∧ ∃ k, (e check_ea838167428b_34).category = some k ∧
      k ∉ check_ea838167428b_34.named := other_level_iff check_ea838167428b_34 e
example : tests check_ea838167428b_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十条（节选）　市、县、区人民政府应当保障村级动物强制免疫工作条件和业务经费。
层级履行核对
-/
def check_7d869faea8dd_20 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "保障村级动物强制免疫工作条件和业务经费"⟩
theorem rule_7d869faea8dd_20 (e : Evidence) :
    review check_7d869faea8dd_20 e = .differentLevel ↔
    (e check_7d869faea8dd_20).area = .yes ∧ ∃ k, (e check_7d869faea8dd_20).category = some k ∧
      k ∉ check_7d869faea8dd_20.named := other_level_iff check_7d869faea8dd_20 e
example : tests check_7d869faea8dd_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第八条（节选）　市、区人民政府应当为南京大屠杀幸存者提供生活帮助，鼓励社会各界以各种方式关爱幸存者。
层级履行核对
-/
def check_b818cb4a569f_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "为南京大屠杀幸存者提供生活帮助，鼓励社会各界以各种方式关爱幸存者"⟩
theorem rule_b818cb4a569f_8 (e : Evidence) :
    review check_b818cb4a569f_8 e = .differentLevel ↔
    (e check_b818cb4a569f_8).area = .yes ∧ ∃ k, (e check_b818cb4a569f_8).category = some k ∧
      k ∉ check_b818cb4a569f_8.named := other_level_iff check_b818cb4a569f_8 e
example : tests check_b818cb4a569f_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十三条（节选）　市、区人民政府应当以青少年学生为重点，普及南京大屠杀史实，加强爱国主义教育，培育和践行社会主义核心价值观。
层级履行核对
-/
def check_b818cb4a569f_33 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "以青少年学生为重点，普及南京大屠杀史实，加强爱国主义教育，培育和践行社会主义核心价值观"⟩
theorem rule_b818cb4a569f_33 (e : Evidence) :
    review check_b818cb4a569f_33 e = .differentLevel ↔
    (e check_b818cb4a569f_33).area = .yes ∧ ∃ k, (e check_b818cb4a569f_33).category = some k ∧
      k ∉ check_b818cb4a569f_33.named := other_level_iff check_b818cb4a569f_33 e
example : tests check_b818cb4a569f_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十五条（节选）　市人民政府应当根据国家和省有关规定，将本行政区域重点大气污染物排放总量控制指标分解落实到企业事业单位和其他生产经营者并向社会公布。
层级履行核对
-/
def check_7be9f2a3a457_15 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据国家和省有关规定，将本行政区域重点大气污染物排放总量控制指标分解落实到企业事业单位和其他生产经营者并向社会公布"⟩
theorem rule_7be9f2a3a457_15 (e : Evidence) :
    review check_7be9f2a3a457_15 e = .differentLevel ↔
    (e check_7be9f2a3a457_15).area = .yes ∧ ∃ k, (e check_7be9f2a3a457_15).category = some k ∧
      k ∉ check_7be9f2a3a457_15.named := other_level_iff check_7be9f2a3a457_15 e
example : tests check_7be9f2a3a457_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十一条（节选）　市、区人民政府应当将乡村旅游与新农村建设以及美丽乡村、特色小镇、田园综合体建设有机结合，统筹项目规划，加强乡村旅游道路、停车场、通讯网络、给（排）水、环境卫生、消防、绿化以及其他基础设施和公共服务设施建设，推动乡村旅游可持续发展。
层级履行核对
-/
def check_f4392cc579cb_41 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将乡村旅游与新农村建设以及美丽乡村、特色小镇、田园综合体建设有机结合，统筹项目规划，加强乡村旅游道路、停车场、通讯网络、给（排）水、环境卫生、消防、绿化以及其他基础设施和公共服务设施建设，推动乡村旅游可持续发展"⟩
theorem rule_f4392cc579cb_41 (e : Evidence) :
    review check_f4392cc579cb_41 e = .differentLevel ↔
    (e check_f4392cc579cb_41).area = .yes ∧ ∃ k, (e check_f4392cc579cb_41).category = some k ∧
      k ∉ check_f4392cc579cb_41.named := other_level_iff check_f4392cc579cb_41 e
example : tests check_f4392cc579cb_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四条（节选）　市、区人民政府负责本行政区域的未成年人保护工作，制定未成年人保护发展规划，并将其纳入地区经济和社会发展规划以及年度计划。
层级职责核对
-/
def check_5e2eff7eb2ce_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .assignment, "本行政区域的未成年人保护工作，制定未成年人保护发展规划，并将其纳入地区经济和社会发展规划以及年度计划"⟩
theorem rule_5e2eff7eb2ce_4 (e : Evidence) :
    review check_5e2eff7eb2ce_4 e = .differentLevel ↔
    (e check_5e2eff7eb2ce_4).area = .yes ∧ ∃ k, (e check_5e2eff7eb2ce_4).category = some k ∧
      k ∉ check_5e2eff7eb2ce_4.named := other_level_iff check_5e2eff7eb2ce_4 e
example : tests check_5e2eff7eb2ce_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五条（节选）　市、区人民政府应当扶持未成年人保护公益性、专业性社会服务组织，将困境未成年人救助帮扶社会工作纳入政府购买服务的范围。
层级履行核对
-/
def check_5e2eff7eb2ce_5 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "扶持未成年人保护公益性、专业性社会服务组织，将困境未成年人救助帮扶社会工作纳入政府购买服务的范围"⟩
theorem rule_5e2eff7eb2ce_5 (e : Evidence) :
    review check_5e2eff7eb2ce_5 e = .differentLevel ↔
    (e check_5e2eff7eb2ce_5).area = .yes ∧ ∃ k, (e check_5e2eff7eb2ce_5).category = some k ∧
      k ∉ check_5e2eff7eb2ce_5.named := other_level_iff check_5e2eff7eb2ce_5 e
example : tests check_5e2eff7eb2ce_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十一条（节选）　区人民政府应当采用先进适用的污水处理技术，对未纳入污水管网的农村生活污水进行治理。
层级履行核对
-/
def check_ef787242ea2c_21 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "采用先进适用的污水处理技术，对未纳入污水管网的农村生活污水进行治理"⟩
theorem rule_ef787242ea2c_21 (e : Evidence) :
    review check_ef787242ea2c_21 e = .differentLevel ↔
    (e check_ef787242ea2c_21).area = .yes ∧ ∃ k, (e check_ef787242ea2c_21).category = some k ∧
      k ∉ check_ef787242ea2c_21.named := other_level_iff check_ef787242ea2c_21 e
example : tests check_ef787242ea2c_21 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十四条（节选）　市、区人民政府应当严格水资源管理，实施用水总量控制、水域纳污总量控制、用水效率控制，实现水资源可持续利用。
层级履行核对
-/
def check_ef787242ea2c_34 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "严格水资源管理，实施用水总量控制、水域纳污总量控制、用水效率控制，实现水资源可持续利用"⟩
theorem rule_ef787242ea2c_34 (e : Evidence) :
    review check_ef787242ea2c_34 e = .differentLevel ↔
    (e check_ef787242ea2c_34).area = .yes ∧ ∃ k, (e check_ef787242ea2c_34).category = some k ∧
      k ∉ check_ef787242ea2c_34.named := other_level_iff check_ef787242ea2c_34 e
example : tests check_ef787242ea2c_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十三条（节选）　市、区人民政府应当根据实际情况及时启动应急预案，采取有效措施，保障供水安全。
层级履行核对
-/
def check_ef787242ea2c_43 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据实际情况及时启动应急预案，采取有效措施，保障供水安全"⟩
theorem rule_ef787242ea2c_43 (e : Evidence) :
    review check_ef787242ea2c_43 e = .differentLevel ↔
    (e check_ef787242ea2c_43).area = .yes ∧ ∃ k, (e check_ef787242ea2c_43).category = some k ∧
      k ∉ check_ef787242ea2c_43.named := other_level_iff check_ef787242ea2c_43 e
example : tests check_ef787242ea2c_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十五条（节选）　市、区（县）人民政府应当划拨专项资金，用于奖励在预防职务犯罪工作中有突出贡献的单位和个人。
层级履行核对
-/
def check_05ec6cf29c2d_25 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "划拨专项资金，用于奖励在预防职务犯罪工作中有突出贡献的单位和个人"⟩
theorem rule_05ec6cf29c2d_25 (e : Evidence) :
    review check_05ec6cf29c2d_25 e = .differentLevel ↔
    (e check_05ec6cf29c2d_25).area = .yes ∧ ∃ k, (e check_05ec6cf29c2d_25).category = some k ∧
      k ∉ check_05ec6cf29c2d_25.named := other_level_iff check_05ec6cf29c2d_25 e
example : tests check_05ec6cf29c2d_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
