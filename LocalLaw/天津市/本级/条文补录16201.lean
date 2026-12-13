import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十三条（节选）　代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告。
分句明示机构与承办事项
-/
def check_6c08b68ed8d9_53 : Rule :=
  ⟨"代表资格审查委员会", "依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告", .responsible⟩
theorem rule_6c08b68ed8d9_53 (e : Evidence) :
    review check_6c08b68ed8d9_53 e = finding check_6c08b68ed8d9_53.role true ↔ e.sameCase = true ∧
    e.identity check_6c08b68ed8d9_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c08b68ed8d9_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c08b68ed8d9_53.office check_6c08b68ed8d9_53.remit = .yes :=
  seen_iff check_6c08b68ed8d9_53 e
example : tests check_6c08b68ed8d9_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十四条（节选）　居民委员会和村民委员会协助政府做好工作，督促适龄儿童、少年入学。
分句明示机构与承办事项
-/
def check_a5d0d9d206bc_14 : Rule :=
  ⟨"居民委员会和村民委员会", "协助政府做好工作，督促适龄儿童、少年入学", .responsible⟩
theorem rule_a5d0d9d206bc_14 (e : Evidence) :
    review check_a5d0d9d206bc_14 e = finding check_a5d0d9d206bc_14.role true ↔ e.sameCase = true ∧
    e.identity check_a5d0d9d206bc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5d0d9d206bc_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5d0d9d206bc_14.office check_a5d0d9d206bc_14.remit = .yes :=
  seen_iff check_a5d0d9d206bc_14 e
example : tests check_a5d0d9d206bc_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十八条（节选）　市和区人民政府分别设立母婴保健医学技术鉴定委员会（以下简称鉴定委员会）。
分句明示机构与承办事项
-/
def check_2f6c88a4c174_28 : Rule :=
  ⟨"市和区人民政府", "分别设立母婴保健医学技术鉴定委员会（以下简称鉴定委员会）", .responsible⟩
theorem rule_2f6c88a4c174_28 (e : Evidence) :
    review check_2f6c88a4c174_28 e = finding check_2f6c88a4c174_28.role true ↔ e.sameCase = true ∧
    e.identity check_2f6c88a4c174_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f6c88a4c174_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f6c88a4c174_28.office check_2f6c88a4c174_28.remit = .yes :=
  seen_iff check_2f6c88a4c174_28 e
example : tests check_2f6c88a4c174_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十七条（节选）　工程监理单位依据合同约定代表建设单位，按照国家和本市相关标准和规范对建设工程的施工质量、施工安全、合理工期和建设资金使用等情况进行监督。
分句明示机构与承办事项
-/
def check_11269947277d_17 : Rule :=
  ⟨"工程监理单位", "依据合同约定代表建设单位，按照国家和本市相关标准和规范对建设工程的施工质量、施工安全、合理工期和建设资金使用等情况进行监督", .responsible⟩
theorem rule_11269947277d_17 (e : Evidence) :
    review check_11269947277d_17 e = finding check_11269947277d_17.role true ↔ e.sameCase = true ∧
    e.identity check_11269947277d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11269947277d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11269947277d_17.office check_11269947277d_17.remit = .yes :=
  seen_iff check_11269947277d_17 e
example : tests check_11269947277d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十四条（节选）　区人民政府公安、卫生健康、教育等部门按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查。
分句明示机构与承办事项
-/
def check_944667664713_14 : Rule :=
  ⟨"区人民政府公安、卫生健康、教育等部门", "按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查", .responsible⟩
theorem rule_944667664713_14 (e : Evidence) :
    review check_944667664713_14 e = finding check_944667664713_14.role true ↔ e.sameCase = true ∧
    e.identity check_944667664713_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_944667664713_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_944667664713_14.office check_944667664713_14.remit = .yes :=
  seen_iff check_944667664713_14 e
example : tests check_944667664713_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第三条（节选）　本市控制吸烟工作实行积极引导、公众参与、单位负责、依法监管的原则。
分句明示机构与承办事项
-/
def check_50f9571e3ab5_3 : Rule :=
  ⟨"本市控制吸烟工作实行积极引导、公众参与、单位", "负责、依法监管的原则", .responsible⟩
theorem rule_50f9571e3ab5_3 (e : Evidence) :
    review check_50f9571e3ab5_3 e = finding check_50f9571e3ab5_3.role true ↔ e.sameCase = true ∧
    e.identity check_50f9571e3ab5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50f9571e3ab5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50f9571e3ab5_3.office check_50f9571e3ab5_3.remit = .yes :=
  seen_iff check_50f9571e3ab5_3 e
