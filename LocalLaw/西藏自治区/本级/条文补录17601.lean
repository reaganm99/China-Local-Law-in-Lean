import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十八条（节选）　综合档案馆负责收集管理历史档案和本级机关、社会团体、事业组织、国有企业所形成的各种门类的档案。
同一办理主体的机构身份与职责记录
-/
def check_2baa97a9bbce_18 : Rule :=
  ⟨"综合档案馆", "收集管理历史档案和本级机关、社会团体、事业组织、国有企业所形成的各种门类的档案", .responsible⟩
theorem rule_2baa97a9bbce_18 (e : Evidence) :
    review check_2baa97a9bbce_18 e = finding check_2baa97a9bbce_18.role true ↔ e.sameCase = true ∧
    e.identity check_2baa97a9bbce_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2baa97a9bbce_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2baa97a9bbce_18.office check_2baa97a9bbce_18.remit = .yes :=
  seen_iff check_2baa97a9bbce_18 e
example : tests check_2baa97a9bbce_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十九条（节选）　专门档案馆负责收集管理专门领域或者特殊载体形态的档案。
同一办理主体的机构身份与职责记录
-/
def check_2baa97a9bbce_19 : Rule :=
  ⟨"专门档案馆", "收集管理专门领域或者特殊载体形态的档案", .responsible⟩
theorem rule_2baa97a9bbce_19 (e : Evidence) :
    review check_2baa97a9bbce_19 e = finding check_2baa97a9bbce_19.role true ↔ e.sameCase = true ∧
    e.identity check_2baa97a9bbce_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2baa97a9bbce_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2baa97a9bbce_19.office check_2baa97a9bbce_19.remit = .yes :=
  seen_iff check_2baa97a9bbce_19 e
example : tests check_2baa97a9bbce_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十条（节选）　部门档案馆负责收集管理本部门及所属单位的档案。
同一办理主体的机构身份与职责记录
-/
def check_2baa97a9bbce_20 : Rule :=
  ⟨"部门档案馆", "收集管理本部门及所属单位的档案", .responsible⟩
theorem rule_2baa97a9bbce_20 (e : Evidence) :
    review check_2baa97a9bbce_20 e = finding check_2baa97a9bbce_20.role true ↔ e.sameCase = true ∧
    e.identity check_2baa97a9bbce_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2baa97a9bbce_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2baa97a9bbce_20.office check_2baa97a9bbce_20.remit = .yes :=
  seen_iff check_2baa97a9bbce_20 e
example : tests check_2baa97a9bbce_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十一条（节选）　企业事业单位档案馆负责收集管理本单位及其所属机构形成的档案。
同一办理主体的机构身份与职责记录
-/
def check_2baa97a9bbce_21 : Rule :=
  ⟨"企业事业单位档案馆", "收集管理本单位及其所属机构形成的档案", .responsible⟩
theorem rule_2baa97a9bbce_21 (e : Evidence) :
    review check_2baa97a9bbce_21 e = finding check_2baa97a9bbce_21.role true ↔ e.sameCase = true ∧
    e.identity check_2baa97a9bbce_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2baa97a9bbce_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2baa97a9bbce_21.office check_2baa97a9bbce_21.remit = .yes :=
  seen_iff check_2baa97a9bbce_21 e
example : tests check_2baa97a9bbce_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十七条（节选）　村（社区）社会治安综合治理中心主要负责组织实施网格化和双联户的服务管理，组织协调矛盾纠纷化解，受理群众求助投诉，落实社会治安管理、实有人口和特殊人群服务管理以及铁路护路联防等工作。
同一办理主体的机构身份与职责记录
-/
def check_80f33d97f99c_17 : Rule :=
  ⟨"村（社区）社会治安综合治理中心", "组织实施网格化和双联户的服务管理，组织协调矛盾纠纷化解，受理群众求助投诉，落实社会治安管理、实有人口和特殊人群服务管理以及铁路护路联防等工作", .responsible⟩
theorem rule_80f33d97f99c_17 (e : Evidence) :
    review check_80f33d97f99c_17 e = finding check_80f33d97f99c_17.role true ↔ e.sameCase = true ∧
    e.identity check_80f33d97f99c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80f33d97f99c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80f33d97f99c_17.office check_80f33d97f99c_17.remit = .yes :=
  seen_iff check_80f33d97f99c_17 e
example : tests check_80f33d97f99c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十一条（节选）　民航管理机构、民用机场所在地县级人民政府以及各驻场单位应当根据突发事件应急预案组织应急救援的人员培训和演练，提高应急救援能力。
同一办理主体的机构身份与应办事项记录
-/
def check_655d09f74285_21 : Rule :=
  ⟨"民航管理机构、民用机场所在地县级人民政府以及各驻场单位", "根据突发事件应急预案组织应急救援的人员培训和演练，提高应急救援能力", .duty⟩
theorem rule_655d09f74285_21 (e : Evidence) :
    review check_655d09f74285_21 e = finding check_655d09f74285_21.role true ↔ e.sameCase = true ∧
    e.identity check_655d09f74285_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_655d09f74285_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_655d09f74285_21.office check_655d09f74285_21.remit = .yes :=
  seen_iff check_655d09f74285_21 e
example : tests check_655d09f74285_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十五条（节选）　水利工程管理单位具体负责水利工程的运行维护和安全管理。
同一办理主体的机构身份与职责记录
-/
def check_f40b13485c62_15 : Rule :=
  ⟨"水利工程管理单位", "水利工程的运行维护和安全管理", .responsible⟩
theorem rule_f40b13485c62_15 (e : Evidence) :
    review check_f40b13485c62_15 e = finding check_f40b13485c62_15.role true ↔ e.sameCase = true ∧
    e.identity check_f40b13485c62_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f40b13485c62_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f40b13485c62_15.office check_f40b13485c62_15.remit = .yes :=
  seen_iff check_f40b13485c62_15 e
example : tests check_f40b13485c62_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第七条（节选）　县级以上各级人民政府及其有关部门，负责监督检查本条例的执行。
同一办理主体的机构身份与职责记录
-/
def check_573444d651a1_7 : Rule :=
  ⟨"县级以上各级人民政府及其有关部门", "监督检查本条例的执行", .responsible⟩
theorem rule_573444d651a1_7 (e : Evidence) :
    review check_573444d651a1_7 e = finding check_573444d651a1_7.role true ↔ e.sameCase = true ∧
    e.identity check_573444d651a1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_573444d651a1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_573444d651a1_7.office check_573444d651a1_7.remit = .yes :=
  seen_iff check_573444d651a1_7 e
example : tests check_573444d651a1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第十六条（节选）　市场监督管理部门负责对机动车安全技术检验机构进行资格管理和计量认证管理，定期对机动车安全技术检验设备和交通安全监测设备进行检定。
同一办理主体的机构身份与职责记录
-/
def check_cd73cbb174f5_16 : Rule :=
  ⟨"市场监督管理部门", "对机动车安全技术检验机构进行资格管理和计量认证管理，定期对机动车安全技术检验设备和交通安全监测设备进行检定", .responsible⟩
theorem rule_cd73cbb174f5_16 (e : Evidence) :
    review check_cd73cbb174f5_16 e = finding check_cd73cbb174f5_16.role true ↔ e.sameCase = true ∧
    e.identity check_cd73cbb174f5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd73cbb174f5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd73cbb174f5_16.office check_cd73cbb174f5_16.remit = .yes :=
  seen_iff check_cd73cbb174f5_16 e
example : tests check_cd73cbb174f5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
