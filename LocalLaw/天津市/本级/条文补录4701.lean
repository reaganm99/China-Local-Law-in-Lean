import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十一条（节选）　市人民政府及其有关部门应当根据自贸试验区改革创新需要，依法向自贸试验区下放市级经济管理权限和市人民政府确定的其他管理权限。
层级履行核对
-/
def check_fa197034e485_11 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), true, .duty, "根据自贸试验区改革创新需要，依法向自贸试验区下放市级经济管理权限和市人民政府确定的其他管理权限"⟩
theorem rule_fa197034e485_11 (e : Evidence) :
    review check_fa197034e485_11 e = .differentLevel ↔
    (e check_fa197034e485_11).area = .yes ∧ ∃ k, (e check_fa197034e485_11).category = some k ∧
      k ∉ check_fa197034e485_11.named := other_level_iff check_fa197034e485_11 e
example : tests check_fa197034e485_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十六条（节选）　市人民政府有关部门应当支持科技保险、互联网银行等金融持牌机构和创业投资机构在示范区注册或者设立分支机构，支持在科技金融产品、服务模式等方面的创新。
层级履行核对
-/
def check_3a3560ea55e1_26 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "支持科技保险、互联网银行等金融持牌机构和创业投资机构在示范区注册或者设立分支机构，支持在科技金融产品、服务模式等方面的创新"⟩
theorem rule_3a3560ea55e1_26 (e : Evidence) :
    review check_3a3560ea55e1_26 e = .differentLevel ↔
    (e check_3a3560ea55e1_26).area = .yes ∧ ∃ k, (e check_3a3560ea55e1_26).category = some k ∧
      k ∉ check_3a3560ea55e1_26.named := other_level_iff check_3a3560ea55e1_26 e
example : tests check_3a3560ea55e1_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十五条（节选）　乡镇人民政府应当指导和支持农村基层群众性自治组织依法制定村规民约，健全村民委员会民主决策机制和村务公开制度，促进农村基层群众性自治组织规范化、制度化建设，增强村民自我管理、自我教育、自我服务、自我监督能力。
层级履行核对
-/
def check_a8975c7c9aa4_45 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "指导和支持农村基层群众性自治组织依法制定村规民约，健全村民委员会民主决策机制和村务公开制度，促进农村基层群众性自治组织规范化、制度化建设，增强村民自我管理、自我教育、自我服务、自我监督能力"⟩
theorem rule_a8975c7c9aa4_45 (e : Evidence) :
    review check_a8975c7c9aa4_45 e = .differentLevel ↔
    (e check_a8975c7c9aa4_45).area = .yes ∧ ∃ k, (e check_a8975c7c9aa4_45).category = some k ∧
      k ∉ check_a8975c7c9aa4_45.named := other_level_iff check_a8975c7c9aa4_45 e
example : tests check_a8975c7c9aa4_45 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十四条（节选）　市和区人民政府应当完善就业扶持政策，促进农民工等重点群体多渠道就业，开展职业技能、劳动者维权等培训，加强就业援助服务，全面落实城乡劳动者平等就业、同工同酬，依法保障农民工工资支付和社会保障权益。
层级履行核对
-/
def check_a8975c7c9aa4_54 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "完善就业扶持政策，促进农民工等重点群体多渠道就业，开展职业技能、劳动者维权等培训，加强就业援助服务，全面落实城乡劳动者平等就业、同工同酬，依法保障农民工工资支付和社会保障权益"⟩
theorem rule_a8975c7c9aa4_54 (e : Evidence) :
    review check_a8975c7c9aa4_54 e = .differentLevel ↔
    (e check_a8975c7c9aa4_54).area = .yes ∧ ∃ k, (e check_a8975c7c9aa4_54).category = some k ∧
      k ∉ check_a8975c7c9aa4_54.named := other_level_iff check_a8975c7c9aa4_54 e
example : tests check_a8975c7c9aa4_54 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第八条（节选）　市和区人民政府卫生健康主管部门负责实施人口与计划生育实施方案的日常工作，制定具体措施，推动本行政区域人口与计划生育工作的开展。
层级职责核对
-/
def check_a0fc0b3c2f55_8 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "卫生健康主管部门"), false, .assignment, "实施人口与计划生育实施方案的日常工作，制定具体措施，推动本行政区域人口与计划生育工作的开展"⟩
theorem rule_a0fc0b3c2f55_8 (e : Evidence) :
    review check_a0fc0b3c2f55_8 e = .differentLevel ↔
    (e check_a0fc0b3c2f55_8).area = .yes ∧ ∃ k, (e check_a0fc0b3c2f55_8).category = some k ∧
      k ∉ check_a0fc0b3c2f55_8.named := other_level_iff check_a0fc0b3c2f55_8 e
example : tests check_a0fc0b3c2f55_8 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十三条（节选）　区人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
层级履行核对
-/
def check_a0fc0b3c2f55_23 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施"⟩
theorem rule_a0fc0b3c2f55_23 (e : Evidence) :
    review check_a0fc0b3c2f55_23 e = .differentLevel ↔
    (e check_a0fc0b3c2f55_23).area = .yes ∧ ∃ k, (e check_a0fc0b3c2f55_23).category = some k ∧
      k ∉ check_a0fc0b3c2f55_23.named := other_level_iff check_a0fc0b3c2f55_23 e
example : tests check_a0fc0b3c2f55_23 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第七条（节选）　市和区人民政府及其有关部门应当保障和落实用人单位自主权。
层级履行核对
-/
def check_78f151ec4977_7 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "保障和落实用人单位自主权"⟩
theorem rule_78f151ec4977_7 (e : Evidence) :
    review check_78f151ec4977_7 e = .differentLevel ↔
    (e check_78f151ec4977_7).area = .yes ∧ ∃ k, (e check_78f151ec4977_7).category = some k ∧
      k ∉ check_78f151ec4977_7.named := other_level_iff check_78f151ec4977_7 e
