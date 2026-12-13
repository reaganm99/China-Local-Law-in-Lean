import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第七条（节选）　长城所在地各级人民政府及其有关部门应当开展长城保护宣传教育活动，传承弘扬长城文化，增强公众的长城保护意识，铸牢中华民族共同体意识。
机构身份与应办事项记录
-/
def check_0653c7d0b8f3_7 : Rule :=
  ⟨"长城所在地各级人民政府及其有关部门", "开展长城保护宣传教育活动，传承弘扬长城文化，增强公众的长城保护意识，铸牢中华民族共同体意识", .duty⟩
theorem rule_0653c7d0b8f3_7 (e : Evidence) :
    review check_0653c7d0b8f3_7 e = finding check_0653c7d0b8f3_7.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_7.office check_0653c7d0b8f3_7.remit = .yes :=
  seen_iff check_0653c7d0b8f3_7 e
example : tests check_0653c7d0b8f3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十六条（节选）　长城所在地设区的市、县级人民政府文物主管部门应当建立本行政区域内的长城档案及其资源数据库，对长城保护管理、利用展示等档案信息进行续补、完善。
机构身份与应办事项记录
-/
def check_0653c7d0b8f3_16 : Rule :=
  ⟨"长城所在地设区的市、县级人民政府文物主管部门", "建立本行政区域内的长城档案及其资源数据库，对长城保护管理、利用展示等档案信息进行续补、完善", .duty⟩
theorem rule_0653c7d0b8f3_16 (e : Evidence) :
    review check_0653c7d0b8f3_16 e = finding check_0653c7d0b8f3_16.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_16.office check_0653c7d0b8f3_16.remit = .yes :=
  seen_iff check_0653c7d0b8f3_16 e
example : tests check_0653c7d0b8f3_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十九条（节选）　长城所在地县级人民政府文物主管部门可以与单位、个人自愿签订长城保护委托协议，委托单位或者个人保护长城墙体、壕堑、单体建筑、关堡等，协助做好长城日常巡查和保护等工作。
机构身份与可选事项记录
-/
def check_0653c7d0b8f3_19 : Rule :=
  ⟨"长城所在地县级人民政府文物主管部门", "与单位、个人自愿签订长城保护委托协议，委托单位或者个人保护长城墙体、壕堑、单体建筑、关堡等，协助做好长城日常巡查和保护等工作", .permission⟩
theorem rule_0653c7d0b8f3_19 (e : Evidence) :
    review check_0653c7d0b8f3_19 e = finding check_0653c7d0b8f3_19.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_19.office check_0653c7d0b8f3_19.remit = .yes :=
  seen_iff check_0653c7d0b8f3_19 e
example : tests check_0653c7d0b8f3_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十条（节选）　长城所在地县级人民政府应当实行长城保护员管理制度，聘请长城保护员对长城进行看护、巡查，并给予适当补助。
机构身份与应办事项记录
-/
def check_0653c7d0b8f3_20 : Rule :=
  ⟨"长城所在地县级人民政府", "实行长城保护员管理制度，聘请长城保护员对长城进行看护、巡查，并给予适当补助", .duty⟩
theorem rule_0653c7d0b8f3_20 (e : Evidence) :
    review check_0653c7d0b8f3_20 e = finding check_0653c7d0b8f3_20.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_20.office check_0653c7d0b8f3_20.remit = .yes :=
  seen_iff check_0653c7d0b8f3_20 e
example : tests check_0653c7d0b8f3_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三条（节选）　县级以上人民政府负责领导本行政区域的防沙治沙工作。
机构身份与职责记录
-/
def check_e821804081ee_3 : Rule :=
  ⟨"县级以上人民政府", "领导本行政区域的防沙治沙工作", .responsible⟩
theorem rule_e821804081ee_3 (e : Evidence) :
    review check_e821804081ee_3 e = finding check_e821804081ee_3.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_3.office check_e821804081ee_3.remit = .yes :=
  seen_iff check_e821804081ee_3 e
example : tests check_e821804081ee_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第五条（节选）　县级以上人民政府应当将防沙治沙纳入国民经济和社会发展规划以及年度计划，将防沙治沙所需经费纳入本级财政预算，并随着财政收入的增长逐步增加。
机构身份与应办事项记录
-/
def check_e821804081ee_5 : Rule :=
  ⟨"县级以上人民政府", "将防沙治沙纳入国民经济和社会发展规划以及年度计划，将防沙治沙所需经费纳入本级财政预算，并随着财政收入的增长逐步增加", .duty⟩
theorem rule_e821804081ee_5 (e : Evidence) :
    review check_e821804081ee_5 e = finding check_e821804081ee_5.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_5.office check_e821804081ee_5.remit = .yes :=
  seen_iff check_e821804081ee_5 e
example : tests check_e821804081ee_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第六条（节选）　县级以上人民政府应当按照国家有关规定，根据防沙治沙的面积和难易程度，给予从事防沙治沙活动的单位和个人资金补助、财政贴息以及依法减免税费等优惠。
机构身份与应办事项记录
-/
def check_e821804081ee_6 : Rule :=
  ⟨"县级以上人民政府", "按照国家有关规定，根据防沙治沙的面积和难易程度，给予从事防沙治沙活动的单位和个人资金补助、财政贴息以及依法减免税费等优惠", .duty⟩
theorem rule_e821804081ee_6 (e : Evidence) :
    review check_e821804081ee_6 e = finding check_e821804081ee_6.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_6.office check_e821804081ee_6.remit = .yes :=
  seen_iff check_e821804081ee_6 e
example : tests check_e821804081ee_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第八条（节选）　各级人民政府应当组织有关部门开展防沙治沙知识的宣传教育，增强公民防沙治沙的意识，提高公民防沙治沙的能力。
机构身份与应办事项记录
-/
def check_e821804081ee_8 : Rule :=
  ⟨"各级人民政府", "组织有关部门开展防沙治沙知识的宣传教育，增强公民防沙治沙的意识，提高公民防沙治沙的能力", .duty⟩
theorem rule_e821804081ee_8 (e : Evidence) :
    review check_e821804081ee_8 e = finding check_e821804081ee_8.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_8.office check_e821804081ee_8.remit = .yes :=
  seen_iff check_e821804081ee_8 e
example : tests check_e821804081ee_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第九条（节选）　县级以上人民政府应当建立防沙治沙任期目标责任考核奖惩制度。
机构身份与应办事项记录
-/
def check_e821804081ee_9 : Rule :=
  ⟨"县级以上人民政府", "建立防沙治沙任期目标责任考核奖惩制度", .duty⟩
