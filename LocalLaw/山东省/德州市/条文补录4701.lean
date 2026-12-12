import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当以企业和个人需求为导向，围绕办理需求大、关联度强、办理频率高的事项，推进政务服务网上办、掌上办、自助办、智能办，实现办事渠道多样化、办事方式便捷化、办事过程极简化；
层级履行核对
-/
def check_8c5dca763ec2_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "以企业和个人需求为导向，围绕办理需求大、关联度强、办理频率高的事项，推进政务服务网上办、掌上办、自助办、智能办，实现办事渠道多样化、办事方式便捷化、办事过程极简化"⟩
theorem rule_8c5dca763ec2_23 (e : Evidence) :
    review check_8c5dca763ec2_23 e = .differentLevel ↔
    (e check_8c5dca763ec2_23).area = .yes ∧ ∃ k, (e check_8c5dca763ec2_23).category = some k ∧
      k ∉ check_8c5dca763ec2_23.named := other_level_iff check_8c5dca763ec2_23 e
example : tests check_8c5dca763ec2_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当根据优化营商环境工作需要，依照法定权限和程序及时制定有关政府规章、行政规范性文件。
层级履行核对
-/
def check_8c5dca763ec2_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据优化营商环境工作需要，依照法定权限和程序及时制定有关政府规章、行政规范性文件"⟩
theorem rule_8c5dca763ec2_33 (e : Evidence) :
    review check_8c5dca763ec2_33 e = .differentLevel ↔
    (e check_8c5dca763ec2_33).area = .yes ∧ ∃ k, (e check_8c5dca763ec2_33).category = some k ∧
      k ∉ check_8c5dca763ec2_33.named := other_level_iff check_8c5dca763ec2_33 e
example : tests check_8c5dca763ec2_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十二条（节选）　市、县（市、区）人民政府及其有关部门应当依托12345政务服务便民热线、一体化政务服务平台等，受理社会各界对损害营商环境行为的投诉举报，建立投诉举报事项核查机制，认真核查投诉举报事项，在规定时限内办理完毕并回复。
层级履行核对
-/
def check_8c5dca763ec2_42 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依托12345政务服务便民热线、一体化政务服务平台等，受理社会各界对损害营商环境行为的投诉举报，建立投诉举报事项核查机制，认真核查投诉举报事项，在规定时限内办理完毕并回复"⟩
theorem rule_8c5dca763ec2_42 (e : Evidence) :
    review check_8c5dca763ec2_42 e = .differentLevel ↔
    (e check_8c5dca763ec2_42).area = .yes ∧ ∃ k, (e check_8c5dca763ec2_42).category = some k ∧
      k ∉ check_8c5dca763ec2_42.named := other_level_iff check_8c5dca763ec2_42 e
example : tests check_8c5dca763ec2_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三十条（节选）　市、县（市、区）人民政府应当设立供热政策性补贴资金，专项用于补贴延长采暖供热期限、供热企业成本与价格倒挂亏损、供热系统节能和环保改造、旧住宅区供热设施改造等。
层级履行核对
-/
def check_43aa2e61ea56_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立供热政策性补贴资金，专项用于补贴延长采暖供热期限、供热企业成本与价格倒挂亏损、供热系统节能和环保改造、旧住宅区供热设施改造等"⟩
theorem rule_43aa2e61ea56_30 (e : Evidence) :
    review check_43aa2e61ea56_30 e = .differentLevel ↔
    (e check_43aa2e61ea56_30).area = .yes ∧ ∃ k, (e check_43aa2e61ea56_30).category = some k ∧
      k ∉ check_43aa2e61ea56_30.named := other_level_iff check_43aa2e61ea56_30 e
example : tests check_43aa2e61ea56_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据养犬管理工作需要，按照合理布局、规范管理的原则，规划设立犬只收容场所，收容救助留检无主犬、走失犬和没收、送交的犬只。
层级履行核对
-/
def check_8d0b85326c95_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据养犬管理工作需要，按照合理布局、规范管理的原则，规划设立犬只收容场所，收容救助留检无主犬、走失犬和没收、送交的犬只"⟩
theorem rule_8d0b85326c95_31 (e : Evidence) :
    review check_8d0b85326c95_31 e = .differentLevel ↔
    (e check_8d0b85326c95_31).area = .yes ∧ ∃ k, (e check_8d0b85326c95_31).category = some k ∧
      k ∉ check_8d0b85326c95_31.named := other_level_iff check_8d0b85326c95_31 e
example : tests check_8d0b85326c95_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当积极培育发展社区居家养老服务组织，支持社区居家养老服务组织跨地区、规模化、专业化发展，支持家政服务、物业服务企业拓展服务领域，开展社区居家养老服务。
层级履行核对
-/
def check_ea2533851d58_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极培育发展社区居家养老服务组织，支持社区居家养老服务组织跨地区、规模化、专业化发展，支持家政服务、物业服务企业拓展服务领域，开展社区居家养老服务"⟩
theorem rule_ea2533851d58_21 (e : Evidence) :
    review check_ea2533851d58_21 e = .differentLevel ↔
    (e check_ea2533851d58_21).area = .yes ∧ ∃ k, (e check_ea2533851d58_21).category = some k ∧
      k ∉ check_ea2533851d58_21.named := other_level_iff check_ea2533851d58_21 e