example : tests check_78f151ec4977_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十三条（节选）　市人民政府应当建立健全基础研究人才、前沿技术研究人才培养的长期稳定支持机制，鼓励人才自主选择科研方向、组建科研团队，在项目立项、科研经费、财政补贴等方面给予支持，提升科技原创能力。
层级履行核对
-/
def check_78f151ec4977_13 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "建立健全基础研究人才、前沿技术研究人才培养的长期稳定支持机制，鼓励人才自主选择科研方向、组建科研团队，在项目立项、科研经费、财政补贴等方面给予支持，提升科技原创能力"⟩
theorem rule_78f151ec4977_13 (e : Evidence) :
    review check_78f151ec4977_13 e = .differentLevel ↔
    (e check_78f151ec4977_13).area = .yes ∧ ∃ k, (e check_78f151ec4977_13).category = some k ∧
      k ∉ check_78f151ec4977_13.named := other_level_iff check_78f151ec4977_13 e
example : tests check_78f151ec4977_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十五条（节选）　市人民政府应当对数据库建设、运行、宣传与维护等工作经费予以保障。
层级履行核对
-/
def check_0c36f6d1d318_45 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对数据库建设、运行、宣传与维护等工作经费予以保障"⟩
theorem rule_0c36f6d1d318_45 (e : Evidence) :
    review check_0c36f6d1d318_45 e = .differentLevel ↔
    (e check_0c36f6d1d318_45).area = .yes ∧ ∃ k, (e check_0c36f6d1d318_45).category = some k ∧
      k ∉ check_0c36f6d1d318_45.named := other_level_iff check_0c36f6d1d318_45 e
example : tests check_0c36f6d1d318_45 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十一条（节选）　市和区人民政府有关部门应当按照工程建设项目的立项用地规划许可、工程建设许可、施工许可、竣工验收等阶段，实行联合审批。
层级履行核对
-/
def check_f1fa9058ea0b_21 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), false, .duty, "按照工程建设项目的立项用地规划许可、工程建设许可、施工许可、竣工验收等阶段，实行联合审批"⟩
theorem rule_f1fa9058ea0b_21 (e : Evidence) :
    review check_f1fa9058ea0b_21 e = .differentLevel ↔
    (e check_f1fa9058ea0b_21).area = .yes ∧ ∃ k, (e check_f1fa9058ea0b_21).category = some k ∧
      k ∉ check_f1fa9058ea0b_21.named := other_level_iff check_f1fa9058ea0b_21 e
example : tests check_f1fa9058ea0b_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十二条（节选）　市和区人民政府应当完善公共资源交易制度,将工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购以及适合以市场化方式配置的自然资源、资产股权、环境权等纳入统一的公共资源交易平台，公开交易目录、程序、结果等信息，保障各类市场主体及时获取有关信息并平等参与交易活动。
层级履行核对
-/
def check_f1fa9058ea0b_22 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "完善公共资源交易制度,将工程建设项目招标投标、土地使用权和矿业权出让、国有产权交易、政府采购以及适合以市场化方式配置的自然资源、资产股权、环境权等纳入统一的公共资源交易平台，公开交易目录、程序、结果等信息，保障各类市场主体及时获取有关信息并平等参与交易活动"⟩
theorem rule_f1fa9058ea0b_22 (e : Evidence) :
    review check_f1fa9058ea0b_22 e = .differentLevel ↔
    (e check_f1fa9058ea0b_22).area = .yes ∧ ∃ k, (e check_f1fa9058ea0b_22).category = some k ∧
      k ∉ check_f1fa9058ea0b_22.named := other_level_iff check_f1fa9058ea0b_22 e
example : tests check_f1fa9058ea0b_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十一条（节选）　市和区人民政府应当结合政府工作报告或者专项工作报告，向本级人民代表大会及其常务委员会报告优化营商环境工作，依法接受监督。
层级履行核对
-/
def check_f1fa9058ea0b_61 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "结合政府工作报告或者专项工作报告，向本级人民代表大会及其常务委员会报告优化营商环境工作，依法接受监督"⟩
theorem rule_f1fa9058ea0b_61 (e : Evidence) :
    review check_f1fa9058ea0b_61 e = .differentLevel ↔
    (e check_f1fa9058ea0b_61).area = .yes ∧ ∃ k, (e check_f1fa9058ea0b_61).category = some k ∧
      k ∉ check_f1fa9058ea0b_61.named := other_level_iff check_f1fa9058ea0b_61 e
example : tests check_f1fa9058ea0b_61 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十二条（节选）　市和区人民政府应当对本行政区域内优化营商环境工作组织开展监督检查，对发现的问题依法及时纠正。
层级履行核对
-/
def check_f1fa9058ea0b_62 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "对本行政区域内优化营商环境工作组织开展监督检查，对发现的问题依法及时纠正"⟩
theorem rule_f1fa9058ea0b_62 (e : Evidence) :
    review check_f1fa9058ea0b_62 e = .differentLevel ↔
    (e check_f1fa9058ea0b_62).area = .yes ∧ ∃ k, (e check_f1fa9058ea0b_62).category = some k ∧
      k ∉ check_f1fa9058ea0b_62.named := other_level_iff check_f1fa9058ea0b_62 e