theorem rule_e821804081ee_9 (e : Evidence) :
    review check_e821804081ee_9 e = finding check_e821804081ee_9.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_9.office check_e821804081ee_9.remit = .yes :=
  seen_iff check_e821804081ee_9 e
example : tests check_e821804081ee_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十八条（节选）　各级人民政府应当做好风沙危害区域的草原建设和管理。
机构身份与应办事项记录
-/
def check_e821804081ee_18 : Rule :=
  ⟨"各级人民政府", "做好风沙危害区域的草原建设和管理", .duty⟩
theorem rule_e821804081ee_18 (e : Evidence) :
    review check_e821804081ee_18 e = finding check_e821804081ee_18.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_18.office check_e821804081ee_18.remit = .yes :=
  seen_iff check_e821804081ee_18 e
example : tests check_e821804081ee_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十条（节选）　各级人民政府应当鼓励发展替代燃料，开发利用沼气、风能、太阳能等能源,逐步改变沙化土地所在地区依赖植被资源生产、生活的方式。
机构身份与应办事项记录
-/
def check_e821804081ee_20 : Rule :=
  ⟨"各级人民政府", "鼓励发展替代燃料，开发利用沼气、风能、太阳能等能源,逐步改变沙化土地所在地区依赖植被资源生产、生活的方式", .duty⟩
theorem rule_e821804081ee_20 (e : Evidence) :
    review check_e821804081ee_20 e = finding check_e821804081ee_20.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_20.office check_e821804081ee_20.remit = .yes :=
  seen_iff check_e821804081ee_20 e
example : tests check_e821804081ee_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十二条（节选）　县级以上人民政府林业草原、农业农村、水利、自然资源、生态环境等有关部门应当对开发和开采单位的生态环境保护以及地表植被恢复情况进行监督检查。
机构身份与应办事项记录
-/
def check_e821804081ee_22 : Rule :=
  ⟨"县级以上人民政府林业草原、农业农村、水利、自然资源、生态环境等有关部门", "对开发和开采单位的生态环境保护以及地表植被恢复情况进行监督检查", .duty⟩
theorem rule_e821804081ee_22 (e : Evidence) :
    review check_e821804081ee_22 e = finding check_e821804081ee_22.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_22.office check_e821804081ee_22.remit = .yes :=
  seen_iff check_e821804081ee_22 e
example : tests check_e821804081ee_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十五条（节选）　县级以上人民政府应当合理配置水资源，推广、利用节水技术，建设配套水源工程和小型蓄水节水设施，提高水资源利用率，保障沙化土地所在地区的生态用水。
机构身份与应办事项记录
-/
def check_e821804081ee_25 : Rule :=
  ⟨"县级以上人民政府", "合理配置水资源，推广、利用节水技术，建设配套水源工程和小型蓄水节水设施，提高水资源利用率，保障沙化土地所在地区的生态用水", .duty⟩
theorem rule_e821804081ee_25 (e : Evidence) :
    review check_e821804081ee_25 e = finding check_e821804081ee_25.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_25.office check_e821804081ee_25.remit = .yes :=
  seen_iff check_e821804081ee_25 e
example : tests check_e821804081ee_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十七条（节选）　县级以上人民政府及其林业草原管理部门应当对治理责任的落实情况进行监督检查。
机构身份与应办事项记录
-/
def check_e821804081ee_27 : Rule :=
  ⟨"县级以上人民政府及其林业草原管理部门", "对治理责任的落实情况进行监督检查", .duty⟩
theorem rule_e821804081ee_27 (e : Evidence) :
    review check_e821804081ee_27 e = finding check_e821804081ee_27.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_27.office check_e821804081ee_27.remit = .yes :=
  seen_iff check_e821804081ee_27 e
example : tests check_e821804081ee_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十九条（节选）　县级以上人民政府应当加强公益性治沙技术推广服务体系的建设。
机构身份与应办事项记录
-/
def check_e821804081ee_29 : Rule :=
  ⟨"县级以上人民政府", "加强公益性治沙技术推广服务体系的建设", .duty⟩
theorem rule_e821804081ee_29 (e : Evidence) :
    review check_e821804081ee_29 e = finding check_e821804081ee_29.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_29.office check_e821804081ee_29.remit = .yes :=
  seen_iff check_e821804081ee_29 e
example : tests check_e821804081ee_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十四条（节选）　县级人民政府应当建立健全植被管护制度，根据需要在乡（镇）、村建立植被管护组织，确定管护人员，明确管护责任，严格保护植被。
机构身份与应办事项记录
-/
def check_e821804081ee_34 : Rule :=
  ⟨"县级人民政府", "建立健全植被管护制度，根据需要在乡（镇）、村建立植被管护组织，确定管护人员，明确管护责任，严格保护植被", .duty⟩
theorem rule_e821804081ee_34 (e : Evidence) :
    review check_e821804081ee_34 e = finding check_e821804081ee_34.role true ↔ e.sameCase = true ∧
    e.identity check_e821804081ee_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e821804081ee_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e821804081ee_34.office check_e821804081ee_34.remit = .yes :=
  seen_iff check_e821804081ee_34 e
example : tests check_e821804081ee_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第九条（节选）　地震工作主管部门应当支持群测群防工作，提高依靠社会力量收集、分析地震短期和临震宏观异常信息的能力。
机构身份与应办事项记录
-/
def check_32d46db29ecb_9 : Rule :=
  ⟨"地震工作主管部门", "支持群测群防工作，提高依靠社会力量收集、分析地震短期和临震宏观异常信息的能力", .duty⟩
theorem rule_32d46db29ecb_9 (e : Evidence) :
    review check_32d46db29ecb_9 e = finding check_32d46db29ecb_9.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_9.office check_32d46db29ecb_9.remit = .yes :=
  seen_iff check_32d46db29ecb_9 e
example : tests check_32d46db29ecb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十七条（节选）　住房城乡建设等行业主管部门应当将抗震设防要求作为建设项目审查的必备条件。
机构身份与应办事项记录
-/
def check_32d46db29ecb_17 : Rule :=
  ⟨"住房城乡建设等行业主管部门", "将抗震设防要求作为建设项目审查的必备条件", .duty⟩
theorem rule_32d46db29ecb_17 (e : Evidence) :
    review check_32d46db29ecb_17 e = finding check_32d46db29ecb_17.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_17.office check_32d46db29ecb_17.remit = .yes :=
  seen_iff check_32d46db29ecb_17 e
