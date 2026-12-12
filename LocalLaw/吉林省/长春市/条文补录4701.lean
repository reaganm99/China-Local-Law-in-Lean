import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四条（节选）　市、县（市）区人民政府应当组织、推动和落实本行政区域内乡村振兴促进工作，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴监督检查、考核评价和工作年度报告制度。
层级履行核对
-/
def check_d99aee4c0f45_4 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织、推动和落实本行政区域内乡村振兴促进工作，将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴监督检查、考核评价和工作年度报告制度"⟩
theorem rule_d99aee4c0f45_4 (e : Evidence) :
    review check_d99aee4c0f45_4 e = .differentLevel ↔
    (e check_d99aee4c0f45_4).area = .yes ∧ ∃ k, (e check_d99aee4c0f45_4).category = some k ∧
      k ∉ check_d99aee4c0f45_4.named := other_level_iff check_d99aee4c0f45_4 e
example : tests check_d99aee4c0f45_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第七条（节选）　市、县（市）区人民政府应当对在乡村振兴促进工作中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
层级履行核对
-/
def check_d99aee4c0f45_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在乡村振兴促进工作中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励"⟩
theorem rule_d99aee4c0f45_7 (e : Evidence) :
    review check_d99aee4c0f45_7 e = .differentLevel ↔
    (e check_d99aee4c0f45_7).area = .yes ∧ ∃ k, (e check_d99aee4c0f45_7).category = some k ∧
      k ∉ check_d99aee4c0f45_7.named := other_level_iff check_d99aee4c0f45_7 e
example : tests check_d99aee4c0f45_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十二条（节选）　市、县（市）区人民政府应当大力推进农业机械化，增加对农机事业投入，鼓励农业机械生产研发，落实农机购置补贴政策，推广粮食生产机械化技术，鼓励使用绿色、智能、高效农业机械设备，推进粮食生产全过程、全领域机械化，提高粮食生产效率。
层级履行核对
-/
def check_d99aee4c0f45_12 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力推进农业机械化，增加对农机事业投入，鼓励农业机械生产研发，落实农机购置补贴政策，推广粮食生产机械化技术，鼓励使用绿色、智能、高效农业机械设备，推进粮食生产全过程、全领域机械化，提高粮食生产效率"⟩
theorem rule_d99aee4c0f45_12 (e : Evidence) :
    review check_d99aee4c0f45_12 e = .differentLevel ↔
    (e check_d99aee4c0f45_12).area = .yes ∧ ∃ k, (e check_d99aee4c0f45_12).category = some k ∧
      k ∉ check_d99aee4c0f45_12.named := other_level_iff check_d99aee4c0f45_12 e
example : tests check_d99aee4c0f45_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十三条（节选）　市、县（市）区人民政府应当引导和支持农村集体经济组织、农民专业合作社、家庭农场、涉农企业、供销合作社、物流企业等开展农资供应、土地托管、农机作业、科技服务、统防统治、烘干收储等农业社会化服务，完善面向小农户的社会化服务体系，促进小农户和现代农业发展有机衔接。
层级履行核对
-/
def check_d99aee4c0f45_23 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "引导和支持农村集体经济组织、农民专业合作社、家庭农场、涉农企业、供销合作社、物流企业等开展农资供应、土地托管、农机作业、科技服务、统防统治、烘干收储等农业社会化服务，完善面向小农户的社会化服务体系，促进小农户和现代农业发展有机衔接"⟩
theorem rule_d99aee4c0f45_23 (e : Evidence) :
    review check_d99aee4c0f45_23 e = .differentLevel ↔
    (e check_d99aee4c0f45_23).area = .yes ∧ ∃ k, (e check_d99aee4c0f45_23).category = some k ∧
      k ∉ check_d99aee4c0f45_23.named := other_level_iff check_d99aee4c0f45_23 e
example : tests check_d99aee4c0f45_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十四条（节选）　市、县（市）区人民政府应当全面深化农村改革。
层级履行核对
-/
def check_d99aee4c0f45_54 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "全面深化农村改革"⟩
theorem rule_d99aee4c0f45_54 (e : Evidence) :
    review check_d99aee4c0f45_54 e = .differentLevel ↔
    (e check_d99aee4c0f45_54).area = .yes ∧ ∃ k, (e check_d99aee4c0f45_54).category = some k ∧
      k ∉ check_d99aee4c0f45_54.named := other_level_iff check_d99aee4c0f45_54 e
example : tests check_d99aee4c0f45_54 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十二条（节选）　市、县（市）区人民政府应当设立产业紧缺人才编制池，提供产业紧缺人才事业编制，专门用于为本市科技含量高、设备工艺先进、管理体系完善、市场竞争力强的企业发展招聘紧缺人才。
层级履行核对
-/
def check_fd0676113048_12 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立产业紧缺人才编制池，提供产业紧缺人才事业编制，专门用于为本市科技含量高、设备工艺先进、管理体系完善、市场竞争力强的企业发展招聘紧缺人才"⟩
theorem rule_fd0676113048_12 (e : Evidence) :
    review check_fd0676113048_12 e = .differentLevel ↔
    (e check_fd0676113048_12).area = .yes ∧ ∃ k, (e check_fd0676113048_12).category = some k ∧
      k ∉ check_fd0676113048_12.named := other_level_iff check_fd0676113048_12 e
example : tests check_fd0676113048_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第二十一条（节选）　市、县（市）区人民政府应当大力发展基础教育，优化配置教育资源，建立健全教育体系，提高人才培养质量。
层级履行核对
-/
def check_fd0676113048_21 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力发展基础教育，优化配置教育资源，建立健全教育体系，提高人才培养质量"⟩
theorem rule_fd0676113048_21 (e : Evidence) :
    review check_fd0676113048_21 e = .differentLevel ↔
    (e check_fd0676113048_21).area = .yes ∧ ∃ k, (e check_fd0676113048_21).category = some k ∧
      k ∉ check_fd0676113048_21.named := other_level_iff check_fd0676113048_21 e