example : tests check_f1fa9058ea0b_62 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十五条（节选）　市和区人民政府有关部门应当对本单位开放的政务数据进行解读，推进政务数据挖掘和增值利用；
层级履行核对
-/
def check_2523c83fab3b_25 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), false, .duty, "对本单位开放的政务数据进行解读，推进政务数据挖掘和增值利用"⟩
theorem rule_2523c83fab3b_25 (e : Evidence) :
    review check_2523c83fab3b_25 e = .differentLevel ↔
    (e check_2523c83fab3b_25).area = .yes ∧ ∃ k, (e check_2523c83fab3b_25).category = some k ∧
      k ∉ check_2523c83fab3b_25.named := other_level_iff check_2523c83fab3b_25 e
example : tests check_2523c83fab3b_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第八条（节选）　市和区人民政府及有关部门应当加强智能制造发展应用的宣传教育和知识普及，推动传播工业文化，营造全社会促进智能制造发展的良好氛围。
层级履行核对
-/
def check_e318fffd971c_8 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "加强智能制造发展应用的宣传教育和知识普及，推动传播工业文化，营造全社会促进智能制造发展的良好氛围"⟩
theorem rule_e318fffd971c_8 (e : Evidence) :
    review check_e318fffd971c_8 e = .differentLevel ↔
    (e check_e318fffd971c_8).area = .yes ∧ ∃ k, (e check_e318fffd971c_8).category = some k ∧
      k ∉ check_e318fffd971c_8.named := other_level_iff check_e318fffd971c_8 e
example : tests check_e318fffd971c_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十五条（节选）　市和区人民政府及有关部门应当优化智能制造企业发展环境，全面推行信用承诺审批制度，实施政务服务标准化、智能化、便利化，优化办理流程，为企业提供高效、规范、便捷的政务服务。
层级履行核对
-/
def check_e318fffd971c_35 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "优化智能制造企业发展环境，全面推行信用承诺审批制度，实施政务服务标准化、智能化、便利化，优化办理流程，为企业提供高效、规范、便捷的政务服务"⟩
theorem rule_e318fffd971c_35 (e : Evidence) :
    review check_e318fffd971c_35 e = .differentLevel ↔
    (e check_e318fffd971c_35).area = .yes ∧ ∃ k, (e check_e318fffd971c_35).category = some k ∧
      k ∉ check_e318fffd971c_35.named := other_level_iff check_e318fffd971c_35 e
example : tests check_e318fffd971c_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十八条（节选）　市和区人民政府应当合理划分公共文化服务的事权和支出责任，逐步增加公共文化服务投入，重点支持经济薄弱地区开展基本公共文化服务。
层级履行核对
-/
def check_41fc1e2ce7db_38 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "合理划分公共文化服务的事权和支出责任，逐步增加公共文化服务投入，重点支持经济薄弱地区开展基本公共文化服务"⟩
theorem rule_41fc1e2ce7db_38 (e : Evidence) :
    review check_41fc1e2ce7db_38 e = .differentLevel ↔
    (e check_41fc1e2ce7db_38).area = .yes ∧ ∃ k, (e check_41fc1e2ce7db_38).category = some k ∧
      k ∉ check_41fc1e2ce7db_38.named := other_level_iff check_41fc1e2ce7db_38 e
example : tests check_41fc1e2ce7db_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第十八条（节选）　市人民政府可以在重大节假日或者举办重大活动期间划定范围，禁止携犬进入。
层级权限核对
-/
def check_47538edad17c_18 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "在重大节假日或者举办重大活动期间划定范围，禁止携犬进入"⟩
theorem rule_47538edad17c_18 (e : Evidence) :
    review check_47538edad17c_18 e = .differentLevel ↔
    (e check_47538edad17c_18).area = .yes ∧ ∃ k, (e check_47538edad17c_18).category = some k ∧
      k ∉ check_47538edad17c_18.named := other_level_iff check_47538edad17c_18 e
example : tests check_47538edad17c_18 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十八条（节选）　区人民政府应当对历史文化名镇、名村、街区、历史建筑等进行利用的产业引导政策是否符合保护规划和保护措施要求，是否与保护传承历史文化价值、传统格局和历史风貌相适应，定期开展评估，并进行动态调整。
层级履行核对
-/
def check_cb0a147a2168_38 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "对历史文化名镇、名村、街区、历史建筑等进行利用的产业引导政策是否符合保护规划和保护措施要求，是否与保护传承历史文化价值、传统格局和历史风貌相适应，定期开展评估，并进行动态调整"⟩
theorem rule_cb0a147a2168_38 (e : Evidence) :
    review check_cb0a147a2168_38 e = .differentLevel ↔
    (e check_cb0a147a2168_38).area = .yes ∧ ∃ k, (e check_cb0a147a2168_38).category = some k ∧
      k ∉ check_cb0a147a2168_38.named := other_level_iff check_cb0a147a2168_38 e
example : tests check_cb0a147a2168_38 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十六条（节选）　市人民政府应当对执行机关保证未成年犯和被采取强制性教育措施的未成年人接受义务教育的经费予以保障。
层级履行核对
-/
def check_a5d0d9d206bc_46 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对执行机关保证未成年犯和被采取强制性教育措施的未成年人接受义务教育的经费予以保障"⟩
theorem rule_a5d0d9d206bc_46 (e : Evidence) :
    review check_a5d0d9d206bc_46 e = .differentLevel ↔
    (e check_a5d0d9d206bc_46).area = .yes ∧ ∃ k, (e check_a5d0d9d206bc_46).category = some k ∧
      k ∉ check_a5d0d9d206bc_46.named := other_level_iff check_a5d0d9d206bc_46 e