example : tests check_32d46db29ecb_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十九条（节选）　地震安全性评价单位应当按照国家有关标准进行地震安全性评价，并对地震安全性评价报告的质量终身负责。
机构身份与应办事项记录
-/
def check_32d46db29ecb_19 : Rule :=
  ⟨"地震安全性评价单位", "按照国家有关标准进行地震安全性评价，并对地震安全性评价报告的质量终身负责", .duty⟩
theorem rule_32d46db29ecb_19 (e : Evidence) :
    review check_32d46db29ecb_19 e = finding check_32d46db29ecb_19.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_19.office check_32d46db29ecb_19.remit = .yes :=
  seen_iff check_32d46db29ecb_19 e
example : tests check_32d46db29ecb_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十一条（节选）　住房城乡建设主管部门应当会同地震工作等主管部门，制定农村建筑技术人员培训规划和年度计划并组织实施，编制农村民居抗震设计图集和施工技术指南，并免费提供。
机构身份与应办事项记录
-/
def check_32d46db29ecb_21 : Rule :=
  ⟨"住房城乡建设主管部门", "会同地震工作等主管部门，制定农村建筑技术人员培训规划和年度计划并组织实施，编制农村民居抗震设计图集和施工技术指南，并免费提供", .duty⟩
theorem rule_32d46db29ecb_21 (e : Evidence) :
    review check_32d46db29ecb_21 e = finding check_32d46db29ecb_21.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_21.office check_32d46db29ecb_21.remit = .yes :=
  seen_iff check_32d46db29ecb_21 e
example : tests check_32d46db29ecb_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十六条（节选）　地震工作主管部门应当会同有关主管部门、乡（镇）人民政府、街道办事处，开展地震安全民居示范工程、地震安全示范社区、防震减灾科普教育示范学校等防震减灾示范单位创建工作。
机构身份与应办事项记录
-/
def check_32d46db29ecb_26 : Rule :=
  ⟨"地震工作主管部门", "会同有关主管部门、乡（镇）人民政府、街道办事处，开展地震安全民居示范工程、地震安全示范社区、防震减灾科普教育示范学校等防震减灾示范单位创建工作", .duty⟩
theorem rule_32d46db29ecb_26 (e : Evidence) :
    review check_32d46db29ecb_26 e = finding check_32d46db29ecb_26.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_26.office check_32d46db29ecb_26.remit = .yes :=
  seen_iff check_32d46db29ecb_26 e
example : tests check_32d46db29ecb_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十七条（节选）　地震工作等主管部门应当加强防震减灾知识的宣传和教育工作。
机构身份与应办事项记录
-/
def check_32d46db29ecb_27 : Rule :=
  ⟨"地震工作等主管部门", "加强防震减灾知识的宣传和教育工作", .duty⟩
theorem rule_32d46db29ecb_27 (e : Evidence) :
    review check_32d46db29ecb_27 e = finding check_32d46db29ecb_27.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_27.office check_32d46db29ecb_27.remit = .yes :=
  seen_iff check_32d46db29ecb_27 e
example : tests check_32d46db29ecb_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十七条（节选）　地震灾区人民政府及有关主管部门应当优先恢复供电、供水、供气等企业的生产，为恢复灾区群众生活和农业、工业、服务业生产经营提供条件。
机构身份与应办事项记录
-/
def check_32d46db29ecb_37 : Rule :=
  ⟨"地震灾区人民政府及有关主管部门", "优先恢复供电、供水、供气等企业的生产，为恢复灾区群众生活和农业、工业、服务业生产经营提供条件", .duty⟩
theorem rule_32d46db29ecb_37 (e : Evidence) :
    review check_32d46db29ecb_37 e = finding check_32d46db29ecb_37.role true ↔ e.sameCase = true ∧
    e.identity check_32d46db29ecb_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32d46db29ecb_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32d46db29ecb_37.office check_32d46db29ecb_37.remit = .yes :=
  seen_iff check_32d46db29ecb_37 e
example : tests check_32d46db29ecb_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五条（节选）　县级以上人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，并将保护、保存经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_5 : Rule :=
  ⟨"县级以上人民政府", "将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，并将保护、保存经费列入本级财政预算", .duty⟩
theorem rule_a37e4e8b3cfc_5 (e : Evidence) :
    review check_a37e4e8b3cfc_5 e = finding check_a37e4e8b3cfc_5.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_5.office check_a37e4e8b3cfc_5.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_5 e
example : tests check_a37e4e8b3cfc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第六条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内非物质文化遗产的保护、保存工作。
机构身份与职责记录
-/
def check_a37e4e8b3cfc_6 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "本行政区域内非物质文化遗产的保护、保存工作", .responsible⟩
theorem rule_a37e4e8b3cfc_6 (e : Evidence) :
    review check_a37e4e8b3cfc_6 e = finding check_a37e4e8b3cfc_6.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_6.office check_a37e4e8b3cfc_6.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_6 e
example : tests check_a37e4e8b3cfc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第八条（节选）　县级以上人民政府应当鼓励和支持公民、法人和其他组织参与非物质文化遗产保护、保存工作。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_8 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持公民、法人和其他组织参与非物质文化遗产保护、保存工作", .duty⟩
theorem rule_a37e4e8b3cfc_8 (e : Evidence) :
    review check_a37e4e8b3cfc_8 e = finding check_a37e4e8b3cfc_8.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_8.office check_a37e4e8b3cfc_8.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_8 e
example : tests check_a37e4e8b3cfc_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十条（节选）　县级以上人民政府应当对本行政区域内非物质文化遗产的种类、数量、分布、生存环境、保护现状等情况组织调查。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_10 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内非物质文化遗产的种类、数量、分布、生存环境、保护现状等情况组织调查", .duty⟩
theorem rule_a37e4e8b3cfc_10 (e : Evidence) :
    review check_a37e4e8b3cfc_10 e = finding check_a37e4e8b3cfc_10.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_10.office check_a37e4e8b3cfc_10.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_10 e
example : tests check_a37e4e8b3cfc_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十三条（节选）　县级以上人民政府文化和旅游主管部门应当综合运用图片、文字、录音、录像、数字化多媒体等形式，建立规范化的非物质文化遗产档案及相关数据库，并依法向社会公开。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_13 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "综合运用图片、文字、录音、录像、数字化多媒体等形式，建立规范化的非物质文化遗产档案及相关数据库，并依法向社会公开", .duty⟩
theorem rule_a37e4e8b3cfc_13 (e : Evidence) :
    review check_a37e4e8b3cfc_13 e = finding check_a37e4e8b3cfc_13.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_13.office check_a37e4e8b3cfc_13.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_13 e