example : tests check_fd0676113048_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十二条（节选）　市、县（市）区人民政府应当营造尊重人才、求贤若渴的社会环境，公正平等、竞争择优的制度环境，待遇适当、保障有力的生活环境，为人才钻研业务创造良好条件，在全社会营造鼓励大胆创新、勇于创新、包容创新的良好氛围。
层级履行核对
-/
def check_fd0676113048_52 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "营造尊重人才、求贤若渴的社会环境，公正平等、竞争择优的制度环境，待遇适当、保障有力的生活环境，为人才钻研业务创造良好条件，在全社会营造鼓励大胆创新、勇于创新、包容创新的良好氛围"⟩
theorem rule_fd0676113048_52 (e : Evidence) :
    review check_fd0676113048_52 e = .differentLevel ↔
    (e check_fd0676113048_52).area = .yes ∧ ∃ k, (e check_fd0676113048_52).category = some k ∧
      k ∉ check_fd0676113048_52.named := other_level_iff check_fd0676113048_52 e
example : tests check_fd0676113048_52 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十四条（节选）　市、县（市）区人民政府应当开通人才服务专线，宣传人才发展法律法规和政策，对人才提出的需求建立按责转办、限时办结、逐一反馈、回访督导办理机制。
层级履行核对
-/
def check_fd0676113048_54 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "开通人才服务专线，宣传人才发展法律法规和政策，对人才提出的需求建立按责转办、限时办结、逐一反馈、回访督导办理机制"⟩
theorem rule_fd0676113048_54 (e : Evidence) :
    review check_fd0676113048_54 e = .differentLevel ↔
    (e check_fd0676113048_54).area = .yes ∧ ∃ k, (e check_fd0676113048_54).category = some k ∧
      k ∉ check_fd0676113048_54.named := other_level_iff check_fd0676113048_54 e
example : tests check_fd0676113048_54 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十三条（节选）　市人民政府有关部门应当将处理情况及时报告财政经济委员会。
层级履行核对
-/
def check_ba56b5dabdff_43 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "将处理情况及时报告财政经济委员会"⟩
theorem rule_ba56b5dabdff_43 (e : Evidence) :
    review check_ba56b5dabdff_43 e = .differentLevel ↔
    (e check_ba56b5dabdff_43).area = .yes ∧ ∃ k, (e check_ba56b5dabdff_43).category = some k ∧
      k ∉ check_ba56b5dabdff_43.named := other_level_iff check_ba56b5dabdff_43 e
example : tests check_ba56b5dabdff_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十条（节选）　市、县（市）区人民政府及其有关部门应当按照最大限度利企便民原则梳理可采取告知承诺制方式的政务服务事项，明确承诺的具体内容、要求以及违反承诺应承担的法律责任，细化办事承诺方式和承诺事项监管细则，并向社会公布。
层级履行核对
-/
def check_45549668c7df_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照最大限度利企便民原则梳理可采取告知承诺制方式的政务服务事项，明确承诺的具体内容、要求以及违反承诺应承担的法律责任，细化办事承诺方式和承诺事项监管细则，并向社会公布"⟩
theorem rule_45549668c7df_30 (e : Evidence) :
    review check_45549668c7df_30 e = .differentLevel ↔
    (e check_45549668c7df_30).area = .yes ∧ ∃ k, (e check_45549668c7df_30).category = some k ∧
      k ∉ check_45549668c7df_30.named := other_level_iff check_45549668c7df_30 e
example : tests check_45549668c7df_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十九条（节选）　市、县（市）区人民政府及其有关部门应当完善对经营主体创新创业的扶持激励政策，统筹安排各类支持创新创业的资金，加强各类创业孵化基地、科技孵化器和众创空间建设，完善配套服务，降低经营主体创新创业成本。
层级履行核对
-/
def check_45549668c7df_49 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "完善对经营主体创新创业的扶持激励政策，统筹安排各类支持创新创业的资金，加强各类创业孵化基地、科技孵化器和众创空间建设，完善配套服务，降低经营主体创新创业成本"⟩
theorem rule_45549668c7df_49 (e : Evidence) :
    review check_45549668c7df_49 e = .differentLevel ↔
    (e check_45549668c7df_49).area = .yes ∧ ∃ k, (e check_45549668c7df_49).category = some k ∧
      k ∉ check_45549668c7df_49.named := other_level_iff check_45549668c7df_49 e
example : tests check_45549668c7df_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十六条（节选）　市、县（市）区人民政府及其有关部门应当树立企业家先进典型，弘扬优秀企业家精神，培养优秀企业家队伍，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，增强企业家的荣誉感和社会价值感。
层级履行核对
-/
def check_45549668c7df_56 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "树立企业家先进典型，弘扬优秀企业家精神，培养优秀企业家队伍，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，增强企业家的荣誉感和社会价值感"⟩
theorem rule_45549668c7df_56 (e : Evidence) :
    review check_45549668c7df_56 e = .differentLevel ↔
    (e check_45549668c7df_56).area = .yes ∧ ∃ k, (e check_45549668c7df_56).category = some k ∧
      k ∉ check_45549668c7df_56.named := other_level_iff check_45549668c7df_56 e
example : tests check_45549668c7df_56 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当营造企业家健康成长环境，激发和保护企业家精神，加强优秀企业家培育，激励中小企业高质量发展。
层级履行核对
-/
def check_4fb0b796d6ac_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "营造企业家健康成长环境，激发和保护企业家精神，加强优秀企业家培育，激励中小企业高质量发展"⟩
theorem rule_4fb0b796d6ac_7 (e : Evidence) :
    review check_4fb0b796d6ac_7 e = .differentLevel ↔
    (e check_4fb0b796d6ac_7).area = .yes ∧ ∃ k, (e check_4fb0b796d6ac_7).category = some k ∧
      k ∉ check_4fb0b796d6ac_7.named := other_level_iff check_4fb0b796d6ac_7 e
example : tests check_4fb0b796d6ac_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十一条（节选）　市、县（市）区人民政府及其有关部门应当落实省人民政府中小企业信贷激励机制，运用信贷风险补偿、增信、贴息等方式，鼓励和引导金融机构调整信贷结构，创新信贷产品，减少贷款附加费用，加大对小型微型企业的信贷支持。
层级履行核对
-/
def check_4fb0b796d6ac_11 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "落实省人民政府中小企业信贷激励机制，运用信贷风险补偿、增信、贴息等方式，鼓励和引导金融机构调整信贷结构，创新信贷产品，减少贷款附加费用，加大对小型微型企业的信贷支持"⟩
theorem rule_4fb0b796d6ac_11 (e : Evidence) :
    review check_4fb0b796d6ac_11 e = .differentLevel ↔
    (e check_4fb0b796d6ac_11).area = .yes ∧ ∃ k, (e check_4fb0b796d6ac_11).category = some k ∧
      k ∉ check_4fb0b796d6ac_11.named := other_level_iff check_4fb0b796d6ac_11 e