example : tests check_a5d0d9d206bc_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第七条（节选）　市和区人民政府应当保证国家农业技术推广机构的稳定和发展。
层级履行核对
-/
def check_dbe5e9489fa4_7 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "保证国家农业技术推广机构的稳定和发展"⟩
theorem rule_dbe5e9489fa4_7 (e : Evidence) :
    review check_dbe5e9489fa4_7 e = .differentLevel ↔
    (e check_dbe5e9489fa4_7).area = .yes ∧ ∃ k, (e check_dbe5e9489fa4_7).category = some k ∧
      k ∉ check_dbe5e9489fa4_7.named := other_level_iff check_dbe5e9489fa4_7 e
example : tests check_dbe5e9489fa4_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第五条（节选）　市和区、县人民政府应当按照森林的利用方向和生产经营目的，将林业区分为公益林业和商品林业，实行分类经营、管理。
层级履行核对
-/
def check_2e2c415bb730_5 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "按照森林的利用方向和生产经营目的，将林业区分为公益林业和商品林业，实行分类经营、管理"⟩
theorem rule_2e2c415bb730_5 (e : Evidence) :
    review check_2e2c415bb730_5 e = .differentLevel ↔
    (e check_2e2c415bb730_5).area = .yes ∧ ∃ k, (e check_2e2c415bb730_5).category = some k ∧
      k ∉ check_2e2c415bb730_5.named := other_level_iff check_2e2c415bb730_5 e
example : tests check_2e2c415bb730_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第六条（节选）　市和区人民政府负责妇女儿童工作的机构，组织、协调、指导、督促有关部门做好家庭教育工作，定期对家庭教育工作落实情况和实施效果进行考核和评估。
层级职责核对
-/
def check_c3fd5a83cc88_6 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .assignment, "妇女儿童工作的机构，组织、协调、指导、督促有关部门做好家庭教育工作，定期对家庭教育工作落实情况和实施效果进行考核和评估"⟩
theorem rule_c3fd5a83cc88_6 (e : Evidence) :
    review check_c3fd5a83cc88_6 e = .differentLevel ↔
    (e check_c3fd5a83cc88_6).area = .yes ∧ ∃ k, (e check_c3fd5a83cc88_6).category = some k ∧
      k ∉ check_c3fd5a83cc88_6.named := other_level_iff check_c3fd5a83cc88_6 e
example : tests check_c3fd5a83cc88_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十七条（节选）　市和区、县人民政府及其有关部门应当安排专项经费，支持残疾人辅助器具资源服务机构建设，对残疾人适配基本辅助器具给予补助，为贫困残疾人配发基本辅助器具。
层级履行核对
-/
def check_f1feda06fcc4_17 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "安排专项经费，支持残疾人辅助器具资源服务机构建设，对残疾人适配基本辅助器具给予补助，为贫困残疾人配发基本辅助器具"⟩
theorem rule_f1feda06fcc4_17 (e : Evidence) :
    review check_f1feda06fcc4_17 e = .differentLevel ↔
    (e check_f1feda06fcc4_17).area = .yes ∧ ∃ k, (e check_f1feda06fcc4_17).category = some k ∧
      k ∉ check_f1feda06fcc4_17.named := other_level_iff check_f1feda06fcc4_17 e
example : tests check_f1feda06fcc4_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十四条（节选）　市和区、县人民政府应当设立与本行政区域民办教育发展相适应的民办教育发展专项资金。
层级履行核对
-/
def check_34d0618c519f_34 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "设立与本行政区域民办教育发展相适应的民办教育发展专项资金"⟩
theorem rule_34d0618c519f_34 (e : Evidence) :
    review check_34d0618c519f_34 e = .differentLevel ↔
    (e check_34d0618c519f_34).area = .yes ∧ ∃ k, (e check_34d0618c519f_34).category = some k ∧
      k ∉ check_34d0618c519f_34.named := other_level_iff check_34d0618c519f_34 e
example : tests check_34d0618c519f_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十一条（节选）　市人民政府应当组织市发展改革、统计、市场监管、人力资源和社会保障、工业和信息化、科技等部门，加强对民营经济发展统计指标数据的采集、动态监测和分析，及时准确反映民营经济发展情况，定期发布有关信息。
层级履行核对
-/
def check_faf73ea8e947_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "组织市发展改革、统计、市场监管、人力资源和社会保障、工业和信息化、科技等部门，加强对民营经济发展统计指标数据的采集、动态监测和分析，及时准确反映民营经济发展情况，定期发布有关信息"⟩
theorem rule_faf73ea8e947_11 (e : Evidence) :
    review check_faf73ea8e947_11 e = .differentLevel ↔
    (e check_faf73ea8e947_11).area = .yes ∧ ∃ k, (e check_faf73ea8e947_11).category = some k ∧
      k ∉ check_faf73ea8e947_11.named := other_level_iff check_faf73ea8e947_11 e
example : tests check_faf73ea8e947_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十九条（节选）　市和区人民政府及其有关部门应当统筹协调、合理把握政府规章和其他行政规范性文件等的出台节奏，全面评估政策效果，避免因政策叠加或者相互不协调对经营主体正常生产经营活动造成不利影响。
层级履行核对
-/
def check_faf73ea8e947_69 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "统筹协调、合理把握政府规章和其他行政规范性文件等的出台节奏，全面评估政策效果，避免因政策叠加或者相互不协调对经营主体正常生产经营活动造成不利影响"⟩
theorem rule_faf73ea8e947_69 (e : Evidence) :
    review check_faf73ea8e947_69 e = .differentLevel ↔
    (e check_faf73ea8e947_69).area = .yes ∧ ∃ k, (e check_faf73ea8e947_69).category = some k ∧
      k ∉ check_faf73ea8e947_69.named := other_level_iff check_faf73ea8e947_69 e