example : tests check_50f9571e3ab5_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第六条（节选）　市生态环境主管部门会同发展改革、交通运输、市场监管等有关部门，依托市政务数据共享平台建立包含基础数据、排放检验、监督抽测、超标处罚、维修治理等信息在内的机动车和非道路移动机械排放污染防治信息系统，实现资源整合、信息共享、实时更新。
分句明示机构与承办事项
-/
def check_2f951d25b636_6 : Rule :=
  ⟨"市生态环境主管部门", "会同发展改革、交通运输、市场监管等有关部门，依托市政务数据共享平台建立包含基础数据、排放检验、监督抽测、超标处罚、维修治理等信息在内的机动车和非道路移动机械排放污染防治信息系统，实现资源整合、信息共享、实时更新", .responsible⟩
theorem rule_2f951d25b636_6 (e : Evidence) :
    review check_2f951d25b636_6 e = finding check_2f951d25b636_6.role true ↔ e.sameCase = true ∧
    e.identity check_2f951d25b636_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f951d25b636_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f951d25b636_6.office check_2f951d25b636_6.remit = .yes :=
  seen_iff check_2f951d25b636_6 e
example : tests check_2f951d25b636_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第九条（节选）　市规划资源主管部门按照国家相关要求定期开展全市湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，完善湿地资源管理档案，建立统一的信息发布和共享机制。
分句明示机构与承办事项
-/
def check_39ebd596ca3b_9 : Rule :=
  ⟨"市规划资源主管部门", "按照国家相关要求定期开展全市湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，完善湿地资源管理档案，建立统一的信息发布和共享机制", .responsible⟩
theorem rule_39ebd596ca3b_9 (e : Evidence) :
    review check_39ebd596ca3b_9 e = finding check_39ebd596ca3b_9.role true ↔ e.sameCase = true ∧
    e.identity check_39ebd596ca3b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39ebd596ca3b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39ebd596ca3b_9.office check_39ebd596ca3b_9.remit = .yes :=
  seen_iff check_39ebd596ca3b_9 e
example : tests check_39ebd596ca3b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十三条（节选）　市和相关区人民政府有关部门按照职责分工，对绿色生态屏障管控地区内湿地实行优先保护、科学恢复、合理利用，发挥湿地涵养水源、保护生物多样性、改善生态环境的作用。
分句明示机构与承办事项
-/
def check_61ba3e15cbbf_13 : Rule :=
  ⟨"市和相关区人民政府有关部门", "按照职责分工，对绿色生态屏障管控地区内湿地实行优先保护、科学恢复、合理利用，发挥湿地涵养水源、保护生物多样性、改善生态环境的作用", .responsible⟩
theorem rule_61ba3e15cbbf_13 (e : Evidence) :
    review check_61ba3e15cbbf_13 e = finding check_61ba3e15cbbf_13.role true ↔ e.sameCase = true ∧
    e.identity check_61ba3e15cbbf_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_61ba3e15cbbf_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_61ba3e15cbbf_13.office check_61ba3e15cbbf_13.remit = .yes :=
  seen_iff check_61ba3e15cbbf_13 e
example : tests check_61ba3e15cbbf_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五条（节选）　职业教育实行政府统筹、分级管理、部门协同，发挥行业企业主体作用，支持社会力量积极参与。
分句明示机构与承办事项
-/
def check_8b2b9d4ca953_5 : Rule :=
  ⟨"职业教育实行政府", "统筹、分级管理、部门协同，发挥行业企业主体作用，支持社会力量积极参与", .responsible⟩
theorem rule_8b2b9d4ca953_5 (e : Evidence) :
    review check_8b2b9d4ca953_5 e = finding check_8b2b9d4ca953_5.role true ↔ e.sameCase = true ∧
    e.identity check_8b2b9d4ca953_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b2b9d4ca953_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b2b9d4ca953_5.office check_8b2b9d4ca953_5.remit = .yes :=
  seen_iff check_8b2b9d4ca953_5 e
example : tests check_8b2b9d4ca953_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第五条（节选）　市场监管、公安、交通运输、生态环境、城市管理、水务、卫生健康、邮政等部门按照职责分工，做好野生动物保护相关工作。
分句明示机构与承办事项
-/
def check_898ca07b41fa_5 : Rule :=
  ⟨"市场监管、公安、交通运输、生态环境、城市管理、水务、卫生健康、邮政等部门", "按照职责分工，做好野生动物保护相关工作", .responsible⟩
theorem rule_898ca07b41fa_5 (e : Evidence) :
    review check_898ca07b41fa_5 e = finding check_898ca07b41fa_5.role true ↔ e.sameCase = true ∧
    e.identity check_898ca07b41fa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898ca07b41fa_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898ca07b41fa_5.office check_898ca07b41fa_5.remit = .yes :=
  seen_iff check_898ca07b41fa_5 e
example : tests check_898ca07b41fa_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