example : tests check_a37e4e8b3cfc_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十七条（节选）　公民、法人和其他组织可以向县级以上人民政府文化和旅游主管部门提出列入代表性项目名录的项目建议。
机构身份与可选事项记录
-/
def check_a37e4e8b3cfc_17 : Rule :=
  ⟨"公民、法人和其他组织", "向县级以上人民政府文化和旅游主管部门提出列入代表性项目名录的项目建议", .permission⟩
theorem rule_a37e4e8b3cfc_17 (e : Evidence) :
    review check_a37e4e8b3cfc_17 e = finding check_a37e4e8b3cfc_17.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_17.office check_a37e4e8b3cfc_17.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_17 e
example : tests check_a37e4e8b3cfc_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十八条（节选）　县级以上人民政府文化和旅游主管部门负责本级非物质文化遗产代表性项目名录的评审工作，并及时报请本级人民政府批准并公布。
机构身份与职责记录
-/
def check_a37e4e8b3cfc_18 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "本级非物质文化遗产代表性项目名录的评审工作，并及时报请本级人民政府批准并公布", .responsible⟩
theorem rule_a37e4e8b3cfc_18 (e : Evidence) :
    review check_a37e4e8b3cfc_18 e = finding check_a37e4e8b3cfc_18.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_18.office check_a37e4e8b3cfc_18.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_18 e
example : tests check_a37e4e8b3cfc_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十九条（节选）　县级以上人民政府文化和旅游主管部门应当建立非物质文化遗产评审专家库，并向社会公布。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_19 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "建立非物质文化遗产评审专家库，并向社会公布", .duty⟩
theorem rule_a37e4e8b3cfc_19 (e : Evidence) :
    review check_a37e4e8b3cfc_19 e = finding check_a37e4e8b3cfc_19.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_19.office check_a37e4e8b3cfc_19.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_19 e
example : tests check_a37e4e8b3cfc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十条（节选）　县级以上人民政府文化和旅游主管部门应当组织专家对拟列入非物质文化遗产代表性项目名录的项目进行评审。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_20 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "组织专家对拟列入非物质文化遗产代表性项目名录的项目进行评审", .duty⟩
theorem rule_a37e4e8b3cfc_20 (e : Evidence) :
    review check_a37e4e8b3cfc_20 e = finding check_a37e4e8b3cfc_20.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_20.office check_a37e4e8b3cfc_20.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_20 e
example : tests check_a37e4e8b3cfc_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十四条（节选）　县级以上人民政府文化和旅游主管部门应当根据需要，采取经费补助、提供传承场所等方式，扶持代表性传承人开展传承活动。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_24 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "根据需要，采取经费补助、提供传承场所等方式，扶持代表性传承人开展传承活动", .duty⟩
theorem rule_a37e4e8b3cfc_24 (e : Evidence) :
    review check_a37e4e8b3cfc_24 e = finding check_a37e4e8b3cfc_24.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_24.office check_a37e4e8b3cfc_24.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_24 e
example : tests check_a37e4e8b3cfc_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十条（节选）　县级以上人民政府文化和旅游主管部门应当会同人力资源社会保障等有关部门组织代表性传承人、后继人才及相关从业者参加非物质文化遗产技能培训。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_30 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "会同人力资源社会保障等有关部门组织代表性传承人、后继人才及相关从业者参加非物质文化遗产技能培训", .duty⟩
theorem rule_a37e4e8b3cfc_30 (e : Evidence) :
    review check_a37e4e8b3cfc_30 e = finding check_a37e4e8b3cfc_30.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_30.office check_a37e4e8b3cfc_30.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_30 e
example : tests check_a37e4e8b3cfc_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十一条（节选）　县级以上人民政府文化和旅游、商务等有关部门应当开展具有区域特色的非物质文化遗产宣传活动，促进非物质文化遗产的传承与传播。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_31 : Rule :=
  ⟨"县级以上人民政府文化和旅游、商务等有关部门", "开展具有区域特色的非物质文化遗产宣传活动，促进非物质文化遗产的传承与传播", .duty⟩
theorem rule_a37e4e8b3cfc_31 (e : Evidence) :
    review check_a37e4e8b3cfc_31 e = finding check_a37e4e8b3cfc_31.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_31.office check_a37e4e8b3cfc_31.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_31 e
example : tests check_a37e4e8b3cfc_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十四条（节选）　文化馆（站）、图书馆、博物馆、美术馆等公共文化机构可以设立非物质文化遗产展示区，为代表性传承人开展授徒、传艺、交流等传承活动提供必要的场所。
机构身份与可选事项记录
-/
def check_a37e4e8b3cfc_34 : Rule :=
  ⟨"文化馆（站）、图书馆、博物馆、美术馆等公共文化机构", "设立非物质文化遗产展示区，为代表性传承人开展授徒、传艺、交流等传承活动提供必要的场所", .permission⟩
theorem rule_a37e4e8b3cfc_34 (e : Evidence) :
    review check_a37e4e8b3cfc_34 e = finding check_a37e4e8b3cfc_34.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_34.office check_a37e4e8b3cfc_34.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_34 e
example : tests check_a37e4e8b3cfc_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十五条（节选）　公共文化机构、研究机构等单位应当妥善保管非物质文化遗产资料和实物,并进行整理、归档、研究、展示或者依法出版。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_35 : Rule :=
  ⟨"公共文化机构、研究机构等单位", "妥善保管非物质文化遗产资料和实物,并进行整理、归档、研究、展示或者依法出版", .duty⟩
theorem rule_a37e4e8b3cfc_35 (e : Evidence) :
    review check_a37e4e8b3cfc_35 e = finding check_a37e4e8b3cfc_35.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_35.office check_a37e4e8b3cfc_35.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_35 e
example : tests check_a37e4e8b3cfc_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十六条（节选）　县级以上人民政府文化和旅游主管部门应当指定具备收藏或者保管条件的公共文化机构,对本行政区域内具有代表性的非物质文化遗产文字资料和实物进行征集、收购或者接受捐赠。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_36 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "指定具备收藏或者保管条件的公共文化机构,对本行政区域内具有代表性的非物质文化遗产文字资料和实物进行征集、收购或者接受捐赠", .duty⟩
theorem rule_a37e4e8b3cfc_36 (e : Evidence) :
    review check_a37e4e8b3cfc_36 e = finding check_a37e4e8b3cfc_36.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_36.office check_a37e4e8b3cfc_36.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_36 e