example : tests check_4fb0b796d6ac_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十三条（节选）　市、县（市）区人民政府应当加强中小企业上市资源培育工作，引导和支持符合条件的中小企业在境内外证券交易所上市，或者在全国中小企业股份转让系统、区域性股权市场挂牌，通过发行股票、债券和资产证券化等方式进行直接融资。
层级履行核对
-/
def check_4fb0b796d6ac_13 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强中小企业上市资源培育工作，引导和支持符合条件的中小企业在境内外证券交易所上市，或者在全国中小企业股份转让系统、区域性股权市场挂牌，通过发行股票、债券和资产证券化等方式进行直接融资"⟩
theorem rule_4fb0b796d6ac_13 (e : Evidence) :
    review check_4fb0b796d6ac_13 e = .differentLevel ↔
    (e check_4fb0b796d6ac_13).area = .yes ∧ ∃ k, (e check_4fb0b796d6ac_13).category = some k ∧
      k ∉ check_4fb0b796d6ac_13.named := other_level_iff check_4fb0b796d6ac_13 e
example : tests check_4fb0b796d6ac_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十五条（节选）　市、县（市）区人民政府应当制定和完善创业扶持政策，建立健全促进创业、带动就业的保障制度，建立创业信息资源库，定期向社会发布创业信息，加强创业指导和服务，降低创业成本。
层级履行核对
-/
def check_4fb0b796d6ac_15 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定和完善创业扶持政策，建立健全促进创业、带动就业的保障制度，建立创业信息资源库，定期向社会发布创业信息，加强创业指导和服务，降低创业成本"⟩
theorem rule_4fb0b796d6ac_15 (e : Evidence) :
    review check_4fb0b796d6ac_15 e = .differentLevel ↔
    (e check_4fb0b796d6ac_15).area = .yes ∧ ∃ k, (e check_4fb0b796d6ac_15).category = some k ∧
      k ∉ check_4fb0b796d6ac_15.named := other_level_iff check_4fb0b796d6ac_15 e
example : tests check_4fb0b796d6ac_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十一条（节选）　市、县（市）区人民政府应当按照国家有关规定，通过加强采购需求管理，落实预留采购份额、价格评审优惠、优先采购等措施，提高中小企业在政府采购中的份额，支持中小企业发展。
层级履行核对
-/
def check_4fb0b796d6ac_31 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照国家有关规定，通过加强采购需求管理，落实预留采购份额、价格评审优惠、优先采购等措施，提高中小企业在政府采购中的份额，支持中小企业发展"⟩
theorem rule_4fb0b796d6ac_31 (e : Evidence) :
    review check_4fb0b796d6ac_31 e = .differentLevel ↔
    (e check_4fb0b796d6ac_31).area = .yes ∧ ∃ k, (e check_4fb0b796d6ac_31).category = some k ∧
      k ∉ check_4fb0b796d6ac_31.named := other_level_iff check_4fb0b796d6ac_31 e
example : tests check_4fb0b796d6ac_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当对推动全民健身活动的开展做出贡献的组织和个人给予表彰、奖励。
层级履行核对
-/
def check_a12901c45cbf_31 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对推动全民健身活动的开展做出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_a12901c45cbf_31 (e : Evidence) :
    review check_a12901c45cbf_31 e = .differentLevel ↔
    (e check_a12901c45cbf_31).area = .yes ∧ ∃ k, (e check_a12901c45cbf_31).category = some k ∧
      k ∉ check_a12901c45cbf_31.named := other_level_iff check_a12901c45cbf_31 e
example : tests check_a12901c45cbf_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第七条（节选）　市、区人民政府应当对在公园事业发展中做出显著成绩的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_5dd8178d2b35_7 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在公园事业发展中做出显著成绩的单位和个人，给予表彰和奖励"⟩
theorem rule_5dd8178d2b35_7 (e : Evidence) :
    review check_5dd8178d2b35_7 e = .differentLevel ↔
    (e check_5dd8178d2b35_7).area = .yes ∧ ∃ k, (e check_5dd8178d2b35_7).category = some k ∧
      k ∉ check_5dd8178d2b35_7.named := other_level_iff check_5dd8178d2b35_7 e
example : tests check_5dd8178d2b35_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十九条（节选）　市、县（市）区人民政府应当发展老年人助浴服务。
层级履行核对
-/
def check_1f7058b70cb9_29 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发展老年人助浴服务"⟩
theorem rule_1f7058b70cb9_29 (e : Evidence) :
    review check_1f7058b70cb9_29 e = .differentLevel ↔
    (e check_1f7058b70cb9_29).area = .yes ∧ ∃ k, (e check_1f7058b70cb9_29).category = some k ∧
      k ∉ check_1f7058b70cb9_29.named := other_level_iff check_1f7058b70cb9_29 e
example : tests check_1f7058b70cb9_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第五条（节选）　市、县（市）、区人民政府应当设立农业机械化专项资金，并根据农业机械化发展需要，逐步增加。
层级履行核对
-/
def check_9a302beea501_5 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立农业机械化专项资金，并根据农业机械化发展需要，逐步增加"⟩
theorem rule_9a302beea501_5 (e : Evidence) :
    review check_9a302beea501_5 e = .differentLevel ↔
    (e check_9a302beea501_5).area = .yes ∧ ∃ k, (e check_9a302beea501_5).category = some k ∧
      k ∉ check_9a302beea501_5.named := other_level_iff check_9a302beea501_5 e
example : tests check_9a302beea501_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门应当对在农村供水工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
层级履行核对
-/
def check_6c3174938729_8 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在农村供水工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励"⟩
theorem rule_6c3174938729_8 (e : Evidence) :
    review check_6c3174938729_8 e = .differentLevel ↔
    (e check_6c3174938729_8).area = .yes ∧ ∃ k, (e check_6c3174938729_8).category = some k ∧
      k ∉ check_6c3174938729_8.named := other_level_iff check_6c3174938729_8 e