example : tests check_ea2533851d58_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当通过补贴、补助、购买服务等方式，优先保障经济困难的高龄独居、失能或者部分失能、计划生育特殊家庭、农村留守等老年人的社区居家养老服务需求。
层级履行核对
-/
def check_ea2533851d58_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过补贴、补助、购买服务等方式，优先保障经济困难的高龄独居、失能或者部分失能、计划生育特殊家庭、农村留守等老年人的社区居家养老服务需求"⟩
theorem rule_ea2533851d58_22 (e : Evidence) :
    review check_ea2533851d58_22 e = .differentLevel ↔
    (e check_ea2533851d58_22).area = .yes ∧ ∃ k, (e check_ea2533851d58_22).category = some k ∧
      k ∉ check_ea2533851d58_22.named := other_level_iff check_ea2533851d58_22 e
example : tests check_ea2533851d58_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将农村养老服务纳入乡村振兴战略，发挥政府主导作用，全面推进以区域性养老机构为中心、以互助养老服务设施为网点的农村养老服务体系建设，不断扩大农村养老服务供给。
层级履行核对
-/
def check_ea2533851d58_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将农村养老服务纳入乡村振兴战略，发挥政府主导作用，全面推进以区域性养老机构为中心、以互助养老服务设施为网点的农村养老服务体系建设，不断扩大农村养老服务供给"⟩
theorem rule_ea2533851d58_34 (e : Evidence) :
    review check_ea2533851d58_34 e = .differentLevel ↔
    (e check_ea2533851d58_34).area = .yes ∧ ∃ k, (e check_ea2533851d58_34).category = some k ∧
      k ∉ check_ea2533851d58_34.named := other_level_iff check_ea2533851d58_34 e
example : tests check_ea2533851d58_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当建立专业社会工作人才引入机制，鼓励在养老服务组织中开发设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作。
层级履行核对
-/
def check_ea2533851d58_51 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立专业社会工作人才引入机制，鼓励在养老服务组织中开发设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作"⟩
theorem rule_ea2533851d58_51 (e : Evidence) :
    review check_ea2533851d58_51 e = .differentLevel ↔
    (e check_ea2533851d58_51).area = .yes ∧ ∃ k, (e check_ea2533851d58_51).category = some k ∧
      k ∉ check_ea2533851d58_51.named := other_level_iff check_ea2533851d58_51 e
example : tests check_ea2533851d58_51 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立和完善与经济社会发展水平以及城乡供水事业发展要求相适应的资金投入机制，加大政府财政投入，拓展融资渠道，募集建设资金。
层级履行核对
-/
def check_85f4f6db0340_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立和完善与经济社会发展水平以及城乡供水事业发展要求相适应的资金投入机制，加大政府财政投入，拓展融资渠道，募集建设资金"⟩
theorem rule_85f4f6db0340_17 (e : Evidence) :
    review check_85f4f6db0340_17 e = .differentLevel ↔
    (e check_85f4f6db0340_17).area = .yes ∧ ∃ k, (e check_85f4f6db0340_17).category = some k ∧
      k ∉ check_85f4f6db0340_17.named := other_level_iff check_85f4f6db0340_17 e
example : tests check_85f4f6db0340_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十四条（节选）　市、县（市、区）人民政府应当依法合理划定、公布文物保护单位的保护范围和建设控制地带，设立保护标志、埋设保护界桩，建立记录档案，确定保护管理责任人。
层级履行核对
-/
def check_493a620375db_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法合理划定、公布文物保护单位的保护范围和建设控制地带，设立保护标志、埋设保护界桩，建立记录档案，确定保护管理责任人"⟩
theorem rule_493a620375db_14 (e : Evidence) :
    review check_493a620375db_14 e = .differentLevel ↔
    (e check_493a620375db_14).area = .yes ∧ ∃ k, (e check_493a620375db_14).category = some k ∧
      k ∉ check_493a620375db_14.named := other_level_iff check_493a620375db_14 e
example : tests check_493a620375db_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强对具有较高历史文化价值或者鲜明地域特色的乡土建筑、工业遗产、农业遗产、商业老字号、文化线路、文化景观、传统村落等的普查，编制保护名录，划定保护范围，纳入文物保护专项规划。
层级履行核对
-/
def check_493a620375db_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强对具有较高历史文化价值或者鲜明地域特色的乡土建筑、工业遗产、农业遗产、商业老字号、文化线路、文化景观、传统村落等的普查，编制保护名录，划定保护范围，纳入文物保护专项规划"⟩
theorem rule_493a620375db_25 (e : Evidence) :
    review check_493a620375db_25 e = .differentLevel ↔
    (e check_493a620375db_25).area = .yes ∧ ∃ k, (e check_493a620375db_25).category = some k ∧
      k ∉ check_493a620375db_25.named := other_level_iff check_493a620375db_25 e
example : tests check_493a620375db_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