example : tests check_a37e4e8b3cfc_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十九条（节选）　县级以上人民政府文化和旅游主管部门应当建立非物质文化遗产濒危项目目录。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_39 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "建立非物质文化遗产濒危项目目录", .duty⟩
theorem rule_a37e4e8b3cfc_39 (e : Evidence) :
    review check_a37e4e8b3cfc_39 e = finding check_a37e4e8b3cfc_39.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_39.office check_a37e4e8b3cfc_39.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_39 e
example : tests check_a37e4e8b3cfc_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十一条（节选）　县级以上人民政府应当对与非物质文化遗产代表性项目相关的建筑物、场所、遗迹及其附属物予以保护。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_41 : Rule :=
  ⟨"县级以上人民政府", "对与非物质文化遗产代表性项目相关的建筑物、场所、遗迹及其附属物予以保护", .duty⟩
theorem rule_a37e4e8b3cfc_41 (e : Evidence) :
    review check_a37e4e8b3cfc_41 e = finding check_a37e4e8b3cfc_41.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_41.office check_a37e4e8b3cfc_41.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_41 e
example : tests check_a37e4e8b3cfc_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十二条（节选）　县级以上人民政府市场监管、版权管理等有关部门应当支持和指导代表性传承人、项目保护单位等，通过申请专利、注册商标、地理标志和著作权登记等方式，对代表性项目进行知识产权保护。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_42 : Rule :=
  ⟨"县级以上人民政府市场监管、版权管理等有关部门", "支持和指导代表性传承人、项目保护单位等，通过申请专利、注册商标、地理标志和著作权登记等方式，对代表性项目进行知识产权保护", .duty⟩
theorem rule_a37e4e8b3cfc_42 (e : Evidence) :
    review check_a37e4e8b3cfc_42 e = finding check_a37e4e8b3cfc_42.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_42.office check_a37e4e8b3cfc_42.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_42 e
example : tests check_a37e4e8b3cfc_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十三条（节选）　县级以上人民政府文化和旅游主管部门应当每年对本级非物质文化遗产代表性项目的保护情况进行评估，并向社会公开评估结果。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_43 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "每年对本级非物质文化遗产代表性项目的保护情况进行评估，并向社会公开评估结果", .duty⟩
theorem rule_a37e4e8b3cfc_43 (e : Evidence) :
    review check_a37e4e8b3cfc_43 e = finding check_a37e4e8b3cfc_43.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_43.office check_a37e4e8b3cfc_43.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_43 e
example : tests check_a37e4e8b3cfc_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十五条（节选）　县级以上人民政府应当对合理开发利用非物质文化遗产代表性项目的单位和个人予以扶持。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_45 : Rule :=
  ⟨"县级以上人民政府", "对合理开发利用非物质文化遗产代表性项目的单位和个人予以扶持", .duty⟩
theorem rule_a37e4e8b3cfc_45 (e : Evidence) :
    review check_a37e4e8b3cfc_45 e = finding check_a37e4e8b3cfc_45.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_45.office check_a37e4e8b3cfc_45.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_45 e
example : tests check_a37e4e8b3cfc_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十六条（节选）　县级以上人民政府文化和旅游主管部门应当将非物质文化遗产传承基地、保护设施纳入主题旅游线路，开发具有非物质文化遗产特点的旅游项目和旅游产品。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_46 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "将非物质文化遗产传承基地、保护设施纳入主题旅游线路，开发具有非物质文化遗产特点的旅游项目和旅游产品", .duty⟩
theorem rule_a37e4e8b3cfc_46 (e : Evidence) :
    review check_a37e4e8b3cfc_46 e = finding check_a37e4e8b3cfc_46.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_46.office check_a37e4e8b3cfc_46.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_46 e
example : tests check_a37e4e8b3cfc_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十八条（节选）　县级以上人民政府应当支持有条件的单位建设非物质文化遗产孵化创业基地、产业孵化器等创业创新平台。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_48 : Rule :=
  ⟨"县级以上人民政府", "支持有条件的单位建设非物质文化遗产孵化创业基地、产业孵化器等创业创新平台", .duty⟩
theorem rule_a37e4e8b3cfc_48 (e : Evidence) :
    review check_a37e4e8b3cfc_48 e = finding check_a37e4e8b3cfc_48.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_48.office check_a37e4e8b3cfc_48.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_48 e
example : tests check_a37e4e8b3cfc_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十九条（节选）　县级以上人民政府文化和旅游主管部门应当鼓励和支持公民、法人和其他组织通过融资、合作、入股等方式利用非物质文化遗产代表性项目，挖掘其所蕴含的文化价值和经济价值，开发具有地方特色的文化产品和服务。
机构身份与应办事项记录
-/
def check_a37e4e8b3cfc_49 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "鼓励和支持公民、法人和其他组织通过融资、合作、入股等方式利用非物质文化遗产代表性项目，挖掘其所蕴含的文化价值和经济价值，开发具有地方特色的文化产品和服务", .duty⟩
theorem rule_a37e4e8b3cfc_49 (e : Evidence) :
    review check_a37e4e8b3cfc_49 e = finding check_a37e4e8b3cfc_49.role true ↔ e.sameCase = true ∧
    e.identity check_a37e4e8b3cfc_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a37e4e8b3cfc_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a37e4e8b3cfc_49.office check_a37e4e8b3cfc_49.remit = .yes :=
  seen_iff check_a37e4e8b3cfc_49 e
example : tests check_a37e4e8b3cfc_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第七条（节选）　县级以上各级人民代表大会常务委员会可以采取听取和审议政府专项工作报告、执法检查、询问和质询、特定问题调查等方式，对本级和下级预算、决算进行监督。
机构身份与可选事项记录
-/
def check_8df3b1e7bbc7_7 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "采取听取和审议政府专项工作报告、执法检查、询问和质询、特定问题调查等方式，对本级和下级预算、决算进行监督", .permission⟩
theorem rule_8df3b1e7bbc7_7 (e : Evidence) :
    review check_8df3b1e7bbc7_7 e = finding check_8df3b1e7bbc7_7.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_7.office check_8df3b1e7bbc7_7.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_7 e
example : tests check_8df3b1e7bbc7_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第八条（节选）　县级以上各级人民代表大会常务委员会应当建立预算审查前听取人大代表和社会各界意见建议的工作机制。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_8 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "建立预算审查前听取人大代表和社会各界意见建议的工作机制", .duty⟩
theorem rule_8df3b1e7bbc7_8 (e : Evidence) :
    review check_8df3b1e7bbc7_8 e = finding check_8df3b1e7bbc7_8.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_8.office check_8df3b1e7bbc7_8.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_8 e