example : tests check_6c3174938729_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十四条（节选）　市、县（市）区人民政府应当对历史文化遗产制定产业引导政策，扶持和培育老字号、非物质文化遗产代表性项目，以及承载历史文化价值的商业、产业等，支持发展文化旅游、文化创意等多样化特色产业。
层级履行核对
-/
def check_f7ea3c4dc2b8_44 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对历史文化遗产制定产业引导政策，扶持和培育老字号、非物质文化遗产代表性项目，以及承载历史文化价值的商业、产业等，支持发展文化旅游、文化创意等多样化特色产业"⟩
theorem rule_f7ea3c4dc2b8_44 (e : Evidence) :
    review check_f7ea3c4dc2b8_44 e = .differentLevel ↔
    (e check_f7ea3c4dc2b8_44).area = .yes ∧ ∃ k, (e check_f7ea3c4dc2b8_44).category = some k ∧
      k ∉ check_f7ea3c4dc2b8_44.named := other_level_iff check_f7ea3c4dc2b8_44 e
example : tests check_f7ea3c4dc2b8_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十条（节选）　市、县（市）区人民政府及其有关部门应当对在社区治理中做出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
层级履行核对
-/
def check_913c11d90d70_10 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在社区治理中做出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励"⟩
theorem rule_913c11d90d70_10 (e : Evidence) :
    review check_913c11d90d70_10 e = .differentLevel ↔
    (e check_913c11d90d70_10).area = .yes ∧ ∃ k, (e check_913c11d90d70_10).category = some k ∧
      k ∉ check_913c11d90d70_10.named := other_level_iff check_913c11d90d70_10 e
example : tests check_913c11d90d70_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十八条（节选）　市、县（市）区人民政府应当完善社会力量参与社区治理激励政策，建立社区与社会工作者、社区社会组织、社区志愿者、社会慈善资源联动机制，积极构建社区治理多元参与格局。
层级履行核对
-/
def check_913c11d90d70_28 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善社会力量参与社区治理激励政策，建立社区与社会工作者、社区社会组织、社区志愿者、社会慈善资源联动机制，积极构建社区治理多元参与格局"⟩
theorem rule_913c11d90d70_28 (e : Evidence) :
    review check_913c11d90d70_28 e = .differentLevel ↔
    (e check_913c11d90d70_28).area = .yes ∧ ∃ k, (e check_913c11d90d70_28).category = some k ∧
      k ∉ check_913c11d90d70_28.named := other_level_iff check_913c11d90d70_28 e
example : tests check_913c11d90d70_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第四条（节选）　市、县（市）区人民政府应当重视和加强妇女权益保障工作，采取必要措施，落实男女平等基本国策，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
层级履行核对
-/
def check_9f45e7c83c59_4 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重视和加强妇女权益保障工作，采取必要措施，落实男女平等基本国策，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益"⟩
theorem rule_9f45e7c83c59_4 (e : Evidence) :
    review check_9f45e7c83c59_4 e = .differentLevel ↔
    (e check_9f45e7c83c59_4).area = .yes ∧ ∃ k, (e check_9f45e7c83c59_4).category = some k ∧
      k ∉ check_9f45e7c83c59_4.named := other_level_iff check_9f45e7c83c59_4 e
example : tests check_9f45e7c83c59_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十六条（节选）　市、县（市）区人民政府应当采取措施对就业困难妇女提供扶持和帮助。
层级履行核对
-/
def check_9f45e7c83c59_26 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施对就业困难妇女提供扶持和帮助"⟩
theorem rule_9f45e7c83c59_26 (e : Evidence) :
    review check_9f45e7c83c59_26 e = .differentLevel ↔
    (e check_9f45e7c83c59_26).area = .yes ∧ ∃ k, (e check_9f45e7c83c59_26).category = some k ∧
      k ∉ check_9f45e7c83c59_26.named := other_level_iff check_9f45e7c83c59_26 e
example : tests check_9f45e7c83c59_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十条（节选）　市、县（市）区人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，支持和促进托育服务普惠体系建设。
层级履行核对
-/
def check_9f45e7c83c59_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合采取规划、土地、住房、财政、金融、人才等措施，支持和促进托育服务普惠体系建设"⟩
theorem rule_9f45e7c83c59_30 (e : Evidence) :
    review check_9f45e7c83c59_30 e = .differentLevel ↔
    (e check_9f45e7c83c59_30).area = .yes ∧ ∃ k, (e check_9f45e7c83c59_30).category = some k ∧
      k ∉ check_9f45e7c83c59_30.named := other_level_iff check_9f45e7c83c59_30 e
example : tests check_9f45e7c83c59_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十六条（节选）　市、县（市）区人民政府和有关部门应当对适龄女性开展恋爱、婚姻、育儿、家庭教育领域的知识普及和政策宣传，引导树立正确的恋爱观、婚姻观、生育观、家庭观。
层级履行核对
-/
def check_9f45e7c83c59_36 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对适龄女性开展恋爱、婚姻、育儿、家庭教育领域的知识普及和政策宣传，引导树立正确的恋爱观、婚姻观、生育观、家庭观"⟩
theorem rule_9f45e7c83c59_36 (e : Evidence) :
    review check_9f45e7c83c59_36 e = .differentLevel ↔
    (e check_9f45e7c83c59_36).area = .yes ∧ ∃ k, (e check_9f45e7c83c59_36).category = some k ∧
      k ∉ check_9f45e7c83c59_36.named := other_level_iff check_9f45e7c83c59_36 e
example : tests check_9f45e7c83c59_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十六条（节选）　市、县（市）、区人民政府应当教育各民族干部、群众正确称谓少数民族，相互尊重民族风俗习惯。
层级履行核对
-/
def check_0f14257b68c7_16 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "教育各民族干部、群众正确称谓少数民族，相互尊重民族风俗习惯"⟩
theorem rule_0f14257b68c7_16 (e : Evidence) :
    review check_0f14257b68c7_16 e = .differentLevel ↔
    (e check_0f14257b68c7_16).area = .yes ∧ ∃ k, (e check_0f14257b68c7_16).category = some k ∧
      k ∉ check_0f14257b68c7_16.named := other_level_iff check_0f14257b68c7_16 e