example : tests check_faf73ea8e947_69 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第六条（节选）　市和区、县人民政府应当鼓励和支持气象科学技术研究、气象宣传和气象科学知识普及，培养气象人才，推广先进的气象科学技术，保护气象科技成果，加强国际气象合作与交流，发展气象信息服务，提高气象工作水平。
层级履行核对
-/
def check_791c271d9640_6 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "鼓励和支持气象科学技术研究、气象宣传和气象科学知识普及，培养气象人才，推广先进的气象科学技术，保护气象科技成果，加强国际气象合作与交流，发展气象信息服务，提高气象工作水平"⟩
theorem rule_791c271d9640_6 (e : Evidence) :
    review check_791c271d9640_6 e = .differentLevel ↔
    (e check_791c271d9640_6).area = .yes ∧ ∃ k, (e check_791c271d9640_6).category = some k ∧
      k ∉ check_791c271d9640_6.named := other_level_iff check_791c271d9640_6 e
example : tests check_791c271d9640_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十八条（节选）　市和区、县人民政府应当根据气象灾害防御的需要，在气象灾害易发区、人口密集区和大型活动场所等增设气象灾害监测站、点，建设应急移动气象灾害监测设施，健全应急监测队伍，完善气象灾害监测体系。
层级履行核对
-/
def check_33053375771f_18 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "根据气象灾害防御的需要，在气象灾害易发区、人口密集区和大型活动场所等增设气象灾害监测站、点，建设应急移动气象灾害监测设施，健全应急监测队伍，完善气象灾害监测体系"⟩
theorem rule_33053375771f_18 (e : Evidence) :
    review check_33053375771f_18 e = .differentLevel ↔
    (e check_33053375771f_18).area = .yes ∧ ∃ k, (e check_33053375771f_18).category = some k ∧
      k ∉ check_33053375771f_18.named := other_level_iff check_33053375771f_18 e
example : tests check_33053375771f_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十七条（节选）　市和区、县人民政府应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定，并向社会公布。
层级履行核对
-/
def check_33053375771f_27 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定，并向社会公布"⟩
theorem rule_33053375771f_27 (e : Evidence) :
    review check_33053375771f_27 e = .differentLevel ↔
    (e check_33053375771f_27).area = .yes ∧ ∃ k, (e check_33053375771f_27).category = some k ∧
      k ∉ check_33053375771f_27.named := other_level_iff check_33053375771f_27 e
example : tests check_33053375771f_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第八条（节选）　市人民政府应当根据本市水环境质量逐年提高的目标制定考核评价指标，将水环境保护目标完成情况作为对市人民政府有关部门和区人民政府及其负责人考核评价的内容，考核结果向社会公开。
层级履行核对
-/
def check_6796228f520e_8 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据本市水环境质量逐年提高的目标制定考核评价指标，将水环境保护目标完成情况作为对市人民政府有关部门和区人民政府及其负责人考核评价的内容，考核结果向社会公开"⟩
theorem rule_6796228f520e_8 (e : Evidence) :
    review check_6796228f520e_8 e = .differentLevel ↔
    (e check_6796228f520e_8).area = .yes ∧ ∃ k, (e check_6796228f520e_8).category = some k ∧
      k ∉ check_6796228f520e_8.named := other_level_iff check_6796228f520e_8 e
example : tests check_6796228f520e_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十条（节选）　市和区人民政府应当将法治宣传教育工作纳入法治建设、平安建设、文明创建等考核评价内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的单位和个人，按照有关规定给予表彰和奖励。
层级履行核对
-/
def check_aac27703cae1_30 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "将法治宣传教育工作纳入法治建设、平安建设、文明创建等考核评价内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的单位和个人，按照有关规定给予表彰和奖励"⟩
theorem rule_aac27703cae1_30 (e : Evidence) :
    review check_aac27703cae1_30 e = .differentLevel ↔
    (e check_aac27703cae1_30).area = .yes ∧ ∃ k, (e check_aac27703cae1_30).category = some k ∧
      k ∉ check_aac27703cae1_30.named := other_level_iff check_aac27703cae1_30 e
example : tests check_aac27703cae1_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十三条（节选）　市和区人民政府应当向本级人民代表大会常务委员会专项报告法治宣传教育规划执行情况，督促本级人民政府有关部门和下级人民政府依法履行法治宣传教育职责。
层级履行核对
-/
def check_aac27703cae1_33 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "向本级人民代表大会常务委员会专项报告法治宣传教育规划执行情况，督促本级人民政府有关部门和下级人民政府依法履行法治宣传教育职责"⟩
theorem rule_aac27703cae1_33 (e : Evidence) :
    review check_aac27703cae1_33 e = .differentLevel ↔
    (e check_aac27703cae1_33).area = .yes ∧ ∃ k, (e check_aac27703cae1_33).category = some k ∧
      k ∉ check_aac27703cae1_33.named := other_level_iff check_aac27703cae1_33 e
example : tests check_aac27703cae1_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十九条（节选）　市人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_bff3b40f8659_59 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_bff3b40f8659_59 (e : Evidence) :
    review check_bff3b40f8659_59 e = .differentLevel ↔
    (e check_bff3b40f8659_59).area = .yes ∧ ∃ k, (e check_bff3b40f8659_59).category = some k ∧
      k ∉ check_bff3b40f8659_59.named := other_level_iff check_bff3b40f8659_59 e
example : tests check_bff3b40f8659_59 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十九条（节选）　市人民政府应当将碳达峰、碳中和目标完成情况作为对市人民政府有关部门和区人民政府及其负责人的考核评价内容，考核结果定期向社会公布。
层级履行核对
-/
def check_c4127df071bb_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将碳达峰、碳中和目标完成情况作为对市人民政府有关部门和区人民政府及其负责人的考核评价内容，考核结果定期向社会公布"⟩
theorem rule_c4127df071bb_19 (e : Evidence) :
    review check_c4127df071bb_19 e = .differentLevel ↔
    (e check_c4127df071bb_19).area = .yes ∧ ∃ k, (e check_c4127df071bb_19).category = some k ∧
      k ∉ check_c4127df071bb_19.named := other_level_iff check_c4127df071bb_19 e