example : tests check_8df3b1e7bbc7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第九条（节选）　县级以上各级人民代表大会常务委员会可以通过成立人大财经代表小组等形式，组织本级人大代表参与预算审查监督的相关活动。
机构身份与可选事项记录
-/
def check_8df3b1e7bbc7_9 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "通过成立人大财经代表小组等形式，组织本级人大代表参与预算审查监督的相关活动", .permission⟩
theorem rule_8df3b1e7bbc7_9 (e : Evidence) :
    review check_8df3b1e7bbc7_9 e = finding check_8df3b1e7bbc7_9.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_9.office check_8df3b1e7bbc7_9.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_9 e
example : tests check_8df3b1e7bbc7_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十一条（节选）　县级以上各级人民政府审计部门应当加强对财政资金绩效和政策执行的审计监督，并在向本级人民代表大会常务委员会报告年度预算执行和其他财政收支情况的审计工作报告时予以重点反映。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_11 : Rule :=
  ⟨"县级以上各级人民政府审计部门", "加强对财政资金绩效和政策执行的审计监督，并在向本级人民代表大会常务委员会报告年度预算执行和其他财政收支情况的审计工作报告时予以重点反映", .duty⟩
theorem rule_8df3b1e7bbc7_11 (e : Evidence) :
    review check_8df3b1e7bbc7_11 e = finding check_8df3b1e7bbc7_11.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_11.office check_8df3b1e7bbc7_11.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_11 e
example : tests check_8df3b1e7bbc7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十三条（节选）　设区的市人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会相关工作机构研究提出意见。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_13 : Rule :=
  ⟨"设区的市人民政府财政部门", "在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会相关工作机构研究提出意见", .duty⟩
theorem rule_8df3b1e7bbc7_13 (e : Evidence) :
    review check_8df3b1e7bbc7_13 e = finding check_8df3b1e7bbc7_13.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_13.office check_8df3b1e7bbc7_13.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_13 e
example : tests check_8df3b1e7bbc7_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十五条（节选）　县级以上各级人民代表大会常务委员会有关工作机构可以组织对本级部门预算草案、重点支出和重大投资项目进行专题评估。
机构身份与可选事项记录
-/
def check_8df3b1e7bbc7_15 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会有关工作机构", "组织对本级部门预算草案、重点支出和重大投资项目进行专题评估", .permission⟩
theorem rule_8df3b1e7bbc7_15 (e : Evidence) :
    review check_8df3b1e7bbc7_15 e = finding check_8df3b1e7bbc7_15.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_15.office check_8df3b1e7bbc7_15.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_15 e
example : tests check_8df3b1e7bbc7_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十六条（节选）　县级以上人民政府财政、发改、国资、人力资源和社会保障、税务等部门的相关负责人应当到会听取审查意见，对预算草案初步方案进行说明，并回答询问。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_16 : Rule :=
  ⟨"县级以上人民政府财政、发改、国资、人力资源和社会保障、税务等部门的相关负责人", "到会听取审查意见，对预算草案初步方案进行说明，并回答询问", .duty⟩
theorem rule_8df3b1e7bbc7_16 (e : Evidence) :
    review check_8df3b1e7bbc7_16 e = finding check_8df3b1e7bbc7_16.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_16.office check_8df3b1e7bbc7_16.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_16 e
example : tests check_8df3b1e7bbc7_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十七条（节选）　政府相关部门的负责人应当到会听取审查意见，并回答询问。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_17 : Rule :=
  ⟨"政府相关部门的负责人", "到会听取审查意见，并回答询问", .duty⟩
theorem rule_8df3b1e7bbc7_17 (e : Evidence) :
    review check_8df3b1e7bbc7_17 e = finding check_8df3b1e7bbc7_17.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_17.office check_8df3b1e7bbc7_17.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_17 e
example : tests check_8df3b1e7bbc7_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十二条（节选）　县级以上各级人民代表大会常务委员会应当在每年六月至九月期间听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_22 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "在每年六月至九月期间听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告", .duty⟩
theorem rule_8df3b1e7bbc7_22 (e : Evidence) :
    review check_8df3b1e7bbc7_22 e = finding check_8df3b1e7bbc7_22.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_22.office check_8df3b1e7bbc7_22.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_22 e
example : tests check_8df3b1e7bbc7_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十三条（节选）　县级以上各级人民政府财政部门应当向本级人民代表大会财政经济委员会、常务委员会有关工作机构按月报送预算收支报表和财政收支情况分析简报，按季度报送上级转移支付、对下级转移支付情况和本级预算收支变化情况。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_23 : Rule :=
  ⟨"县级以上各级人民政府财政部门", "向本级人民代表大会财政经济委员会、常务委员会有关工作机构按月报送预算收支报表和财政收支情况分析简报，按季度报送上级转移支付、对下级转移支付情况和本级预算收支变化情况", .duty⟩
theorem rule_8df3b1e7bbc7_23 (e : Evidence) :
    review check_8df3b1e7bbc7_23 e = finding check_8df3b1e7bbc7_23.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_23.office check_8df3b1e7bbc7_23.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_23 e
example : tests check_8df3b1e7bbc7_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十四条（节选）　县级以上各级人民代表大会常务委员会可以对本级部门预算、重点支出和重大投资项目的执行情况进行监督。
机构身份与可选事项记录
-/
def check_8df3b1e7bbc7_24 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "对本级部门预算、重点支出和重大投资项目的执行情况进行监督", .permission⟩
theorem rule_8df3b1e7bbc7_24 (e : Evidence) :
    review check_8df3b1e7bbc7_24 e = finding check_8df3b1e7bbc7_24.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_24.office check_8df3b1e7bbc7_24.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_24 e
example : tests check_8df3b1e7bbc7_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十五条（节选）　县级以上各级人民代表大会常务委员会应当与本级政府财政部门实现预算联网，逐步实现与政府税务、社保、国资、审计等部门的联网，实现预算审查监督信息化。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_25 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "与本级政府财政部门实现预算联网，逐步实现与政府税务、社保、国资、审计等部门的联网，实现预算审查监督信息化", .duty⟩
theorem rule_8df3b1e7bbc7_25 (e : Evidence) :
    review check_8df3b1e7bbc7_25 e = finding check_8df3b1e7bbc7_25.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_25.office check_8df3b1e7bbc7_25.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_25 e