example : tests check_0f14257b68c7_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当有计划地组织少数民族开展具有民族特点的传统体育活动，培养少数民族体育人才。
层级履行核对
-/
def check_0f14257b68c7_31 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "有计划地组织少数民族开展具有民族特点的传统体育活动，培养少数民族体育人才"⟩
theorem rule_0f14257b68c7_31 (e : Evidence) :
    review check_0f14257b68c7_31 e = .differentLevel ↔
    (e check_0f14257b68c7_31).area = .yes ∧ ∃ k, (e check_0f14257b68c7_31).category = some k ∧
      k ∉ check_0f14257b68c7_31.named := other_level_iff check_0f14257b68c7_31 e
example : tests check_0f14257b68c7_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十一条（节选）　市、县（市）人民政府应当自文物保护单位公布之日起一年内，划定公布本级文物保护单位的保护范围，做出标志说明，建立记录档案，设置专门机构或者指定专人负责管理。
层级履行核对
-/
def check_5308d29a92f2_11 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "自文物保护单位公布之日起一年内，划定公布本级文物保护单位的保护范围，做出标志说明，建立记录档案，设置专门机构或者指定专人负责管理"⟩
theorem rule_5308d29a92f2_11 (e : Evidence) :
    review check_5308d29a92f2_11 e = .differentLevel ↔
    (e check_5308d29a92f2_11).area = .yes ∧ ∃ k, (e check_5308d29a92f2_11).category = some k ∧
      k ∉ check_5308d29a92f2_11.named := other_level_iff check_5308d29a92f2_11 e
example : tests check_5308d29a92f2_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十三条（节选）　市、县（市）区人民政府应当根据当地旅游业发展情况，在年度财政预算中安排旅游产业发展引导资金，支持旅游业发展。
层级履行核对
-/
def check_a355a167776d_13 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据当地旅游业发展情况，在年度财政预算中安排旅游产业发展引导资金，支持旅游业发展"⟩
theorem rule_a355a167776d_13 (e : Evidence) :
    review check_a355a167776d_13 e = .differentLevel ↔
    (e check_a355a167776d_13).area = .yes ∧ ∃ k, (e check_a355a167776d_13).category = some k ∧
      k ∉ check_a355a167776d_13.named := other_level_iff check_a355a167776d_13 e
example : tests check_a355a167776d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十四条（节选）　市、县（市）区人民政府应当按照旅游发展规划，在年度土地供应计划中统筹安排旅游业发展用地，保障旅游重大、重点项目用地需求。
层级履行核对
-/
def check_a355a167776d_14 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照旅游发展规划，在年度土地供应计划中统筹安排旅游业发展用地，保障旅游重大、重点项目用地需求"⟩
theorem rule_a355a167776d_14 (e : Evidence) :
    review check_a355a167776d_14 e = .differentLevel ↔
    (e check_a355a167776d_14).area = .yes ∧ ∃ k, (e check_a355a167776d_14).category = some k ∧
      k ∉ check_a355a167776d_14.named := other_level_iff check_a355a167776d_14 e
example : tests check_a355a167776d_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十五条（节选）　市、县（市）区人民政府应当对涉及景区的道路交通、公共安全、环境卫生、供水供电、自然环境和文化遗产保护等旅游基础设施和公共服务设施的建设资金给予支持。
层级履行核对
-/
def check_a355a167776d_15 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对涉及景区的道路交通、公共安全、环境卫生、供水供电、自然环境和文化遗产保护等旅游基础设施和公共服务设施的建设资金给予支持"⟩
theorem rule_a355a167776d_15 (e : Evidence) :
    review check_a355a167776d_15 e = .differentLevel ↔
    (e check_a355a167776d_15).area = .yes ∧ ∃ k, (e check_a355a167776d_15).category = some k ∧
      k ∉ check_a355a167776d_15.named := other_level_iff check_a355a167776d_15 e
example : tests check_a355a167776d_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十八条（节选）　市、县（市）区人民政府应当制定并组织实施有利于旅游业持续健康发展的产业政策，促进旅游与农业、工业、商业、体育、科技、文化、教育和卫生等领域的融合，培育旅游新业态，实现旅游业与相关产业融合发展。
层级履行核对
-/
def check_a355a167776d_18 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并组织实施有利于旅游业持续健康发展的产业政策，促进旅游与农业、工业、商业、体育、科技、文化、教育和卫生等领域的融合，培育旅游新业态，实现旅游业与相关产业融合发展"⟩
theorem rule_a355a167776d_18 (e : Evidence) :
    review check_a355a167776d_18 e = .differentLevel ↔
    (e check_a355a167776d_18).area = .yes ∧ ∃ k, (e check_a355a167776d_18).category = some k ∧
      k ∉ check_a355a167776d_18.named := other_level_iff check_a355a167776d_18 e
example : tests check_a355a167776d_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十一条（节选）　市、县（市）区人民政府应当利用历史文化街区、工商业遗址、老字号店铺、历史风貌建筑等具有地方特色和历史文化内涵的场所，开发文化旅游项目和产品。
层级履行核对
-/
def check_a355a167776d_31 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用历史文化街区、工商业遗址、老字号店铺、历史风貌建筑等具有地方特色和历史文化内涵的场所，开发文化旅游项目和产品"⟩
theorem rule_a355a167776d_31 (e : Evidence) :
    review check_a355a167776d_31 e = .differentLevel ↔
    (e check_a355a167776d_31).area = .yes ∧ ∃ k, (e check_a355a167776d_31).category = some k ∧
      k ∉ check_a355a167776d_31.named := other_level_iff check_a355a167776d_31 e
example : tests check_a355a167776d_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十三条（节选）　市、县（市）区人民政府应当完善连接市区、景区、旅游集聚区、交通集散枢纽的快速交通网络，组织开通连接旅游度假区、主要景区和乡村旅游重点村的公交路线或者旅游专线。
层级履行核对
-/
def check_a355a167776d_43 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善连接市区、景区、旅游集聚区、交通集散枢纽的快速交通网络，组织开通连接旅游度假区、主要景区和乡村旅游重点村的公交路线或者旅游专线"⟩
theorem rule_a355a167776d_43 (e : Evidence) :
    review check_a355a167776d_43 e = .differentLevel ↔
    (e check_a355a167776d_43).area = .yes ∧ ∃ k, (e check_a355a167776d_43).category = some k ∧
      k ∉ check_a355a167776d_43.named := other_level_iff check_a355a167776d_43 e
