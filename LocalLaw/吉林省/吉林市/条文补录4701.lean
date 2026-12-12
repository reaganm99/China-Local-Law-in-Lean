import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十三条（节选）　县（市、区）人民政府应当结合城镇老旧小区改造工程，完善配套基础设施和公共服务设施，改善提升老旧小区居住环境。
层级履行核对
-/
def check_8b1d0031dabf_33 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "结合城镇老旧小区改造工程，完善配套基础设施和公共服务设施，改善提升老旧小区居住环境"⟩
theorem rule_8b1d0031dabf_33 (e : Evidence) :
    review check_8b1d0031dabf_33 e = .differentLevel ↔
    (e check_8b1d0031dabf_33).area = .yes ∧ ∃ k, (e check_8b1d0031dabf_33).category = some k ∧
      k ∉ check_8b1d0031dabf_33.named := other_level_iff check_8b1d0031dabf_33 e
example : tests check_8b1d0031dabf_33 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第四条（节选）　市人民政府负责编制、执行本市国民经济和社会发展计划，编制计划调整方案。
层级职责核对
-/
def check_23b58d4111ba_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "编制、执行本市国民经济和社会发展计划，编制计划调整方案"⟩
theorem rule_23b58d4111ba_4 (e : Evidence) :
    review check_23b58d4111ba_4 e = .differentLevel ↔
    (e check_23b58d4111ba_4).area = .yes ∧ ∃ k, (e check_23b58d4111ba_4).category = some k ∧
      k ∉ check_23b58d4111ba_4.named := other_level_iff check_23b58d4111ba_4 e
example : tests check_23b58d4111ba_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十八条（节选）　市人民政府应当在每年第三季度内，向市人民代表大会常务委员会报告国民经济和社会发展计划执行情况；
层级履行核对
-/
def check_23b58d4111ba_18 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在每年第三季度内，向市人民代表大会常务委员会报告国民经济和社会发展计划执行情况"⟩
theorem rule_23b58d4111ba_18 (e : Evidence) :
    review check_23b58d4111ba_18 e = .differentLevel ↔
    (e check_23b58d4111ba_18).area = .yes ∧ ∃ k, (e check_23b58d4111ba_18).category = some k ∧
      k ∉ check_23b58d4111ba_18.named := other_level_iff check_23b58d4111ba_18 e
example : tests check_23b58d4111ba_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第十八条（节选）　市人民政府可以将哈达湾老工业区、吉林石化公司厂址等工业遗产资源较为丰富的区域划定为工业遗产保护区，选择核心区域集中进行整体保护利用。
层级权限核对
-/
def check_a215fae0fbd1_18 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "将哈达湾老工业区、吉林石化公司厂址等工业遗产资源较为丰富的区域划定为工业遗产保护区，选择核心区域集中进行整体保护利用"⟩
theorem rule_a215fae0fbd1_18 (e : Evidence) :
    review check_a215fae0fbd1_18 e = .differentLevel ↔
    (e check_a215fae0fbd1_18).area = .yes ∧ ∃ k, (e check_a215fae0fbd1_18).category = some k ∧
      k ∉ check_a215fae0fbd1_18.named := other_level_iff check_a215fae0fbd1_18 e
example : tests check_a215fae0fbd1_18 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第六条（节选）　市人民政府应当在适当地点设定公共文明祭祀场所，完善文明祭祀的设施和途径。
层级履行核对
-/
def check_2c90b9e5672d_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在适当地点设定公共文明祭祀场所，完善文明祭祀的设施和途径"⟩
theorem rule_2c90b9e5672d_6 (e : Evidence) :
    review check_2c90b9e5672d_6 e = .differentLevel ↔
    (e check_2c90b9e5672d_6).area = .yes ∧ ∃ k, (e check_2c90b9e5672d_6).category = some k ∧
      k ∉ check_2c90b9e5672d_6.named := other_level_iff check_2c90b9e5672d_6 e
example : tests check_2c90b9e5672d_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十三条（节选）　市、县（市）区人民政府及其有关部门应当按照法律、法规或者国家和省的有关规定，对文明行为促进工作中表现突出的单位和个人予以表彰奖励。
层级履行核对
-/
def check_043e2d3e4340_13 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照法律、法规或者国家和省的有关规定，对文明行为促进工作中表现突出的单位和个人予以表彰奖励"⟩
theorem rule_043e2d3e4340_13 (e : Evidence) :
    review check_043e2d3e4340_13 e = .differentLevel ↔
    (e check_043e2d3e4340_13).area = .yes ∧ ∃ k, (e check_043e2d3e4340_13).category = some k ∧
      k ∉ check_043e2d3e4340_13.named := other_level_iff check_043e2d3e4340_13 e
example : tests check_043e2d3e4340_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内的森林资源管理工作，实行森林资源管理任期目标考核及主要指标年度考核制度。
层级职责核对
-/
def check_ccb04b3dc651_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的森林资源管理工作，实行森林资源管理任期目标考核及主要指标年度考核制度"⟩
theorem rule_ccb04b3dc651_4 (e : Evidence) :
    review check_ccb04b3dc651_4 e = .differentLevel ↔
    (e check_ccb04b3dc651_4).area = .yes ∧ ∃ k, (e check_ccb04b3dc651_4).category = some k ∧
      k ∉ check_ccb04b3dc651_4.named := other_level_iff check_ccb04b3dc651_4 e
example : tests check_ccb04b3dc651_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第九条（节选）　市、县级人民政府应当引导和支持科学技术型中小企业技术创新。
层级履行核对
-/
def check_86bf61c1e355_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "引导和支持科学技术型中小企业技术创新"⟩
theorem rule_86bf61c1e355_9 (e : Evidence) :
    review check_86bf61c1e355_9 e = .differentLevel ↔
    (e check_86bf61c1e355_9).area = .yes ∧ ∃ k, (e check_86bf61c1e355_9).category = some k ∧
      k ∉ check_86bf61c1e355_9.named := other_level_iff check_86bf61c1e355_9 e
example : tests check_86bf61c1e355_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十九条（节选）　市、县级人民政府应当鼓励国（域）内外组织或者个人在本市设立科学技术奖励基金。
层级履行核对
-/
def check_86bf61c1e355_49 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励国（域）内外组织或者个人在本市设立科学技术奖励基金"⟩
theorem rule_86bf61c1e355_49 (e : Evidence) :
    review check_86bf61c1e355_49 e = .differentLevel ↔
    (e check_86bf61c1e355_49).area = .yes ∧ ∃ k, (e check_86bf61c1e355_49).category = some k ∧
      k ∉ check_86bf61c1e355_49.named := other_level_iff check_86bf61c1e355_49 e
example : tests check_86bf61c1e355_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