example : tests check_8df3b1e7bbc7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十九条（节选）　县级以上各级人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案提交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_29 : Rule :=
  ⟨"县级以上各级人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案提交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见", .duty⟩
theorem rule_8df3b1e7bbc7_29 (e : Evidence) :
    review check_8df3b1e7bbc7_29 e = finding check_8df3b1e7bbc7_29.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_29.office check_8df3b1e7bbc7_29.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_29 e
example : tests check_8df3b1e7bbc7_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十条（节选）　财政部门应当在收到初步审查意见或研究意见后十日内，将研究处理情况以书面报告形式予以反馈。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_30 : Rule :=
  ⟨"财政部门", "在收到初步审查意见或研究意见后十日内，将研究处理情况以书面报告形式予以反馈", .duty⟩
theorem rule_8df3b1e7bbc7_30 (e : Evidence) :
    review check_8df3b1e7bbc7_30 e = finding check_8df3b1e7bbc7_30.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_30.office check_8df3b1e7bbc7_30.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_30 e
example : tests check_8df3b1e7bbc7_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十一条（节选）　县级以上各级人民代表大会财政经济委员会应当向本级人民代表大会常务委员会提出关于预算调整方案的审查结果报告。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_31 : Rule :=
  ⟨"县级以上各级人民代表大会财政经济委员会", "向本级人民代表大会常务委员会提出关于预算调整方案的审查结果报告", .duty⟩
theorem rule_8df3b1e7bbc7_31 (e : Evidence) :
    review check_8df3b1e7bbc7_31 e = finding check_8df3b1e7bbc7_31.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_31.office check_8df3b1e7bbc7_31.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_31 e
example : tests check_8df3b1e7bbc7_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十四条（节选）　县级以上各级人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准决算草案的三十日前，将上一年度本级决算草案送交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_34 : Rule :=
  ⟨"县级以上各级人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查和批准决算草案的三十日前，将上一年度本级决算草案送交本级人民代表大会财政经济委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构研究提出意见", .duty⟩
theorem rule_8df3b1e7bbc7_34 (e : Evidence) :
    review check_8df3b1e7bbc7_34 e = finding check_8df3b1e7bbc7_34.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_34.office check_8df3b1e7bbc7_34.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_34 e
example : tests check_8df3b1e7bbc7_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十五条（节选）　财政部门应当在收到初步审查意见或者研究意见后十日内，将研究处理情况以书面报告形式予以反馈。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_35 : Rule :=
  ⟨"财政部门", "在收到初步审查意见或者研究意见后十日内，将研究处理情况以书面报告形式予以反馈", .duty⟩
theorem rule_8df3b1e7bbc7_35 (e : Evidence) :
    review check_8df3b1e7bbc7_35 e = finding check_8df3b1e7bbc7_35.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_35.office check_8df3b1e7bbc7_35.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_35 e
example : tests check_8df3b1e7bbc7_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十七条（节选）　县级以上各级人民代表大会财政经济委员会应当向本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_37 : Rule :=
  ⟨"县级以上各级人民代表大会财政经济委员会", "向本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告", .duty⟩
theorem rule_8df3b1e7bbc7_37 (e : Evidence) :
    review check_8df3b1e7bbc7_37 e = finding check_8df3b1e7bbc7_37.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_37.office check_8df3b1e7bbc7_37.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_37 e
example : tests check_8df3b1e7bbc7_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十八条（节选）　县级以上各级人民政府审计部门应当在本级人民代表大会常务委员会举行会议审查和批准决算草案前，向本级人民代表大会财政经济委员会、常务委员会有关工作机构汇报上一年度本级预算执行和其他财政收支的审计情况。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_38 : Rule :=
  ⟨"县级以上各级人民政府审计部门", "在本级人民代表大会常务委员会举行会议审查和批准决算草案前，向本级人民代表大会财政经济委员会、常务委员会有关工作机构汇报上一年度本级预算执行和其他财政收支的审计情况", .duty⟩
theorem rule_8df3b1e7bbc7_38 (e : Evidence) :
    review check_8df3b1e7bbc7_38 e = finding check_8df3b1e7bbc7_38.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_38.office check_8df3b1e7bbc7_38.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_38 e
example : tests check_8df3b1e7bbc7_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十九条（节选）　县级以上各级人民政府应当向本级人民代表大会常务委员会提出上一年度预算执行和其他财政收支的审计工作报告。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_39 : Rule :=
  ⟨"县级以上各级人民政府", "向本级人民代表大会常务委员会提出上一年度预算执行和其他财政收支的审计工作报告", .duty⟩
theorem rule_8df3b1e7bbc7_39 (e : Evidence) :
    review check_8df3b1e7bbc7_39 e = finding check_8df3b1e7bbc7_39.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_39.office check_8df3b1e7bbc7_39.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_39 e
example : tests check_8df3b1e7bbc7_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四十条（节选）　本级人民政府应当在决议规定的期限内，将执行决议的情况向本级人民代表大会常务委员会报告。
机构身份与应办事项记录
-/
def check_8df3b1e7bbc7_40 : Rule :=
  ⟨"本级人民政府", "在决议规定的期限内，将执行决议的情况向本级人民代表大会常务委员会报告", .duty⟩
theorem rule_8df3b1e7bbc7_40 (e : Evidence) :
    review check_8df3b1e7bbc7_40 e = finding check_8df3b1e7bbc7_40.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_40.office check_8df3b1e7bbc7_40.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_40 e
example : tests check_8df3b1e7bbc7_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十五条（节选）　接种单位应当对责任区域内适龄儿童预防接种情况进行调查登记，建立儿童预防接种档案。
机构身份与应办事项记录
-/
def check_e7c441122edf_15 : Rule :=
  ⟨"接种单位", "对责任区域内适龄儿童预防接种情况进行调查登记，建立儿童预防接种档案", .duty⟩
theorem rule_e7c441122edf_15 (e : Evidence) :
    review check_e7c441122edf_15 e = finding check_e7c441122edf_15.role true ↔ e.sameCase = true ∧
    e.identity check_e7c441122edf_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7c441122edf_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7c441122edf_15.office check_e7c441122edf_15.remit = .yes :=
  seen_iff check_e7c441122edf_15 e
example : tests check_e7c441122edf_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十条（节选）　县级以上人民政府卫生行政主管部门应当加强预防接种门诊规范化建设和管理，加强对预防接种人员的专业培训和考核。
机构身份与应办事项记录
-/
def check_e7c441122edf_30 : Rule :=
  ⟨"县级以上人民政府卫生行政主管部门", "加强预防接种门诊规范化建设和管理，加强对预防接种人员的专业培训和考核", .duty⟩