example : tests check_a355a167776d_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第九条（节选）　市、县（市）区人民政府应当组织有关部门，按照全省无疫区建设规划编制本行政区域的无疫区建设规划，报省人民政府备案。
层级履行核对
-/
def check_415d0b1a74dd_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，按照全省无疫区建设规划编制本行政区域的无疫区建设规划，报省人民政府备案"⟩
theorem rule_415d0b1a74dd_9 (e : Evidence) :
    review check_415d0b1a74dd_9 e = .differentLevel ↔
    (e check_415d0b1a74dd_9).area = .yes ∧ ∃ k, (e check_415d0b1a74dd_9).category = some k ∧
      k ∉ check_415d0b1a74dd_9.named := other_level_iff check_415d0b1a74dd_9 e
example : tests check_415d0b1a74dd_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第五条（节选）　市、县（市）、区人民政府应当重视并且加强档案安全保护工作，建立健全档案机构，统筹安排档案安全保护工作所需的经费。
层级履行核对
-/
def check_9ee2f44c6a15_5 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重视并且加强档案安全保护工作，建立健全档案机构，统筹安排档案安全保护工作所需的经费"⟩
theorem rule_9ee2f44c6a15_5 (e : Evidence) :
    review check_9ee2f44c6a15_5 e = .differentLevel ↔
    (e check_9ee2f44c6a15_5).area = .yes ∧ ∃ k, (e check_9ee2f44c6a15_5).category = some k ∧
      k ∉ check_9ee2f44c6a15_5.named := other_level_iff check_9ee2f44c6a15_5 e
example : tests check_9ee2f44c6a15_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十三条（节选）　县级以上人民政府负责对本行政区域内的森林、林木、林地登记造册，发放林权证书。
层级职责核对
-/
def check_08b28a7c83e7_23 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "对本行政区域内的森林、林木、林地登记造册，发放林权证书"⟩
theorem rule_08b28a7c83e7_23 (e : Evidence) :
    review check_08b28a7c83e7_23 e = .differentLevel ↔
    (e check_08b28a7c83e7_23).area = .yes ∧ ∃ k, (e check_08b28a7c83e7_23).category = some k ∧
      k ∉ check_08b28a7c83e7_23.named := other_level_iff check_08b28a7c83e7_23 e
example : tests check_08b28a7c83e7_23 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十三条（节选）　市、县（市）区人民政府应当组织气象等有关部门，根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案。
层级履行核对
-/
def check_496f77c7568f_13 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织气象等有关部门，根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案"⟩
theorem rule_496f77c7568f_13 (e : Evidence) :
    review check_496f77c7568f_13 e = .differentLevel ↔
    (e check_496f77c7568f_13).area = .yes ∧ ∃ k, (e check_496f77c7568f_13).category = some k ∧
      k ∉ check_496f77c7568f_13.named := other_level_iff check_496f77c7568f_13 e
example : tests check_496f77c7568f_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十五条（节选）　市、县（市）区人民政府及其有关部门应当组织居民委员会、村民委员会和相关单位确定专职或者兼职人员，协助有关部门开展气象灾害预警信息的接收和传播、本区域气象灾情以及特殊天气现象的收集和报告、气象灾害防御知识宣传普及、应急联络、灾情调查等工作。
层级履行核对
-/
def check_496f77c7568f_15 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "组织居民委员会、村民委员会和相关单位确定专职或者兼职人员，协助有关部门开展气象灾害预警信息的接收和传播、本区域气象灾情以及特殊天气现象的收集和报告、气象灾害防御知识宣传普及、应急联络、灾情调查等工作"⟩
theorem rule_496f77c7568f_15 (e : Evidence) :
    review check_496f77c7568f_15 e = .differentLevel ↔
    (e check_496f77c7568f_15).area = .yes ∧ ∃ k, (e check_496f77c7568f_15).category = some k ∧
      k ∉ check_496f77c7568f_15.named := other_level_iff check_496f77c7568f_15 e
example : tests check_496f77c7568f_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十三条（节选）　市、县（市）区人民政府应当整合气象灾害监测信息网络，实现跨地区、跨部门的气象灾害监测信息共享。
层级履行核对
-/
def check_496f77c7568f_33 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合气象灾害监测信息网络，实现跨地区、跨部门的气象灾害监测信息共享"⟩
theorem rule_496f77c7568f_33 (e : Evidence) :
    review check_496f77c7568f_33 e = .differentLevel ↔
    (e check_496f77c7568f_33).area = .yes ∧ ∃ k, (e check_496f77c7568f_33).category = some k ∧
      k ∉ check_496f77c7568f_33.named := other_level_iff check_496f77c7568f_33 e
example : tests check_496f77c7568f_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十条（节选）　市、县（市）区人民政府应当根据确定的应急响应级别，组织有关部门和单位，调动应急救援队伍和社会力量，及时采取相应的应急处置措施。
层级履行核对
-/
def check_496f77c7568f_40 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据确定的应急响应级别，组织有关部门和单位，调动应急救援队伍和社会力量，及时采取相应的应急处置措施"⟩
theorem rule_496f77c7568f_40 (e : Evidence) :
    review check_496f77c7568f_40 e = .differentLevel ↔
    (e check_496f77c7568f_40).area = .yes ∧ ∃ k, (e check_496f77c7568f_40).category = some k ∧
      k ∉ check_496f77c7568f_40.named := other_level_iff check_496f77c7568f_40 e
example : tests check_496f77c7568f_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十五条（节选）　市、县（市）区人民政府应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害应急响应级别，或者宣布解除应急响应，停止执行采取的相应应急处置措施。
层级履行核对
-/
def check_496f77c7568f_45 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害应急响应级别，或者宣布解除应急响应，停止执行采取的相应应急处置措施"⟩
theorem rule_496f77c7568f_45 (e : Evidence) :
    review check_496f77c7568f_45 e = .differentLevel ↔
    (e check_496f77c7568f_45).area = .yes ∧ ∃ k, (e check_496f77c7568f_45).category = some k ∧
      k ∉ check_496f77c7568f_45.named := other_level_iff check_496f77c7568f_45 e