example : tests check_c4127df071bb_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十三条（节选）　市和区人民政府及其有关部门应当采取有效措施，引导和扶持企业技术创新活动，支持企业牵头组织创新联合体，鼓励企业与科学技术研究开发机构、高等学校或者其他组织建立产业技术创新战略联盟，承担重大科研项目，推动企业成为技术创新决策、科研投入、科研组织和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力。
层级履行核对
-/
def check_31d3ab42cd18_23 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "采取有效措施，引导和扶持企业技术创新活动，支持企业牵头组织创新联合体，鼓励企业与科学技术研究开发机构、高等学校或者其他组织建立产业技术创新战略联盟，承担重大科研项目，推动企业成为技术创新决策、科研投入、科研组织和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力"⟩
theorem rule_31d3ab42cd18_23 (e : Evidence) :
    review check_31d3ab42cd18_23 e = .differentLevel ↔
    (e check_31d3ab42cd18_23).area = .yes ∧ ∃ k, (e check_31d3ab42cd18_23).category = some k ∧
      k ∉ check_31d3ab42cd18_23.named := other_level_iff check_31d3ab42cd18_23 e
example : tests check_31d3ab42cd18_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十九条（节选）　市和区人民政府及其有关部门应当加强联动，高水平建设创业创新孵化载体，孵育新产品、新企业、新业态。
层级履行核对
-/
def check_31d3ab42cd18_29 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "加强联动，高水平建设创业创新孵化载体，孵育新产品、新企业、新业态"⟩
theorem rule_31d3ab42cd18_29 (e : Evidence) :
    review check_31d3ab42cd18_29 e = .differentLevel ↔
    (e check_31d3ab42cd18_29).area = .yes ∧ ∃ k, (e check_31d3ab42cd18_29).category = some k ∧
      k ∉ check_31d3ab42cd18_29.named := other_level_iff check_31d3ab42cd18_29 e
example : tests check_31d3ab42cd18_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十条（节选）　市和区人民政府应当建立或者确定本地区统一的突发事件信息系统，并与上级人民政府及其有关部门、下级人民政府及其有关部门、专业机构、监测网点和重点企业的突发事件信息系统实现互联互通，加强跨部门、跨地区的信息共享与情报合作。
层级履行核对
-/
def check_17aebc376d83_40 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "建立或者确定本地区统一的突发事件信息系统，并与上级人民政府及其有关部门、下级人民政府及其有关部门、专业机构、监测网点和重点企业的突发事件信息系统实现互联互通，加强跨部门、跨地区的信息共享与情报合作"⟩
theorem rule_17aebc376d83_40 (e : Evidence) :
    review check_17aebc376d83_40 e = .differentLevel ↔
    (e check_17aebc376d83_40).area = .yes ∧ ∃ k, (e check_17aebc376d83_40).category = some k ∧
      k ∉ check_17aebc376d83_40.named := other_level_iff check_17aebc376d83_40 e
example : tests check_17aebc376d83_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十一条（节选）　区人民政府应当建立突发事件群测群防工作机制，在居民委员会、村民委员会和有关单位建立专职或者兼职信息报告员制度，组织有关部门对信息报告员定期开展突发事件应对培训教育。
层级履行核对
-/
def check_17aebc376d83_41 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "建立突发事件群测群防工作机制，在居民委员会、村民委员会和有关单位建立专职或者兼职信息报告员制度，组织有关部门对信息报告员定期开展突发事件应对培训教育"⟩
theorem rule_17aebc376d83_41 (e : Evidence) :
    review check_17aebc376d83_41 e = .differentLevel ↔
    (e check_17aebc376d83_41).area = .yes ∧ ∃ k, (e check_17aebc376d83_41).category = some k ∧
      k ∉ check_17aebc376d83_41.named := other_level_iff check_17aebc376d83_41 e
example : tests check_17aebc376d83_41 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四条（节选）　市和区人民政府应当承担保障本行政区域粮食安全的具体责任。
层级履行核对
-/
def check_23a30bbbffe6_4 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "承担保障本行政区域粮食安全的具体责任"⟩
theorem rule_23a30bbbffe6_4 (e : Evidence) :
    review check_23a30bbbffe6_4 e = .differentLevel ↔
    (e check_23a30bbbffe6_4).area = .yes ∧ ∃ k, (e check_23a30bbbffe6_4).category = some k ∧
      k ∉ check_23a30bbbffe6_4.named := other_level_iff check_23a30bbbffe6_4 e
example : tests check_23a30bbbffe6_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十二条（节选）　市和区人民政府应当加强粮食应急体系建设，健全布局合理、运转高效协调的粮食应急储存、运输、加工、供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训。
层级履行核对
-/
def check_23a30bbbffe6_52 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "加强粮食应急体系建设，健全布局合理、运转高效协调的粮食应急储存、运输、加工、供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训"⟩
theorem rule_23a30bbbffe6_52 (e : Evidence) :
    review check_23a30bbbffe6_52 e = .differentLevel ↔
    (e check_23a30bbbffe6_52).area = .yes ∧ ∃ k, (e check_23a30bbbffe6_52).category = some k ∧
      k ∉ check_23a30bbbffe6_52.named := other_level_iff check_23a30bbbffe6_52 e