theorem rule_e7c441122edf_30 (e : Evidence) :
    review check_e7c441122edf_30 e = finding check_e7c441122edf_30.role true ↔ e.sameCase = true ∧
    e.identity check_e7c441122edf_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7c441122edf_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7c441122edf_30.office check_e7c441122edf_30.remit = .yes :=
  seen_iff check_e7c441122edf_30 e
example : tests check_e7c441122edf_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第四条（节选）　食品小作坊、小经营店和食品小摊点经营者应当依照食品安全法律、法规以及食品安全标准从事生产经营活动，诚信自律，对食品安全负责。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_4 : Rule :=
  ⟨"食品小作坊、小经营店和食品小摊点经营者", "依照食品安全法律、法规以及食品安全标准从事生产经营活动，诚信自律，对食品安全负责", .duty⟩
theorem rule_a1ca83c44c25_4 (e : Evidence) :
    review check_a1ca83c44c25_4 e = finding check_a1ca83c44c25_4.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_4.office check_a1ca83c44c25_4.remit = .yes :=
  seen_iff check_a1ca83c44c25_4 e
example : tests check_a1ca83c44c25_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好食品小作坊、小经营店和食品小摊点的食品安全监督管理和宣传指导工作。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "协助有关部门做好食品小作坊、小经营店和食品小摊点的食品安全监督管理和宣传指导工作", .duty⟩
theorem rule_a1ca83c44c25_5 (e : Evidence) :
    review check_a1ca83c44c25_5 e = finding check_a1ca83c44c25_5.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_5.office check_a1ca83c44c25_5.remit = .yes :=
  seen_iff check_a1ca83c44c25_5 e
example : tests check_a1ca83c44c25_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第六条（节选）　县级以上人民政府食品安全监督管理部门负责食品小作坊、小经营店和食品小摊点的食品安全监督管理，负责食品小作坊、小经营店的注册登记和相关管理服务工作。
机构身份与职责记录
-/
def check_a1ca83c44c25_6 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "食品小作坊、小经营店和食品小摊点的食品安全监督管理，负责食品小作坊、小经营店的注册登记和相关管理服务工作", .responsible⟩
theorem rule_a1ca83c44c25_6 (e : Evidence) :
    review check_a1ca83c44c25_6 e = finding check_a1ca83c44c25_6.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_6.office check_a1ca83c44c25_6.remit = .yes :=
  seen_iff check_a1ca83c44c25_6 e
example : tests check_a1ca83c44c25_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第七条（节选）　县级以上人民政府应当按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小经营店和食品小摊点生产经营的集中场所和街区，建设基础配套设施，鼓励和支持生产经营者改善生产经营条件和工艺技术，提高食品安全水平。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_7 : Rule :=
  ⟨"县级以上人民政府", "按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小经营店和食品小摊点生产经营的集中场所和街区，建设基础配套设施，鼓励和支持生产经营者改善生产经营条件和工艺技术，提高食品安全水平", .duty⟩
theorem rule_a1ca83c44c25_7 (e : Evidence) :
    review check_a1ca83c44c25_7 e = finding check_a1ca83c44c25_7.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_7.office check_a1ca83c44c25_7.remit = .yes :=
  seen_iff check_a1ca83c44c25_7 e
example : tests check_a1ca83c44c25_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第八条（节选）　食品行业协会应当加强行业自律，建立食品小作坊、小经营店和食品小摊点行业规范和奖惩机制，提供食品安全信息、技术等服务，推动行业诚信建设，宣传、普及食品安全知识。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_8 : Rule :=
  ⟨"食品行业协会", "加强行业自律，建立食品小作坊、小经营店和食品小摊点行业规范和奖惩机制，提供食品安全信息、技术等服务，推动行业诚信建设，宣传、普及食品安全知识", .duty⟩
theorem rule_a1ca83c44c25_8 (e : Evidence) :
    review check_a1ca83c44c25_8 e = finding check_a1ca83c44c25_8.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_8.office check_a1ca83c44c25_8.remit = .yes :=
  seen_iff check_a1ca83c44c25_8 e
example : tests check_a1ca83c44c25_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十四条（节选）　县级以上人民政府应当将食品小作坊、小经营店和食品小摊点的监督管理纳入本行政区域食品安全年度监督管理计划并组织实施。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_24 : Rule :=
  ⟨"县级以上人民政府", "将食品小作坊、小经营店和食品小摊点的监督管理纳入本行政区域食品安全年度监督管理计划并组织实施", .duty⟩
theorem rule_a1ca83c44c25_24 (e : Evidence) :
    review check_a1ca83c44c25_24 e = finding check_a1ca83c44c25_24.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_24.office check_a1ca83c44c25_24.remit = .yes :=
  seen_iff check_a1ca83c44c25_24 e
example : tests check_a1ca83c44c25_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十六条（节选）　县级以上人民政府食品安全监督管理部门应当建立食品小作坊、小经营店和食品小摊点食品安全信用档案，记录证件颁发、监督检查结果、违法行为查处等情况。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_26 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "建立食品小作坊、小经营店和食品小摊点食品安全信用档案，记录证件颁发、监督检查结果、违法行为查处等情况", .duty⟩
theorem rule_a1ca83c44c25_26 (e : Evidence) :
    review check_a1ca83c44c25_26 e = finding check_a1ca83c44c25_26.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_26.office check_a1ca83c44c25_26.remit = .yes :=
  seen_iff check_a1ca83c44c25_26 e
example : tests check_a1ca83c44c25_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十一条（节选）　县级以上人民政府食品安全监督管理部门应当加强对食品小作坊、小经营店和食品小摊点从业人员食品安全法律、法规，食品安全标准的教育培训，督促遵守食品安全法律、法规。
机构身份与应办事项记录
-/
def check_a1ca83c44c25_31 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "加强对食品小作坊、小经营店和食品小摊点从业人员食品安全法律、法规，食品安全标准的教育培训，督促遵守食品安全法律、法规", .duty⟩
theorem rule_a1ca83c44c25_31 (e : Evidence) :
    review check_a1ca83c44c25_31 e = finding check_a1ca83c44c25_31.role true ↔ e.sameCase = true ∧
    e.identity check_a1ca83c44c25_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1ca83c44c25_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1ca83c44c25_31.office check_a1ca83c44c25_31.remit = .yes :=
  seen_iff check_a1ca83c44c25_31 e
example : tests check_a1ca83c44c25_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