example : tests check_496f77c7568f_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十二条（节选）　市、县（市）区人民政府应当采取相应的政策措施，通过政府和社会资本合作、投资补助、政府购买服务、特许经营、承包经营、租赁经营等方式，鼓励和引导社会资本参与生活垃圾源头减量和分类投放、收集、运输和处置。
层级履行核对
-/
def check_37a5d2476fb6_12 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取相应的政策措施，通过政府和社会资本合作、投资补助、政府购买服务、特许经营、承包经营、租赁经营等方式，鼓励和引导社会资本参与生活垃圾源头减量和分类投放、收集、运输和处置"⟩
theorem rule_37a5d2476fb6_12 (e : Evidence) :
    review check_37a5d2476fb6_12 e = .differentLevel ↔
    (e check_37a5d2476fb6_12).area = .yes ∧ ∃ k, (e check_37a5d2476fb6_12).category = some k ∧
      k ∉ check_37a5d2476fb6_12.named := other_level_iff check_37a5d2476fb6_12 e
example : tests check_37a5d2476fb6_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十八条（节选）　市、县（市）区人民政府应当建立和完善与生活垃圾分类相衔接的终端处置设施。
层级履行核对
-/
def check_37a5d2476fb6_18 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立和完善与生活垃圾分类相衔接的终端处置设施"⟩
theorem rule_37a5d2476fb6_18 (e : Evidence) :
    review check_37a5d2476fb6_18 e = .differentLevel ↔
    (e check_37a5d2476fb6_18).area = .yes ∧ ∃ k, (e check_37a5d2476fb6_18).category = some k ∧
      k ∉ check_37a5d2476fb6_18.named := other_level_iff check_37a5d2476fb6_18 e
example : tests check_37a5d2476fb6_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十四条（节选）　市、县（市）区人民政府应当遵循资源节约、环境保护与生产生活安全性原则，制定有利于生活垃圾源头减量的政策和措施，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生，遵守生活垃圾分类管理规定，分类投放生活垃圾。
层级履行核对
-/
def check_37a5d2476fb6_34 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "遵循资源节约、环境保护与生产生活安全性原则，制定有利于生活垃圾源头减量的政策和措施，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生，遵守生活垃圾分类管理规定，分类投放生活垃圾"⟩
theorem rule_37a5d2476fb6_34 (e : Evidence) :
    review check_37a5d2476fb6_34 e = .differentLevel ↔
    (e check_37a5d2476fb6_34).area = .yes ∧ ∃ k, (e check_37a5d2476fb6_34).category = some k ∧
      k ∉ check_37a5d2476fb6_34.named := other_level_iff check_37a5d2476fb6_34 e
example : tests check_37a5d2476fb6_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第九条（节选）　市、县（市）区人民政府应当优化科技创新空间布局，集聚创新资源，推动长春科技创新城建设。
层级履行核对
-/
def check_61cff7ee9619_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化科技创新空间布局，集聚创新资源，推动长春科技创新城建设"⟩
theorem rule_61cff7ee9619_9 (e : Evidence) :
    review check_61cff7ee9619_9 e = .differentLevel ↔
    (e check_61cff7ee9619_9).area = .yes ∧ ∃ k, (e check_61cff7ee9619_9).category = some k ∧
      k ∉ check_61cff7ee9619_9.named := other_level_iff check_61cff7ee9619_9 e
example : tests check_61cff7ee9619_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十条（节选）　市、县（市）区人民政府应当支持科技成果转化载体建设，支持综合性和专业性中试基地建设，为科技成果实现工业化、商品化、规模化提供投产前试验或者试生产服务，支持建设科技成果转化示范基地和园区，促进科技成果转移转化及产业化。
层级履行核对
-/
def check_61cff7ee9619_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持科技成果转化载体建设，支持综合性和专业性中试基地建设，为科技成果实现工业化、商品化、规模化提供投产前试验或者试生产服务，支持建设科技成果转化示范基地和园区，促进科技成果转移转化及产业化"⟩
theorem rule_61cff7ee9619_30 (e : Evidence) :
    review check_61cff7ee9619_30 e = .differentLevel ↔
    (e check_61cff7ee9619_30).area = .yes ∧ ∃ k, (e check_61cff7ee9619_30).category = some k ∧
      k ∉ check_61cff7ee9619_30.named := other_level_iff check_61cff7ee9619_30 e
example : tests check_61cff7ee9619_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十八条（节选）　市、县（市）区人民政府应当鼓励和支持企业建立或者联合建立科技创新基地、研发机构、新型研发机构、技术创新联盟，在技术攻关、成果转化、平台建设、人才培养、标准制定等方面形成创新合力。
层级履行核对
-/
def check_61cff7ee9619_38 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和支持企业建立或者联合建立科技创新基地、研发机构、新型研发机构、技术创新联盟，在技术攻关、成果转化、平台建设、人才培养、标准制定等方面形成创新合力"⟩
theorem rule_61cff7ee9619_38 (e : Evidence) :
    review check_61cff7ee9619_38 e = .differentLevel ↔
    (e check_61cff7ee9619_38).area = .yes ∧ ∃ k, (e check_61cff7ee9619_38).category = some k ∧
      k ∉ check_61cff7ee9619_38.named := other_level_iff check_61cff7ee9619_38 e
example : tests check_61cff7ee9619_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十四条（节选）　市、县（市）区人民政府应当尊重科技人才成长规律，推进人才强市战略实施，制定科技人才队伍建设规划，健全科技人才培养、引进、使用、评价、激励等机制。
层级履行核对
-/
def check_61cff7ee9619_44 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "尊重科技人才成长规律，推进人才强市战略实施，制定科技人才队伍建设规划，健全科技人才培养、引进、使用、评价、激励等机制"⟩
theorem rule_61cff7ee9619_44 (e : Evidence) :
    review check_61cff7ee9619_44 e = .differentLevel ↔
    (e check_61cff7ee9619_44).area = .yes ∧ ∃ k, (e check_61cff7ee9619_44).category = some k ∧
      k ∉ check_61cff7ee9619_44.named := other_level_iff check_61cff7ee9619_44 e