example : tests check_23a30bbbffe6_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十条（节选）　市和区、县人民政府所属部门应当设置统计机构或者专职统计人员，并指定统计负责人，负责组织、协调本部门和本系统的统计工作。
层级履行核对
-/
def check_4f213ae6c14b_10 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "所属部门"), false, .duty, "设置统计机构或者专职统计人员，并指定统计负责人，负责组织、协调本部门和本系统的统计工作"⟩
theorem rule_4f213ae6c14b_10 (e : Evidence) :
    review check_4f213ae6c14b_10 e = .differentLevel ↔
    (e check_4f213ae6c14b_10).area = .yes ∧ ∃ k, (e check_4f213ae6c14b_10).category = some k ∧
      k ∉ check_4f213ae6c14b_10.named := other_level_iff check_4f213ae6c14b_10 e
example : tests check_4f213ae6c14b_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十八条（节选）　市和区人民政府及其有关部门应当加快推进新一代信息技术与制造业深度融合，坚持数字化赋能，扩大制造业设备更新和技术改造投资，促进智能制造发展，推进制造业数字化转型、网络化协同、智能化变革。
层级履行核对
-/
def check_b60a6dd5fd31_38 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "加快推进新一代信息技术与制造业深度融合，坚持数字化赋能，扩大制造业设备更新和技术改造投资，促进智能制造发展，推进制造业数字化转型、网络化协同、智能化变革"⟩
theorem rule_b60a6dd5fd31_38 (e : Evidence) :
    review check_b60a6dd5fd31_38 e = .differentLevel ↔
    (e check_b60a6dd5fd31_38).area = .yes ∧ ∃ k, (e check_b60a6dd5fd31_38).category = some k ∧
      k ∉ check_b60a6dd5fd31_38.named := other_level_iff check_b60a6dd5fd31_38 e
example : tests check_b60a6dd5fd31_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十一条（节选）　市和区人民政府及其有关部门应当落实数字政府建设的要求，统筹推进政务基础设施集约智能、自主可控，将数字技术广泛应用于政府管理服务，推动政府治理流程优化、模式创新和履职能力提升，推进行政决策科学化、社会治理精准化、公共服务高效化，打造协同高效的数字政府服务体系。
层级履行核对
-/
def check_b60a6dd5fd31_41 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "落实数字政府建设的要求，统筹推进政务基础设施集约智能、自主可控，将数字技术广泛应用于政府管理服务，推动政府治理流程优化、模式创新和履职能力提升，推进行政决策科学化、社会治理精准化、公共服务高效化，打造协同高效的数字政府服务体系"⟩
theorem rule_b60a6dd5fd31_41 (e : Evidence) :
    review check_b60a6dd5fd31_41 e = .differentLevel ↔
    (e check_b60a6dd5fd31_41).area = .yes ∧ ∃ k, (e check_b60a6dd5fd31_41).category = some k ∧
      k ∉ check_b60a6dd5fd31_41.named := other_level_iff check_b60a6dd5fd31_41 e
example : tests check_b60a6dd5fd31_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十一条（节选）　市和区、县人民政府工业行政管理部门负责工业节能工作的监督管理，会同有关部门组织实施工业节能技术政策，指导用能单位对耗能高的用能产品、设备和生产工艺实施技术改造，推进有利于节能的结构调整。
层级职责核对
-/
def check_bd5974a5473a_21 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "工业行政管理部门"), false, .assignment, "工业节能工作的监督管理，会同有关部门组织实施工业节能技术政策，指导用能单位对耗能高的用能产品、设备和生产工艺实施技术改造，推进有利于节能的结构调整"⟩
theorem rule_bd5974a5473a_21 (e : Evidence) :
    review check_bd5974a5473a_21 e = .differentLevel ↔
    (e check_bd5974a5473a_21).area = .yes ∧ ∃ k, (e check_bd5974a5473a_21).category = some k ∧
      k ∉ check_bd5974a5473a_21.named := other_level_iff check_bd5974a5473a_21 e
example : tests check_bd5974a5473a_21 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十二条（节选）　市和区、县人民政府建设行政管理部门负责建筑节能工作的监督管理，全面执行国家和本市有关建筑节能标准，推进新建建筑节能、可再生能源建筑应用、既有建筑节能改造、发展绿色建筑、建筑用能系统运行节能管理等工作。
层级职责核对
-/
def check_bd5974a5473a_22 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "建设行政管理部门"), false, .assignment, "建筑节能工作的监督管理，全面执行国家和本市有关建筑节能标准，推进新建建筑节能、可再生能源建筑应用、既有建筑节能改造、发展绿色建筑、建筑用能系统运行节能管理等工作"⟩
theorem rule_bd5974a5473a_22 (e : Evidence) :
    review check_bd5974a5473a_22 e = .differentLevel ↔
    (e check_bd5974a5473a_22).area = .yes ∧ ∃ k, (e check_bd5974a5473a_22).category = some k ∧
      k ∉ check_bd5974a5473a_22.named := other_level_iff check_bd5974a5473a_22 e
example : tests check_bd5974a5473a_22 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十三条（节选）　市和区、县人民政府交通运输行政管理部门负责交通运输节能工作的监督管理，推进运输结构和运力调整，对重点交通运输耗能企业实施监测和考核，推广节能环保型运输设备。
层级职责核对
-/
def check_bd5974a5473a_23 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "交通运输行政管理部门"), false, .assignment, "交通运输节能工作的监督管理，推进运输结构和运力调整，对重点交通运输耗能企业实施监测和考核，推广节能环保型运输设备"⟩
theorem rule_bd5974a5473a_23 (e : Evidence) :
    review check_bd5974a5473a_23 e = .differentLevel ↔
    (e check_bd5974a5473a_23).area = .yes ∧ ∃ k, (e check_bd5974a5473a_23).category = some k ∧
      k ∉ check_bd5974a5473a_23.named := other_level_iff check_bd5974a5473a_23 e
example : tests check_bd5974a5473a_23 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十四条（节选）　市和区、县人民政府农业行政主管部门负责农业节能工作的监督管理，拟订并实施农业生态建设规划，指导农村可再生能源综合开发与利用。
层级职责核对
-/
def check_bd5974a5473a_24 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "农业行政主管部门"), false, .assignment, "农业节能工作的监督管理，拟订并实施农业生态建设规划，指导农村可再生能源综合开发与利用"⟩
theorem rule_bd5974a5473a_24 (e : Evidence) :
    review check_bd5974a5473a_24 e = .differentLevel ↔
    (e check_bd5974a5473a_24).area = .yes ∧ ∃ k, (e check_bd5974a5473a_24).category = some k ∧
      k ∉ check_bd5974a5473a_24.named := other_level_iff check_bd5974a5473a_24 e
example : tests check_bd5974a5473a_24 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十九条（节选）　市和区、县人民政府应当把节能技术研究开发作为政府科技投入的重点领域，安排资金支持节能技术应用研究，开发节能共性和关键技术，促进节能技术的成果转化和应用推广。
层级履行核对
-/
def check_bd5974a5473a_49 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "把节能技术研究开发作为政府科技投入的重点领域，安排资金支持节能技术应用研究，开发节能共性和关键技术，促进节能技术的成果转化和应用推广"⟩
theorem rule_bd5974a5473a_49 (e : Evidence) :
    review check_bd5974a5473a_49 e = .differentLevel ↔
    (e check_bd5974a5473a_49).area = .yes ∧ ∃ k, (e check_bd5974a5473a_49).category = some k ∧
      k ∉ check_bd5974a5473a_49.named := other_level_iff check_bd5974a5473a_49 e
example : tests check_bd5974a5473a_49 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十一条（节选）　区、县人民政府应当根据实际情况在同级财政预算中安排资金支持节能工作。
层级履行核对
-/
def check_bd5974a5473a_51 : Rule :=
  ⟨"区、县人民政府", [.county, .district], none, false, .duty, "根据实际情况在同级财政预算中安排资金支持节能工作"⟩
theorem rule_bd5974a5473a_51 (e : Evidence) :
    review check_bd5974a5473a_51 e = .differentLevel ↔
    (e check_bd5974a5473a_51).area = .yes ∧ ∃ k, (e check_bd5974a5473a_51).category = some k ∧
      k ∉ check_bd5974a5473a_51.named := other_level_iff check_bd5974a5473a_51 e
example : tests check_bd5974a5473a_51 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第六条（节选）　市和区人民政府应当对在防洪抗旱工作中做出突出贡献的单位和个人给予表彰奖励。
层级履行核对
-/
def check_9a1738c56eb8_6 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "对在防洪抗旱工作中做出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_9a1738c56eb8_6 (e : Evidence) :
    review check_9a1738c56eb8_6 e = .differentLevel ↔
    (e check_9a1738c56eb8_6).area = .yes ∧ ∃ k, (e check_9a1738c56eb8_6).category = some k ∧
      k ∉ check_9a1738c56eb8_6.named := other_level_iff check_9a1738c56eb8_6 e
example : tests check_9a1738c56eb8_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十一条（节选）　市、区人民政府应当将预算执行中支出预算跨类级科目的预算资金调剂使用情况，向本级人大常委会报告。
层级履行核对
-/
def check_83d7a4b95db2_21 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将预算执行中支出预算跨类级科目的预算资金调剂使用情况，向本级人大常委会报告"⟩
theorem rule_83d7a4b95db2_21 (e : Evidence) :
    review check_83d7a4b95db2_21 e = .differentLevel ↔
    (e check_83d7a4b95db2_21).area = .yes ∧ ∃ k, (e check_83d7a4b95db2_21).category = some k ∧
      k ∉ check_83d7a4b95db2_21.named := other_level_iff check_83d7a4b95db2_21 e
example : tests check_83d7a4b95db2_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十二条（节选）　市、区人民政府财政部门应当在本级人大常委会举行会议审查和批准决算草案的三十日前，将上一年度决算草案提交本级人大财经委员会进行初步审查。
层级履行核对
-/
def check_83d7a4b95db2_32 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "财政部门"), false, .duty, "在本级人大常委会举行会议审查和批准决算草案的三十日前，将上一年度决算草案提交本级人大财经委员会进行初步审查"⟩
theorem rule_83d7a4b95db2_32 (e : Evidence) :
    review check_83d7a4b95db2_32 e = .differentLevel ↔
    (e check_83d7a4b95db2_32).area = .yes ∧ ∃ k, (e check_83d7a4b95db2_32).category = some k ∧
      k ∉ check_83d7a4b95db2_32.named := other_level_iff check_83d7a4b95db2_32 e
example : tests check_83d7a4b95db2_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十九条（节选）　区人民政府应当按照方便群众、合理布局的原则，根据国家和本市有关规定，组织划定食品摊贩经营区域、明确可容纳的摊位数以及经营时段并向社会公布。
层级履行核对
-/
def check_19272fb95564_49 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "按照方便群众、合理布局的原则，根据国家和本市有关规定，组织划定食品摊贩经营区域、明确可容纳的摊位数以及经营时段并向社会公布"⟩
theorem rule_19272fb95564_49 (e : Evidence) :
    review check_19272fb95564_49 e = .differentLevel ↔
    (e check_19272fb95564_49).area = .yes ∧ ∃ k, (e check_19272fb95564_49).category = some k ∧
      k ∉ check_19272fb95564_49.named := other_level_iff check_19272fb95564_49 e
example : tests check_19272fb95564_49 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