example : tests check_61cff7ee9619_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十二条（节选）　市、县（市）区人民政府应当通过建立科技贷款风险财政有限补偿制度以及知识产权质押融资风险分担机制等方式，充分发挥现有政策性担保资金的作用，扶持担保机构为企业的科技创新活动提供担保。
层级履行核对
-/
def check_61cff7ee9619_62 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过建立科技贷款风险财政有限补偿制度以及知识产权质押融资风险分担机制等方式，充分发挥现有政策性担保资金的作用，扶持担保机构为企业的科技创新活动提供担保"⟩
theorem rule_61cff7ee9619_62 (e : Evidence) :
    review check_61cff7ee9619_62 e = .differentLevel ↔
    (e check_61cff7ee9619_62).area = .yes ∧ ∃ k, (e check_61cff7ee9619_62).category = some k ∧
      k ∉ check_61cff7ee9619_62.named := other_level_iff check_61cff7ee9619_62 e
example : tests check_61cff7ee9619_62 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第七条（节选）　市、县（市）区人民政府及有关部门应当对维护老年人合法权益、发展老龄事业和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家和省有关规定给予表彰和奖励。
层级履行核对
-/
def check_9463d9cc8fa7_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对维护老年人合法权益、发展老龄事业和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家和省有关规定给予表彰和奖励"⟩
theorem rule_9463d9cc8fa7_7 (e : Evidence) :
    review check_9463d9cc8fa7_7 e = .differentLevel ↔
    (e check_9463d9cc8fa7_7).area = .yes ∧ ∃ k, (e check_9463d9cc8fa7_7).category = some k ∧
      k ∉ check_9463d9cc8fa7_7.named := other_level_iff check_9463d9cc8fa7_7 e
example : tests check_9463d9cc8fa7_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十八条（节选）　市、县（市）区人民政府及其有关部门应当对有关单位及其工作人员履行老年人权益保障职责和义务的情况进行监督检查。
层级履行核对
-/
def check_9463d9cc8fa7_48 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对有关单位及其工作人员履行老年人权益保障职责和义务的情况进行监督检查"⟩
theorem rule_9463d9cc8fa7_48 (e : Evidence) :
    review check_9463d9cc8fa7_48 e = .differentLevel ↔
    (e check_9463d9cc8fa7_48).area = .yes ∧ ∃ k, (e check_9463d9cc8fa7_48).category = some k ∧
      k ∉ check_9463d9cc8fa7_48.named := other_level_iff check_9463d9cc8fa7_48 e
example : tests check_9463d9cc8fa7_48 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第八条（节选）　市、县（市）区人民政府应当对在节约用水工作中成绩显著的单位和个人，按照国家和省的规定给予表彰和奖励。
层级履行核对
-/
def check_3cc866b87cd9_8 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在节约用水工作中成绩显著的单位和个人，按照国家和省的规定给予表彰和奖励"⟩
theorem rule_3cc866b87cd9_8 (e : Evidence) :
    review check_3cc866b87cd9_8 e = .differentLevel ↔
    (e check_3cc866b87cd9_8).area = .yes ∧ ∃ k, (e check_3cc866b87cd9_8).category = some k ∧
      k ∉ check_3cc866b87cd9_8.named := other_level_iff check_3cc866b87cd9_8 e
example : tests check_3cc866b87cd9_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十一条（节选）　市、县（市）区人民政府应当将节约用水工作纳入政府工作目标责任制，对重要节水指标和重点建设任务，逐级逐部门落实工作责任，实行节水绩效考核制度，建立健全部门联动协调机制。
层级履行核对
-/
def check_3cc866b87cd9_41 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将节约用水工作纳入政府工作目标责任制，对重要节水指标和重点建设任务，逐级逐部门落实工作责任，实行节水绩效考核制度，建立健全部门联动协调机制"⟩
theorem rule_3cc866b87cd9_41 (e : Evidence) :
    review check_3cc866b87cd9_41 e = .differentLevel ↔
    (e check_3cc866b87cd9_41).area = .yes ∧ ∃ k, (e check_3cc866b87cd9_41).category = some k ∧
      k ∉ check_3cc866b87cd9_41.named := other_level_iff check_3cc866b87cd9_41 e
example : tests check_3cc866b87cd9_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第五条（节选）　市、县（市）区人民政府应当围绕群众诉求、重点工作、联合执法、应急处置等反映集中、难以解决的事项，建立街道办事处与职能部门协调联动的工作机制，向基层放权赋能，为街道办事处开展工作提供支持。
层级履行核对
-/
def check_f05c7bb461dc_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕群众诉求、重点工作、联合执法、应急处置等反映集中、难以解决的事项，建立街道办事处与职能部门协调联动的工作机制，向基层放权赋能，为街道办事处开展工作提供支持"⟩
theorem rule_f05c7bb461dc_5 (e : Evidence) :
    review check_f05c7bb461dc_5 e = .differentLevel ↔
    (e check_f05c7bb461dc_5).area = .yes ∧ ∃ k, (e check_f05c7bb461dc_5).category = some k ∧
      k ∉ check_f05c7bb461dc_5.named := other_level_iff check_f05c7bb461dc_5 e
example : tests check_f05c7bb461dc_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十三条（节选）　市、县（市）区人民政府及其有关部门应当健全野生动物保护执法管理体制，明确执法责任主体，落实执法管理责任，加强协调配合，加大监督检查和责任追究力度，严格查处违法行为。
层级履行核对
-/
def check_0c94c44f86b9_33 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "健全野生动物保护执法管理体制，明确执法责任主体，落实执法管理责任，加强协调配合，加大监督检查和责任追究力度，严格查处违法行为"⟩
theorem rule_0c94c44f86b9_33 (e : Evidence) :
    review check_0c94c44f86b9_33 e = .differentLevel ↔
    (e check_0c94c44f86b9_33).area = .yes ∧ ∃ k, (e check_0c94c44f86b9_33).category = some k ∧
      k ∉ check_0c94c44f86b9_33.named := other_level_iff check_0c94c44f86b9_33 e
example : tests check_0c94c44f86b9_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
