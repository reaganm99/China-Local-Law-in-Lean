import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第八条（节选）　县级以上人民政府应当支持相关科研机构、高等院校等开展湿地保护恢复与利用的科学技术研究，推广湿地保护先进技术，开展湿地保护的交流与合作。
机构身份与应办事项记录
-/
def check_36065208b626_8 : Rule :=
  ⟨"县级以上人民政府", "支持相关科研机构、高等院校等开展湿地保护恢复与利用的科学技术研究，推广湿地保护先进技术，开展湿地保护的交流与合作", .duty⟩
theorem rule_36065208b626_8 (e : Evidence) :
    review check_36065208b626_8 e = finding check_36065208b626_8.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_8.office check_36065208b626_8.remit = .yes :=
  seen_iff check_36065208b626_8 e
example : tests check_36065208b626_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第九条（节选）　各级人民政府以及有关主管部门应当加强湿地保护的宣传教育工作，开展多种形式的宣传教育活动。
机构身份与应办事项记录
-/
def check_36065208b626_9 : Rule :=
  ⟨"各级人民政府以及有关主管部门", "加强湿地保护的宣传教育工作，开展多种形式的宣传教育活动", .duty⟩
theorem rule_36065208b626_9 (e : Evidence) :
    review check_36065208b626_9 e = finding check_36065208b626_9.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_9.office check_36065208b626_9.remit = .yes :=
  seen_iff check_36065208b626_9 e
example : tests check_36065208b626_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十四条（节选）　设区的市、县级人民政府林业主管部门应当根据上一级人民政府批准的湿地保护规划，会同有关主管部门编制本级行政区域湿地保护规划，报本级人民政府批准后组织实施，并报上一级人民政府林业主管部门以及有关主管部门备案。
机构身份与应办事项记录
-/
def check_36065208b626_14 : Rule :=
  ⟨"设区的市、县级人民政府林业主管部门", "根据上一级人民政府批准的湿地保护规划，会同有关主管部门编制本级行政区域湿地保护规划，报本级人民政府批准后组织实施，并报上一级人民政府林业主管部门以及有关主管部门备案", .duty⟩
theorem rule_36065208b626_14 (e : Evidence) :
    review check_36065208b626_14 e = finding check_36065208b626_14.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_14.office check_36065208b626_14.remit = .yes :=
  seen_iff check_36065208b626_14 e
example : tests check_36065208b626_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十八条（节选）　县级以上人民政府应当采取建立湿地自然保护区、湿地公园、湿地保护小区等方式对湿地进行保护。
机构身份与应办事项记录
-/
def check_36065208b626_18 : Rule :=
  ⟨"县级以上人民政府", "采取建立湿地自然保护区、湿地公园、湿地保护小区等方式对湿地进行保护", .duty⟩
theorem rule_36065208b626_18 (e : Evidence) :
    review check_36065208b626_18 e = finding check_36065208b626_18.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_18.office check_36065208b626_18.remit = .yes :=
  seen_iff check_36065208b626_18 e
example : tests check_36065208b626_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十五条（节选）　尚未建立自然保护区、湿地公园、湿地保护小区的湿地所在地县级以上人民政府应当根据湿地保护实际情况，采取必要的管理和技术措施，保持湿地的自然特性和生态特征，防止湿地生态功能退化。
机构身份与应办事项记录
-/
def check_36065208b626_25 : Rule :=
  ⟨"尚未建立自然保护区、湿地公园、湿地保护小区的湿地所在地县级以上人民政府", "根据湿地保护实际情况，采取必要的管理和技术措施，保持湿地的自然特性和生态特征，防止湿地生态功能退化", .duty⟩
theorem rule_36065208b626_25 (e : Evidence) :
    review check_36065208b626_25 e = finding check_36065208b626_25.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_25.office check_36065208b626_25.remit = .yes :=
  seen_iff check_36065208b626_25 e
example : tests check_36065208b626_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十七条（节选）　县级以上人民政府林业主管部门应当定期向本级人民政府和上一级林业主管部门报告湿地的保护和管理情况，并抄送同级人民政府有关主管部门。
机构身份与应办事项记录
-/
def check_36065208b626_27 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "定期向本级人民政府和上一级林业主管部门报告湿地的保护和管理情况，并抄送同级人民政府有关主管部门", .duty⟩
theorem rule_36065208b626_27 (e : Evidence) :
    review check_36065208b626_27 e = finding check_36065208b626_27.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_27.office check_36065208b626_27.remit = .yes :=
  seen_iff check_36065208b626_27 e
example : tests check_36065208b626_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十条（节选）　县级以上人民政府应当根据湿地保护规划的要求，对生态功能出现退化的湿地组织生态修复。
机构身份与应办事项记录
-/
def check_36065208b626_30 : Rule :=
  ⟨"县级以上人民政府", "根据湿地保护规划的要求，对生态功能出现退化的湿地组织生态修复", .duty⟩
theorem rule_36065208b626_30 (e : Evidence) :
    review check_36065208b626_30 e = finding check_36065208b626_30.role true ↔ e.sameCase = true ∧
    e.identity check_36065208b626_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36065208b626_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36065208b626_30.office check_36065208b626_30.remit = .yes :=
  seen_iff check_36065208b626_30 e
example : tests check_36065208b626_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四条（节选）　漓江流域市、县人民政府负责漓江生态环境保护的管理、组织、协调和监督。
机构身份与职责记录
-/
def check_7f50d9566151_4 : Rule :=
  ⟨"漓江流域市、县人民政府", "漓江生态环境保护的管理、组织、协调和监督", .responsible⟩
theorem rule_7f50d9566151_4 (e : Evidence) :
    review check_7f50d9566151_4 e = finding check_7f50d9566151_4.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_4.office check_7f50d9566151_4.remit = .yes :=
  seen_iff check_7f50d9566151_4 e
example : tests check_7f50d9566151_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七条（节选）　漓江流域市、县人民政府应当安排并落实漓江流域生态环境保护资金。
机构身份与应办事项记录
-/
def check_7f50d9566151_7 : Rule :=
  ⟨"漓江流域市、县人民政府", "安排并落实漓江流域生态环境保护资金", .duty⟩
theorem rule_7f50d9566151_7 (e : Evidence) :
    review check_7f50d9566151_7 e = finding check_7f50d9566151_7.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_7.office check_7f50d9566151_7.remit = .yes :=
  seen_iff check_7f50d9566151_7 e
example : tests check_7f50d9566151_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十五条（节选）　漓江流域各级人民政府应当采取措施，推行节约用水措施，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业。
机构身份与应办事项记录
-/
def check_7f50d9566151_25 : Rule :=
  ⟨"漓江流域各级人民政府", "采取措施，推行节约用水措施，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业", .duty⟩
theorem rule_7f50d9566151_25 (e : Evidence) :
    review check_7f50d9566151_25 e = finding check_7f50d9566151_25.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_25.office check_7f50d9566151_25.remit = .yes :=
  seen_iff check_7f50d9566151_25 e
example : tests check_7f50d9566151_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十三条（节选）　漓江流域县级人民政府应当建设固体废弃物处置设施，加强固体废弃物排放管理，建设标准化垃圾处理厂（场），对城镇垃圾进行统一收集、集中处理，实现生活垃圾处理减量化、无害化和资源化。
机构身份与应办事项记录
-/
def check_7f50d9566151_33 : Rule :=
  ⟨"漓江流域县级人民政府", "建设固体废弃物处置设施，加强固体废弃物排放管理，建设标准化垃圾处理厂（场），对城镇垃圾进行统一收集、集中处理，实现生活垃圾处理减量化、无害化和资源化", .duty⟩
theorem rule_7f50d9566151_33 (e : Evidence) :
    review check_7f50d9566151_33 e = finding check_7f50d9566151_33.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_33.office check_7f50d9566151_33.remit = .yes :=
  seen_iff check_7f50d9566151_33 e
example : tests check_7f50d9566151_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十七条（节选）　漓江流域市、县人民政府应当加强对漓江流域环境的综合治理和生态农村建设，使之与自然景观相协调。
机构身份与应办事项记录
-/
def check_7f50d9566151_47 : Rule :=
  ⟨"漓江流域市、县人民政府", "加强对漓江流域环境的综合治理和生态农村建设，使之与自然景观相协调", .duty⟩
theorem rule_7f50d9566151_47 (e : Evidence) :
    review check_7f50d9566151_47 e = finding check_7f50d9566151_47.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_47.office check_7f50d9566151_47.remit = .yes :=
  seen_iff check_7f50d9566151_47 e
example : tests check_7f50d9566151_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十四条（节选）　漓江流域各级人民政府应当根据当地农业资源和农业环境状况，合理安排和调整农业产业结构，发展生态农业，减少农业污染，保护和改善农业生态环境。
机构身份与应办事项记录
-/
def check_7f50d9566151_54 : Rule :=
  ⟨"漓江流域各级人民政府", "根据当地农业资源和农业环境状况，合理安排和调整农业产业结构，发展生态农业，减少农业污染，保护和改善农业生态环境", .duty⟩
theorem rule_7f50d9566151_54 (e : Evidence) :
    review check_7f50d9566151_54 e = finding check_7f50d9566151_54.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_54.office check_7f50d9566151_54.remit = .yes :=
  seen_iff check_7f50d9566151_54 e
example : tests check_7f50d9566151_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十七条（节选）　政府有关部门应当加强引导、监督和服务，维护旅游秩序，保障游客安全。
机构身份与应办事项记录
-/
def check_7f50d9566151_57 : Rule :=
  ⟨"政府有关部门", "加强引导、监督和服务，维护旅游秩序，保障游客安全", .duty⟩
theorem rule_7f50d9566151_57 (e : Evidence) :
    review check_7f50d9566151_57 e = finding check_7f50d9566151_57.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_57.office check_7f50d9566151_57.remit = .yes :=
  seen_iff check_7f50d9566151_57 e
example : tests check_7f50d9566151_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十二条（节选）　漓江流域市、县人民政府及其有关部门应当按照各自职责，依法履行漓江流域生态环境保护监督检查职责。
机构身份与应办事项记录
-/
def check_7f50d9566151_62 : Rule :=
  ⟨"漓江流域市、县人民政府及其有关部门", "按照各自职责，依法履行漓江流域生态环境保护监督检查职责", .duty⟩
theorem rule_7f50d9566151_62 (e : Evidence) :
    review check_7f50d9566151_62 e = finding check_7f50d9566151_62.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_62.office check_7f50d9566151_62.remit = .yes :=
  seen_iff check_7f50d9566151_62 e
example : tests check_7f50d9566151_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十三条（节选）　漓江流域市、县、乡镇人民政府及其有关部门应当将漓江流域生态环境保护的内容纳入绩效考核。
机构身份与应办事项记录
-/
def check_7f50d9566151_63 : Rule :=
  ⟨"漓江流域市、县、乡镇人民政府及其有关部门", "将漓江流域生态环境保护的内容纳入绩效考核", .duty⟩
theorem rule_7f50d9566151_63 (e : Evidence) :
    review check_7f50d9566151_63 e = finding check_7f50d9566151_63.role true ↔ e.sameCase = true ∧
    e.identity check_7f50d9566151_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f50d9566151_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f50d9566151_63.office check_7f50d9566151_63.remit = .yes :=
  seen_iff check_7f50d9566151_63 e
example : tests check_7f50d9566151_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五条（节选）　烟草公司应当及时向烟叶种植者提供烟叶优良品种，并向烟叶种植者传授科学种植、烘烤、分级等技术。
机构身份与应办事项记录
-/
def check_4d61dcf6cbba_5 : Rule :=
  ⟨"烟草公司", "及时向烟叶种植者提供烟叶优良品种，并向烟叶种植者传授科学种植、烘烤、分级等技术", .duty⟩
theorem rule_4d61dcf6cbba_5 (e : Evidence) :
    review check_4d61dcf6cbba_5 e = finding check_4d61dcf6cbba_5.role true ↔ e.sameCase = true ∧
    e.identity check_4d61dcf6cbba_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d61dcf6cbba_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d61dcf6cbba_5.office check_4d61dcf6cbba_5.remit = .yes :=
  seen_iff check_4d61dcf6cbba_5 e
example : tests check_4d61dcf6cbba_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第六条（节选）　收购烟叶的烟草公司或者其委托单位应当根据县以上发展和改革行政主管部门下达的烟叶种植、收购计划，与烟叶种植者签订烟叶种植收购合同，约定烟叶种植面积、烟叶收购价格，确定双方的权利和义务。
机构身份与应办事项记录
-/
def check_4d61dcf6cbba_6 : Rule :=
  ⟨"收购烟叶的烟草公司或者其委托单位", "根据县以上发展和改革行政主管部门下达的烟叶种植、收购计划，与烟叶种植者签订烟叶种植收购合同，约定烟叶种植面积、烟叶收购价格，确定双方的权利和义务", .duty⟩
theorem rule_4d61dcf6cbba_6 (e : Evidence) :
    review check_4d61dcf6cbba_6 e = finding check_4d61dcf6cbba_6.role true ↔ e.sameCase = true ∧
    e.identity check_4d61dcf6cbba_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d61dcf6cbba_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d61dcf6cbba_6.office check_4d61dcf6cbba_6.remit = .yes :=
  seen_iff check_4d61dcf6cbba_6 e
example : tests check_4d61dcf6cbba_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十二条（节选）　质量技术监督部门会同烟草专卖行政主管部门负责烟叶收购标准的监督管理。
机构身份与职责记录
-/
def check_4d61dcf6cbba_12 : Rule :=
  ⟨"质量技术监督部门会同烟草专卖行政主管部门", "烟叶收购标准的监督管理", .responsible⟩
theorem rule_4d61dcf6cbba_12 (e : Evidence) :
    review check_4d61dcf6cbba_12 e = finding check_4d61dcf6cbba_12.role true ↔ e.sameCase = true ∧
    e.identity check_4d61dcf6cbba_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d61dcf6cbba_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d61dcf6cbba_12.office check_4d61dcf6cbba_12.remit = .yes :=
  seen_iff check_4d61dcf6cbba_12 e
example : tests check_4d61dcf6cbba_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十九条（节选）　烟草制品生产企业不得将其生产用的卷烟纸、滤嘴棒、烟用丝束、烟草专用机械转让给无烟草专卖生产企业许可证的单位和个人。
机构身份与禁止事项记录
-/
def check_4d61dcf6cbba_19 : Rule :=
  ⟨"烟草制品生产企业", "将其生产用的卷烟纸、滤嘴棒、烟用丝束、烟草专用机械转让给无烟草专卖生产企业许可证的单位和个人", .prohibition⟩
theorem rule_4d61dcf6cbba_19 (e : Evidence) :
    review check_4d61dcf6cbba_19 e = finding check_4d61dcf6cbba_19.role true ↔ e.sameCase = true ∧
    e.identity check_4d61dcf6cbba_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d61dcf6cbba_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d61dcf6cbba_19.office check_4d61dcf6cbba_19.remit = .yes :=
  seen_iff check_4d61dcf6cbba_19 e
example : tests check_4d61dcf6cbba_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内协助做好本辖区的燃气管理相关工作。
机构身份与应办事项记录
-/
def check_b298f7706940_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "在职责范围内协助做好本辖区的燃气管理相关工作", .duty⟩
theorem rule_b298f7706940_4 (e : Evidence) :
    review check_b298f7706940_4 e = finding check_b298f7706940_4.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_4.office check_b298f7706940_4.remit = .yes :=
  seen_iff check_b298f7706940_4 e
example : tests check_b298f7706940_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当采取措施，促进燃气科技进步，推广安全、节能、低碳、高效的燃气新技术、新工艺、新产品，提高燃气管理水平。
机构身份与应办事项记录
-/
def check_b298f7706940_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取措施，促进燃气科技进步，推广安全、节能、低碳、高效的燃气新技术、新工艺、新产品，提高燃气管理水平", .duty⟩
theorem rule_b298f7706940_7 (e : Evidence) :
    review check_b298f7706940_7 e = finding check_b298f7706940_7.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_7.office check_b298f7706940_7.remit = .yes :=
  seen_iff check_b298f7706940_7 e
example : tests check_b298f7706940_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十条（节选）　县级以上人民政府应当根据本行政区域燃气发展规划，加大对城乡燃气设施建设的投入力度，鼓励社会资本参与投资建设城乡燃气设施，有计划、分步骤推进乡镇燃气管网和设施建设，逐步推动农村地区使用管道供气。
机构身份与应办事项记录
-/
def check_b298f7706940_10 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域燃气发展规划，加大对城乡燃气设施建设的投入力度，鼓励社会资本参与投资建设城乡燃气设施，有计划、分步骤推进乡镇燃气管网和设施建设，逐步推动农村地区使用管道供气", .duty⟩
theorem rule_b298f7706940_10 (e : Evidence) :
    review check_b298f7706940_10 e = finding check_b298f7706940_10.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_10.office check_b298f7706940_10.remit = .yes :=
  seen_iff check_b298f7706940_10 e
example : tests check_b298f7706940_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十二条（节选）　燃气设施建设工程的建设、勘察、设计、施工和监理单位应当遵守有关法律、法规规定，执行国家和自治区有关标准、规范，确保燃气设施建设工程质量和安全。
机构身份与应办事项记录
-/
def check_b298f7706940_12 : Rule :=
  ⟨"燃气设施建设工程的建设、勘察、设计、施工和监理单位", "遵守有关法律、法规规定，执行国家和自治区有关标准、规范，确保燃气设施建设工程质量和安全", .duty⟩
theorem rule_b298f7706940_12 (e : Evidence) :
    review check_b298f7706940_12 e = finding check_b298f7706940_12.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_12.office check_b298f7706940_12.remit = .yes :=
  seen_iff check_b298f7706940_12 e
example : tests check_b298f7706940_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十九条（节选）　管道燃气经营者应当建立与燃气安全管理服务平台运行相适应的信息采集机制，汇集燃气经营服务数据并实时上传。
机构身份与应办事项记录
-/
def check_b298f7706940_39 : Rule :=
  ⟨"管道燃气经营者", "建立与燃气安全管理服务平台运行相适应的信息采集机制，汇集燃气经营服务数据并实时上传", .duty⟩
theorem rule_b298f7706940_39 (e : Evidence) :
    review check_b298f7706940_39 e = finding check_b298f7706940_39.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_39.office check_b298f7706940_39.remit = .yes :=
  seen_iff check_b298f7706940_39 e
example : tests check_b298f7706940_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十二条（节选）　城建档案管理机构以及管道燃气经营者应当在接到查询申请之日起三个工作日内给予书面答复。
机构身份与应办事项记录
-/
def check_b298f7706940_42 : Rule :=
  ⟨"城建档案管理机构以及管道燃气经营者", "在接到查询申请之日起三个工作日内给予书面答复", .duty⟩
theorem rule_b298f7706940_42 (e : Evidence) :
    review check_b298f7706940_42 e = finding check_b298f7706940_42.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_42.office check_b298f7706940_42.remit = .yes :=
  seen_iff check_b298f7706940_42 e
example : tests check_b298f7706940_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十九条（节选）　燃气管理部门应当建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、收费标准和服务质量的举报和投诉，并自收到举报或者投诉之日起十五个工作日内予以处理。
机构身份与应办事项记录
-/
def check_b298f7706940_49 : Rule :=
  ⟨"燃气管理部门", "建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、收费标准和服务质量的举报和投诉，并自收到举报或者投诉之日起十五个工作日内予以处理", .duty⟩
theorem rule_b298f7706940_49 (e : Evidence) :
    review check_b298f7706940_49 e = finding check_b298f7706940_49.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_49.office check_b298f7706940_49.remit = .yes :=
  seen_iff check_b298f7706940_49 e
example : tests check_b298f7706940_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十一条（节选）　设区的市人民政府应当推进燃气安全监督管理信息化建设，组织有关部门和单位推动建立统一的燃气安全管理服务平台，对燃气安全实行全过程监管，提高燃气行业安全监管能力。
机构身份与应办事项记录
-/
def check_b298f7706940_51 : Rule :=
  ⟨"设区的市人民政府", "推进燃气安全监督管理信息化建设，组织有关部门和单位推动建立统一的燃气安全管理服务平台，对燃气安全实行全过程监管，提高燃气行业安全监管能力", .duty⟩
theorem rule_b298f7706940_51 (e : Evidence) :
    review check_b298f7706940_51 e = finding check_b298f7706940_51.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_51.office check_b298f7706940_51.remit = .yes :=
  seen_iff check_b298f7706940_51 e
example : tests check_b298f7706940_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十七条（节选）　燃气管理、工业和信息化等有关部门应当加强对工业企业自建燃气设施使用安全的监督管理。
机构身份与应办事项记录
-/
def check_b298f7706940_57 : Rule :=
  ⟨"燃气管理、工业和信息化等有关部门", "加强对工业企业自建燃气设施使用安全的监督管理", .duty⟩
theorem rule_b298f7706940_57 (e : Evidence) :
    review check_b298f7706940_57 e = finding check_b298f7706940_57.role true ↔ e.sameCase = true ∧
    e.identity check_b298f7706940_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b298f7706940_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b298f7706940_57.office check_b298f7706940_57.remit = .yes :=
  seen_iff check_b298f7706940_57 e
example : tests check_b298f7706940_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四条（节选）　各级人民政府应当建立爱国卫生工作考核评价制度，创新方式方法，推动从环境卫生治理向全面社会健康管理转变，促进爱国卫生运动常态化、制度化。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_4 : Rule :=
  ⟨"各级人民政府", "建立爱国卫生工作考核评价制度，创新方式方法，推动从环境卫生治理向全面社会健康管理转变，促进爱国卫生运动常态化、制度化", .duty⟩
theorem rule_ffdad61ffdf1_4 (e : Evidence) :
    review check_ffdad61ffdf1_4 e = finding check_ffdad61ffdf1_4.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_4.office check_ffdad61ffdf1_4.remit = .yes :=
  seen_iff check_ffdad61ffdf1_4 e
example : tests check_ffdad61ffdf1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十二条（节选）　各单位应当建立环境卫生管理制度，确定责任人，完善卫生设施，保证室内外环境卫生达到规定标准，组织本单位人员参加爱国卫生运动，保护和促进单位人员健康。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_12 : Rule :=
  ⟨"各单位", "建立环境卫生管理制度，确定责任人，完善卫生设施，保证室内外环境卫生达到规定标准，组织本单位人员参加爱国卫生运动，保护和促进单位人员健康", .duty⟩
theorem rule_ffdad61ffdf1_12 (e : Evidence) :
    review check_ffdad61ffdf1_12 e = finding check_ffdad61ffdf1_12.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_12.office check_ffdad61ffdf1_12.remit = .yes :=
  seen_iff check_ffdad61ffdf1_12 e
example : tests check_ffdad61ffdf1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十四条（节选）　各级人民政府应当组织开展卫生创建工作，按照国家有关标准，制定和实施卫生创建规划和计划，为卫生城市、卫生县城、卫生乡镇、卫生村、卫生先进单位等创建活动提供保障。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_14 : Rule :=
  ⟨"各级人民政府", "组织开展卫生创建工作，按照国家有关标准，制定和实施卫生创建规划和计划，为卫生城市、卫生县城、卫生乡镇、卫生村、卫生先进单位等创建活动提供保障", .duty⟩
theorem rule_ffdad61ffdf1_14 (e : Evidence) :
    review check_ffdad61ffdf1_14 e = finding check_ffdad61ffdf1_14.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_14.office check_ffdad61ffdf1_14.remit = .yes :=
  seen_iff check_ffdad61ffdf1_14 e
example : tests check_ffdad61ffdf1_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十五条（节选）　各级人民政府应当在开展卫生创建的基础上，推进健康城市、健康村镇、健康社区建设，定期开展建设效果评价工作。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_15 : Rule :=
  ⟨"各级人民政府", "在开展卫生创建的基础上，推进健康城市、健康村镇、健康社区建设，定期开展建设效果评价工作", .duty⟩
theorem rule_ffdad61ffdf1_15 (e : Evidence) :
    review check_ffdad61ffdf1_15 e = finding check_ffdad61ffdf1_15.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_15.office check_ffdad61ffdf1_15.remit = .yes :=
  seen_iff check_ffdad61ffdf1_15 e
example : tests check_ffdad61ffdf1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十七条（节选）　各级人民政府以及有关部门应当组织开展多种形式的爱国卫生运动宣传教育，普及爱国卫生法律、法规和科学知识，提高公民参加爱国卫生运动的意识和能力。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_17 : Rule :=
  ⟨"各级人民政府以及有关部门", "组织开展多种形式的爱国卫生运动宣传教育，普及爱国卫生法律、法规和科学知识，提高公民参加爱国卫生运动的意识和能力", .duty⟩
theorem rule_ffdad61ffdf1_17 (e : Evidence) :
    review check_ffdad61ffdf1_17 e = finding check_ffdad61ffdf1_17.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_17.office check_ffdad61ffdf1_17.remit = .yes :=
  seen_iff check_ffdad61ffdf1_17 e
example : tests check_ffdad61ffdf1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十三条（节选）　学校、托幼机构、校外托管机构以及教育培训机构应当保证青少年、儿童学习、生活和活动等场所以及提供的膳食、饮用水等符合国家卫生标准。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_23 : Rule :=
  ⟨"学校、托幼机构、校外托管机构以及教育培训机构", "保证青少年、儿童学习、生活和活动等场所以及提供的膳食、饮用水等符合国家卫生标准", .duty⟩
theorem rule_ffdad61ffdf1_23 (e : Evidence) :
    review check_ffdad61ffdf1_23 e = finding check_ffdad61ffdf1_23.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_23.office check_ffdad61ffdf1_23.remit = .yes :=
  seen_iff check_ffdad61ffdf1_23 e
example : tests check_ffdad61ffdf1_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十五条（节选）　施工单位应当采取措施抑制扬尘、降低噪声，及时清运建筑土方、工程渣土、建筑垃圾，在施工工地设置硬质围挡，及时对施工现场进行清理和平整。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_25 : Rule :=
  ⟨"施工单位", "采取措施抑制扬尘、降低噪声，及时清运建筑土方、工程渣土、建筑垃圾，在施工工地设置硬质围挡，及时对施工现场进行清理和平整", .duty⟩
theorem rule_ffdad61ffdf1_25 (e : Evidence) :
    review check_ffdad61ffdf1_25 e = finding check_ffdad61ffdf1_25.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_25.office check_ffdad61ffdf1_25.remit = .yes :=
  seen_iff check_ffdad61ffdf1_25 e
example : tests check_ffdad61ffdf1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十九条（节选）　各级人民政府应当建立健全健康促进与教育工作机制，加强健康教育人才队伍建设，组织全社会开展健康促进与教育活动。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_29 : Rule :=
  ⟨"各级人民政府", "建立健全健康促进与教育工作机制，加强健康教育人才队伍建设，组织全社会开展健康促进与教育活动", .duty⟩
theorem rule_ffdad61ffdf1_29 (e : Evidence) :
    review check_ffdad61ffdf1_29 e = finding check_ffdad61ffdf1_29.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_29.office check_ffdad61ffdf1_29.remit = .yes :=
  seen_iff check_ffdad61ffdf1_29 e
example : tests check_ffdad61ffdf1_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十条（节选）　各级人民政府应当普及健康知识和技能，采取针对性措施对重点地区和重点人群开展健康教育。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_30 : Rule :=
  ⟨"各级人民政府", "普及健康知识和技能，采取针对性措施对重点地区和重点人群开展健康教育", .duty⟩
theorem rule_ffdad61ffdf1_30 (e : Evidence) :
    review check_ffdad61ffdf1_30 e = finding check_ffdad61ffdf1_30.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_30.office check_ffdad61ffdf1_30.remit = .yes :=
  seen_iff check_ffdad61ffdf1_30 e
example : tests check_ffdad61ffdf1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十一条（节选）　各单位应当开展多种形式的健康教育活动，普及健康知识，增强本单位人员的健康意识和自我保健能力，促进有益健康的行为和生活方式的养成。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_31 : Rule :=
  ⟨"各单位", "开展多种形式的健康教育活动，普及健康知识，增强本单位人员的健康意识和自我保健能力，促进有益健康的行为和生活方式的养成", .duty⟩
theorem rule_ffdad61ffdf1_31 (e : Evidence) :
    review check_ffdad61ffdf1_31 e = finding check_ffdad61ffdf1_31.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_31.office check_ffdad61ffdf1_31.remit = .yes :=
  seen_iff check_ffdad61ffdf1_31 e
example : tests check_ffdad61ffdf1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十三条（节选）　国家机关应当推行无烟机关建设。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_43 : Rule :=
  ⟨"国家机关", "推行无烟机关建设", .duty⟩
theorem rule_ffdad61ffdf1_43 (e : Evidence) :
    review check_ffdad61ffdf1_43 e = finding check_ffdad61ffdf1_43.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_43.office check_ffdad61ffdf1_43.remit = .yes :=
  seen_iff check_ffdad61ffdf1_43 e
example : tests check_ffdad61ffdf1_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十四条（节选）　烟草制品经营者应当在经营场所显著位置设置不向未成年人销售烟草制品的标志。
机构身份与应办事项记录
-/
def check_ffdad61ffdf1_44 : Rule :=
  ⟨"烟草制品经营者", "在经营场所显著位置设置不向未成年人销售烟草制品的标志", .duty⟩
theorem rule_ffdad61ffdf1_44 (e : Evidence) :
    review check_ffdad61ffdf1_44 e = finding check_ffdad61ffdf1_44.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_44.office check_ffdad61ffdf1_44.remit = .yes :=
  seen_iff check_ffdad61ffdf1_44 e
example : tests check_ffdad61ffdf1_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五条（节选）　县级以上人民政府应当将物业管理纳入本级现代服务业发展规划、城乡建设和社区治理体系，建立物业管理资金投入、考核激励和综合协调机制，部署、推进和协调辖区内物业管理各项工作。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_5 : Rule :=
  ⟨"县级以上人民政府", "将物业管理纳入本级现代服务业发展规划、城乡建设和社区治理体系，建立物业管理资金投入、考核激励和综合协调机制，部署、推进和协调辖区内物业管理各项工作", .duty⟩
theorem rule_d2c63f5fc350_5 (e : Evidence) :
    review check_d2c63f5fc350_5 e = finding check_d2c63f5fc350_5.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_5.office check_d2c63f5fc350_5.remit = .yes :=
  seen_iff check_d2c63f5fc350_5 e
example : tests check_d2c63f5fc350_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七条（节选）　物业服务行业组织应当接受人民政府住房城乡建设主管部门的指导和监督，协助人民政府住房城乡建设主管部门开展物业服务监督管理工作。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_7 : Rule :=
  ⟨"物业服务行业组织", "接受人民政府住房城乡建设主管部门的指导和监督，协助人民政府住房城乡建设主管部门开展物业服务监督管理工作", .duty⟩
theorem rule_d2c63f5fc350_7 (e : Evidence) :
    review check_d2c63f5fc350_7 e = finding check_d2c63f5fc350_7.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_7.office check_d2c63f5fc350_7.remit = .yes :=
  seen_iff check_d2c63f5fc350_7 e
example : tests check_d2c63f5fc350_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十六条（节选）　有关主管部门应当自收到街道办事处、乡镇人民政府要求提供资料函件之日起五个工作日内予以免费提供。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_16 : Rule :=
  ⟨"有关主管部门", "自收到街道办事处、乡镇人民政府要求提供资料函件之日起五个工作日内予以免费提供", .duty⟩
theorem rule_d2c63f5fc350_16 (e : Evidence) :
    review check_d2c63f5fc350_16 e = finding check_d2c63f5fc350_16.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_16.office check_d2c63f5fc350_16.remit = .yes :=
  seen_iff check_d2c63f5fc350_16 e
example : tests check_d2c63f5fc350_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十八条（节选）　业主大会应当建立健全业主大会、业主委员会印章管理使用制度。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_28 : Rule :=
  ⟨"业主大会", "建立健全业主大会、业主委员会印章管理使用制度", .duty⟩
theorem rule_d2c63f5fc350_28 (e : Evidence) :
    review check_d2c63f5fc350_28 e = finding check_d2c63f5fc350_28.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_28.office check_d2c63f5fc350_28.remit = .yes :=
  seen_iff check_d2c63f5fc350_28 e
example : tests check_d2c63f5fc350_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十条（节选）　街道办事处、乡镇人民政府应当会同县级人民政府住房城乡建设主管部门定期组织对业主委员会全体成员进行物业管理相关法律、政策和日常运作规范等培训。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_30 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "会同县级人民政府住房城乡建设主管部门定期组织对业主委员会全体成员进行物业管理相关法律、政策和日常运作规范等培训", .duty⟩
theorem rule_d2c63f5fc350_30 (e : Evidence) :
    review check_d2c63f5fc350_30 e = finding check_d2c63f5fc350_30.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_30.office check_d2c63f5fc350_30.remit = .yes :=
  seen_iff check_d2c63f5fc350_30 e
example : tests check_d2c63f5fc350_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十二条（节选）　业主大会可以根据物业管理区域规模、业主户数等因素，选举业主委员会候补委员。
机构身份与可选事项记录
-/
def check_d2c63f5fc350_32 : Rule :=
  ⟨"业主大会", "根据物业管理区域规模、业主户数等因素，选举业主委员会候补委员", .permission⟩
theorem rule_d2c63f5fc350_32 (e : Evidence) :
    review check_d2c63f5fc350_32 e = finding check_d2c63f5fc350_32.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_32.office check_d2c63f5fc350_32.remit = .yes :=
  seen_iff check_d2c63f5fc350_32 e
example : tests check_d2c63f5fc350_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十四条（节选）　业主委员会应当依法刻制业主大会、业主委员会印章。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_34 : Rule :=
  ⟨"业主委员会", "依法刻制业主大会、业主委员会印章", .duty⟩
theorem rule_d2c63f5fc350_34 (e : Evidence) :
    review check_d2c63f5fc350_34 e = finding check_d2c63f5fc350_34.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_34.office check_d2c63f5fc350_34.remit = .yes :=
  seen_iff check_d2c63f5fc350_34 e
example : tests check_d2c63f5fc350_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十六条（节选）　业主委员会定期会议应当按照业主大会议事规则的规定召开。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_36 : Rule :=
  ⟨"业主委员会定期会议", "按照业主大会议事规则的规定召开", .duty⟩
theorem rule_d2c63f5fc350_36 (e : Evidence) :
    review check_d2c63f5fc350_36 e = finding check_d2c63f5fc350_36.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_36.office check_d2c63f5fc350_36.remit = .yes :=
  seen_iff check_d2c63f5fc350_36 e
example : tests check_d2c63f5fc350_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十九条（节选）　建设单位应当按照国家规定及合同约定的保修期限和保修范围承担物业的保修责任。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_49 : Rule :=
  ⟨"建设单位", "按照国家规定及合同约定的保修期限和保修范围承担物业的保修责任", .duty⟩
theorem rule_d2c63f5fc350_49 (e : Evidence) :
    review check_d2c63f5fc350_49 e = finding check_d2c63f5fc350_49.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_49.office check_d2c63f5fc350_49.remit = .yes :=
  seen_iff check_d2c63f5fc350_49 e
example : tests check_d2c63f5fc350_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十七条（节选）　县级人民政府住房城乡建设主管部门应当自收到之日起十五日内抄送物业所在地的街道办事处或者乡镇人民政府。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_57 : Rule :=
  ⟨"县级人民政府住房城乡建设主管部门", "自收到之日起十五日内抄送物业所在地的街道办事处或者乡镇人民政府", .duty⟩
theorem rule_d2c63f5fc350_57 (e : Evidence) :
    review check_d2c63f5fc350_57 e = finding check_d2c63f5fc350_57.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_57.office check_d2c63f5fc350_57.remit = .yes :=
  seen_iff check_d2c63f5fc350_57 e
example : tests check_d2c63f5fc350_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十二条（节选）　县级人民政府应当根据国家和自治区有关老旧小区整治改造规划和年度计划，加强对老旧小区的指导和管理，及时解决老旧小区在物业管理方面的困难和问题。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_72 : Rule :=
  ⟨"县级人民政府", "根据国家和自治区有关老旧小区整治改造规划和年度计划，加强对老旧小区的指导和管理，及时解决老旧小区在物业管理方面的困难和问题", .duty⟩
theorem rule_d2c63f5fc350_72 (e : Evidence) :
    review check_d2c63f5fc350_72 e = finding check_d2c63f5fc350_72.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_72.office check_d2c63f5fc350_72.remit = .yes :=
  seen_iff check_d2c63f5fc350_72 e
example : tests check_d2c63f5fc350_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十五条（节选）　人民政府住房城乡建设主管部门应当按照方便快捷、公开透明、受益人与负担人相一致的原则，建立健全物业专项维修资金列支预公示、列支后公示、业主即时查询制度，依法保障物业专项维修资金的正常使用和监督管理。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_85 : Rule :=
  ⟨"人民政府住房城乡建设主管部门", "按照方便快捷、公开透明、受益人与负担人相一致的原则，建立健全物业专项维修资金列支预公示、列支后公示、业主即时查询制度，依法保障物业专项维修资金的正常使用和监督管理", .duty⟩
theorem rule_d2c63f5fc350_85 (e : Evidence) :
    review check_d2c63f5fc350_85 e = finding check_d2c63f5fc350_85.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_85.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_85.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_85.office check_d2c63f5fc350_85.remit = .yes :=
  seen_iff check_d2c63f5fc350_85 e
example : tests check_d2c63f5fc350_85 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十四条（节选）　县级以上人民政府应当培育和支持与物业管理活动有关的评估机构，鼓励业主或者业主大会、建设单位、物业服务人等通过引入第三方评估机构对物业承接查验和物业服务标准、服务质量、收费标准、履行情况等进行评估，及时有效解决物业管理纠纷。
机构身份与应办事项记录
-/
def check_d2c63f5fc350_94 : Rule :=
  ⟨"县级以上人民政府", "培育和支持与物业管理活动有关的评估机构，鼓励业主或者业主大会、建设单位、物业服务人等通过引入第三方评估机构对物业承接查验和物业服务标准、服务质量、收费标准、履行情况等进行评估，及时有效解决物业管理纠纷", .duty⟩
theorem rule_d2c63f5fc350_94 (e : Evidence) :
    review check_d2c63f5fc350_94 e = finding check_d2c63f5fc350_94.role true ↔ e.sameCase = true ∧
    e.identity check_d2c63f5fc350_94.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2c63f5fc350_94.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2c63f5fc350_94.office check_d2c63f5fc350_94.remit = .yes :=
  seen_iff check_d2c63f5fc350_94 e
example : tests check_d2c63f5fc350_94 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五条（节选）　各级人民政府应当大力发展循环经济，制定清洁生产、生态环境治理、废弃物资源化等方面的政策，鼓励合理利用资源，发展环境保护产业，构建资源节约型产业结构和消费结构，建设节约型社会，使经济社会发展与环境保护相协调。
机构身份与应办事项记录
-/
def check_bb557d6e4999_5 : Rule :=
  ⟨"各级人民政府", "大力发展循环经济，制定清洁生产、生态环境治理、废弃物资源化等方面的政策，鼓励合理利用资源，发展环境保护产业，构建资源节约型产业结构和消费结构，建设节约型社会，使经济社会发展与环境保护相协调", .duty⟩
theorem rule_bb557d6e4999_5 (e : Evidence) :
    review check_bb557d6e4999_5 e = finding check_bb557d6e4999_5.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_5.office check_bb557d6e4999_5.remit = .yes :=
  seen_iff check_bb557d6e4999_5 e
example : tests check_bb557d6e4999_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六条（节选）　各级人民政府应当加大环境保护财政投入，建立政府、企业、社会多元化的环境保护投融资机制，支持、鼓励、引导社会资金参与环境保护、环境保护产业投资和环境污染治理。
机构身份与应办事项记录
-/
def check_bb557d6e4999_6 : Rule :=
  ⟨"各级人民政府", "加大环境保护财政投入，建立政府、企业、社会多元化的环境保护投融资机制，支持、鼓励、引导社会资金参与环境保护、环境保护产业投资和环境污染治理", .duty⟩
theorem rule_bb557d6e4999_6 (e : Evidence) :
    review check_bb557d6e4999_6 e = finding check_bb557d6e4999_6.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_6.office check_bb557d6e4999_6.remit = .yes :=
  seen_iff check_bb557d6e4999_6 e
example : tests check_bb557d6e4999_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第九条（节选）　各级人民政府应当加强环境保护宣传教育，普及环境保护知识，提高全社会环境保护意识，营造保护环境的良好风气。
机构身份与应办事项记录
-/
def check_bb557d6e4999_9 : Rule :=
  ⟨"各级人民政府", "加强环境保护宣传教育，普及环境保护知识，提高全社会环境保护意识，营造保护环境的良好风气", .duty⟩
theorem rule_bb557d6e4999_9 (e : Evidence) :
    review check_bb557d6e4999_9 e = finding check_bb557d6e4999_9.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_9.office check_bb557d6e4999_9.remit = .yes :=
  seen_iff check_bb557d6e4999_9 e
example : tests check_bb557d6e4999_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十二条（节选）　县级以上人民政府生态环境主管部门应当根据不同区域功能和经济社会发展需要，划定或者调整本行政区域环境功能区划，报本级人民政府批准并公布实施。
机构身份与应办事项记录
-/
def check_bb557d6e4999_12 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "根据不同区域功能和经济社会发展需要，划定或者调整本行政区域环境功能区划，报本级人民政府批准并公布实施", .duty⟩
theorem rule_bb557d6e4999_12 (e : Evidence) :
    review check_bb557d6e4999_12 e = finding check_bb557d6e4999_12.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_12.office check_bb557d6e4999_12.remit = .yes :=
  seen_iff check_bb557d6e4999_12 e
example : tests check_bb557d6e4999_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十九条（节选）　县级以上人民政府及其林业主管部门应当采取有效措施，鼓励和支持在饮用水水源保护区、江河源头、自然保护区、风景名胜区、自治区级以上公益林区等重要生态功能区和主要河流两岸、水库周围等生态保护红线范围内的区域，种植有利于涵养水源、保持水土、保护植被的树木。
机构身份与应办事项记录
-/
def check_bb557d6e4999_19 : Rule :=
  ⟨"县级以上人民政府及其林业主管部门", "采取有效措施，鼓励和支持在饮用水水源保护区、江河源头、自然保护区、风景名胜区、自治区级以上公益林区等重要生态功能区和主要河流两岸、水库周围等生态保护红线范围内的区域，种植有利于涵养水源、保持水土、保护植被的树木", .duty⟩
theorem rule_bb557d6e4999_19 (e : Evidence) :
    review check_bb557d6e4999_19 e = finding check_bb557d6e4999_19.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_19.office check_bb557d6e4999_19.remit = .yes :=
  seen_iff check_bb557d6e4999_19 e
example : tests check_bb557d6e4999_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十条（节选）　有关县级以上人民政府应当按照国家和自治区的有关规定，落实生态保护补偿资金。
机构身份与应办事项记录
-/
def check_bb557d6e4999_20 : Rule :=
  ⟨"有关县级以上人民政府", "按照国家和自治区的有关规定，落实生态保护补偿资金", .duty⟩
theorem rule_bb557d6e4999_20 (e : Evidence) :
    review check_bb557d6e4999_20 e = finding check_bb557d6e4999_20.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_20.office check_bb557d6e4999_20.remit = .yes :=
  seen_iff check_bb557d6e4999_20 e
example : tests check_bb557d6e4999_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十三条（节选）　县级人民政府应当建设城镇污水、生活垃圾无害化处理设施，并纳入当地社会发展年度计划，逐步在乡（镇）、村（屯）建设污水、生活垃圾无害化处理设施。
机构身份与应办事项记录
-/
def check_bb557d6e4999_23 : Rule :=
  ⟨"县级人民政府", "建设城镇污水、生活垃圾无害化处理设施，并纳入当地社会发展年度计划，逐步在乡（镇）、村（屯）建设污水、生活垃圾无害化处理设施", .duty⟩
theorem rule_bb557d6e4999_23 (e : Evidence) :
    review check_bb557d6e4999_23 e = finding check_bb557d6e4999_23.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_23.office check_bb557d6e4999_23.remit = .yes :=
  seen_iff check_bb557d6e4999_23 e
example : tests check_bb557d6e4999_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十八条（节选）　各级人民政府应当加强对海洋环境的保护，防止对海洋环境的污染、破坏。
机构身份与应办事项记录
-/
def check_bb557d6e4999_28 : Rule :=
  ⟨"各级人民政府", "加强对海洋环境的保护，防止对海洋环境的污染、破坏", .duty⟩
theorem rule_bb557d6e4999_28 (e : Evidence) :
    review check_bb557d6e4999_28 e = finding check_bb557d6e4999_28.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_28.office check_bb557d6e4999_28.remit = .yes :=
  seen_iff check_bb557d6e4999_28 e
example : tests check_bb557d6e4999_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十四条（节选）　县级以上人民政府及其有关主管部门应当按照国家相关规定，加强对塑料包装袋、购物袋生产、销售、使用的监督管理，并采取措施推广符合国家标准的可降解的塑料包装袋、购物袋。
机构身份与应办事项记录
-/
def check_bb557d6e4999_34 : Rule :=
  ⟨"县级以上人民政府及其有关主管部门", "按照国家相关规定，加强对塑料包装袋、购物袋生产、销售、使用的监督管理，并采取措施推广符合国家标准的可降解的塑料包装袋、购物袋", .duty⟩
theorem rule_bb557d6e4999_34 (e : Evidence) :
    review check_bb557d6e4999_34 e = finding check_bb557d6e4999_34.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_34.office check_bb557d6e4999_34.remit = .yes :=
  seen_iff check_bb557d6e4999_34 e
example : tests check_bb557d6e4999_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十九条（节选）　市、县人民政府应当采取措施，将本行政区域的重点污染物排放总量控制在自治区人民政府下达的控制指标内。
机构身份与应办事项记录
-/
def check_bb557d6e4999_39 : Rule :=
  ⟨"市、县人民政府", "采取措施，将本行政区域的重点污染物排放总量控制在自治区人民政府下达的控制指标内", .duty⟩
theorem rule_bb557d6e4999_39 (e : Evidence) :
    review check_bb557d6e4999_39 e = finding check_bb557d6e4999_39.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_39.office check_bb557d6e4999_39.remit = .yes :=
  seen_iff check_bb557d6e4999_39 e
example : tests check_bb557d6e4999_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十七条（节选）　企业事业单位和其他生产经营者可以委托具有相应能力的单位运营其防治污染设施或者实施污染治理，并与受委托单位签订协议，明确双方权利、义务及环境保护责任。
机构身份与可选事项记录
-/
def check_bb557d6e4999_47 : Rule :=
  ⟨"企业事业单位和其他生产经营者", "委托具有相应能力的单位运营其防治污染设施或者实施污染治理，并与受委托单位签订协议，明确双方权利、义务及环境保护责任", .permission⟩
theorem rule_bb557d6e4999_47 (e : Evidence) :
    review check_bb557d6e4999_47 e = finding check_bb557d6e4999_47.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_47.office check_bb557d6e4999_47.remit = .yes :=
  seen_iff check_bb557d6e4999_47 e
example : tests check_bb557d6e4999_47 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十一条（节选）　县级以上人民政府生态环境主管部门应当定期公布环境质量信息。
机构身份与应办事项记录
-/
def check_bb557d6e4999_51 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "定期公布环境质量信息", .duty⟩
theorem rule_bb557d6e4999_51 (e : Evidence) :
    review check_bb557d6e4999_51 e = finding check_bb557d6e4999_51.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_51.office check_bb557d6e4999_51.remit = .yes :=
  seen_iff check_bb557d6e4999_51 e
example : tests check_bb557d6e4999_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十二条（节选）　公民、法人和其他组织可以依法向县级以上人民政府生态环境主管部门申请获取政府环境信息。
机构身份与可选事项记录
-/
def check_bb557d6e4999_52 : Rule :=
  ⟨"公民、法人和其他组织", "依法向县级以上人民政府生态环境主管部门申请获取政府环境信息", .permission⟩
theorem rule_bb557d6e4999_52 (e : Evidence) :
    review check_bb557d6e4999_52 e = finding check_bb557d6e4999_52.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_52.office check_bb557d6e4999_52.remit = .yes :=
  seen_iff check_bb557d6e4999_52 e
example : tests check_bb557d6e4999_52 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十四条（节选）　重点排污单位应当向社会如实公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况等环境信息。
机构身份与应办事项记录
-/
def check_bb557d6e4999_54 : Rule :=
  ⟨"重点排污单位", "向社会如实公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况等环境信息", .duty⟩
theorem rule_bb557d6e4999_54 (e : Evidence) :
    review check_bb557d6e4999_54 e = finding check_bb557d6e4999_54.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_54.office check_bb557d6e4999_54.remit = .yes :=
  seen_iff check_bb557d6e4999_54 e
example : tests check_bb557d6e4999_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十五条（节选）　县级以上人民政府及其生态环境主管部门、其他负有环境保护监督管理职责的部门应当建立环境违法行为有奖举报制度，接受并及时处理公众的举报。
机构身份与应办事项记录
-/
def check_bb557d6e4999_55 : Rule :=
  ⟨"县级以上人民政府及其生态环境主管部门、其他负有环境保护监督管理职责的部门", "建立环境违法行为有奖举报制度，接受并及时处理公众的举报", .duty⟩
theorem rule_bb557d6e4999_55 (e : Evidence) :
    review check_bb557d6e4999_55 e = finding check_bb557d6e4999_55.role true ↔ e.sameCase = true ∧
    e.identity check_bb557d6e4999_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb557d6e4999_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb557d6e4999_55.office check_bb557d6e4999_55.remit = .yes :=
  seen_iff check_bb557d6e4999_55 e
example : tests check_bb557d6e4999_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第五条（节选）　县级以上人民政府应当加大对电信设施建设与保护的资金投入和政策支持，帮助和扶持革命老区、少数民族聚居区、贫困地区、边境地区和有居民海岛加强电信设施建设与保护工作。
机构身份与应办事项记录
-/
def check_26eca55bd551_5 : Rule :=
  ⟨"县级以上人民政府", "加大对电信设施建设与保护的资金投入和政策支持，帮助和扶持革命老区、少数民族聚居区、贫困地区、边境地区和有居民海岛加强电信设施建设与保护工作", .duty⟩
theorem rule_26eca55bd551_5 (e : Evidence) :
    review check_26eca55bd551_5 e = finding check_26eca55bd551_5.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_5.office check_26eca55bd551_5.remit = .yes :=
  seen_iff check_26eca55bd551_5 e
example : tests check_26eca55bd551_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第六条（节选）　县级以上人民政府应当加强对电信设施建设与保护工作的组织领导，建立组织协调机制，统筹协调电信设施规划、建设、管理、运行与保护工作。
机构身份与应办事项记录
-/
def check_26eca55bd551_6 : Rule :=
  ⟨"县级以上人民政府", "加强对电信设施建设与保护工作的组织领导，建立组织协调机制，统筹协调电信设施规划、建设、管理、运行与保护工作", .duty⟩
theorem rule_26eca55bd551_6 (e : Evidence) :
    review check_26eca55bd551_6 e = finding check_26eca55bd551_6.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_6.office check_26eca55bd551_6.remit = .yes :=
  seen_iff check_26eca55bd551_6 e
example : tests check_26eca55bd551_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十一条（节选）　县级以上人民政府应当将电信设施的建设纳入本行政区域内国民经济和社会发展规划、城乡规划以及土地利用总体规划，并与全区电信设施发展规划相衔接。
机构身份与应办事项记录
-/
def check_26eca55bd551_11 : Rule :=
  ⟨"县级以上人民政府", "将电信设施的建设纳入本行政区域内国民经济和社会发展规划、城乡规划以及土地利用总体规划，并与全区电信设施发展规划相衔接", .duty⟩
theorem rule_26eca55bd551_11 (e : Evidence) :
    review check_26eca55bd551_11 e = finding check_26eca55bd551_11.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_11.office check_26eca55bd551_11.remit = .yes :=
  seen_iff check_26eca55bd551_11 e
example : tests check_26eca55bd551_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十三条（节选）　县级以上人民政府应当根据全区电信设施发展规划、专项规划，将需要独立占地的公共电信基础设施纳入城乡规划和土地利用总体规划，合理安排建设用地。
机构身份与应办事项记录
-/
def check_26eca55bd551_13 : Rule :=
  ⟨"县级以上人民政府", "根据全区电信设施发展规划、专项规划，将需要独立占地的公共电信基础设施纳入城乡规划和土地利用总体规划，合理安排建设用地", .duty⟩
theorem rule_26eca55bd551_13 (e : Evidence) :
    review check_26eca55bd551_13 e = finding check_26eca55bd551_13.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_13.office check_26eca55bd551_13.remit = .yes :=
  seen_iff check_26eca55bd551_13 e
example : tests check_26eca55bd551_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十六条（节选）　县级以上人民政府以及有关部门应当支持电信普遍服务，为通信基础网络管道租用，通信基础网络管线穿越公路、铁路、桥梁、河道、堤岸，以及移动通信网络覆盖地铁沿线等提供便利条件。
机构身份与应办事项记录
-/
def check_26eca55bd551_16 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "支持电信普遍服务，为通信基础网络管道租用，通信基础网络管线穿越公路、铁路、桥梁、河道、堤岸，以及移动通信网络覆盖地铁沿线等提供便利条件", .duty⟩
theorem rule_26eca55bd551_16 (e : Evidence) :
    review check_26eca55bd551_16 e = finding check_26eca55bd551_16.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_16.office check_26eca55bd551_16.remit = .yes :=
  seen_iff check_26eca55bd551_16 e
example : tests check_26eca55bd551_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十七条（节选）　电信业务经营者应当适应经济建设和群众生活需要，不断完善电信普遍服务，加大革命老区、少数民族聚居区、贫困地区、边境地区、农林场和有居民海岛的电信设施建设力度，按照要求逐步实现本行政区域内村屯、农林场职工聚居地电信信号全覆盖。
机构身份与应办事项记录
-/
def check_26eca55bd551_17 : Rule :=
  ⟨"电信业务经营者", "适应经济建设和群众生活需要，不断完善电信普遍服务，加大革命老区、少数民族聚居区、贫困地区、边境地区、农林场和有居民海岛的电信设施建设力度，按照要求逐步实现本行政区域内村屯、农林场职工聚居地电信信号全覆盖", .duty⟩
theorem rule_26eca55bd551_17 (e : Evidence) :
    review check_26eca55bd551_17 e = finding check_26eca55bd551_17.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_17.office check_26eca55bd551_17.remit = .yes :=
  seen_iff check_26eca55bd551_17 e
example : tests check_26eca55bd551_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十九条（节选）　城市、镇人民政府应当统一规划城市、镇地下综合管廊（沟），为电信线路纳入城市、镇地下综合管廊（沟）提供条件。
机构身份与应办事项记录
-/
def check_26eca55bd551_19 : Rule :=
  ⟨"城市、镇人民政府", "统一规划城市、镇地下综合管廊（沟），为电信线路纳入城市、镇地下综合管廊（沟）提供条件", .duty⟩
theorem rule_26eca55bd551_19 (e : Evidence) :
    review check_26eca55bd551_19 e = finding check_26eca55bd551_19.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_19.office check_26eca55bd551_19.remit = .yes :=
  seen_iff check_26eca55bd551_19 e
example : tests check_26eca55bd551_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十一条（节选）　建设单位应当组织对配套的电信设施进行验收。
机构身份与应办事项记录
-/
def check_26eca55bd551_21 : Rule :=
  ⟨"建设单位", "组织对配套的电信设施进行验收", .duty⟩
theorem rule_26eca55bd551_21 (e : Evidence) :
    review check_26eca55bd551_21 e = finding check_26eca55bd551_21.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_21.office check_26eca55bd551_21.remit = .yes :=
  seen_iff check_26eca55bd551_21 e
example : tests check_26eca55bd551_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十六条（节选）　供电企业应当及时为电信设施建设和运行所需电力接入提供便利。
机构身份与应办事项记录
-/
def check_26eca55bd551_26 : Rule :=
  ⟨"供电企业", "及时为电信设施建设和运行所需电力接入提供便利", .duty⟩
theorem rule_26eca55bd551_26 (e : Evidence) :
    review check_26eca55bd551_26 e = finding check_26eca55bd551_26.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_26.office check_26eca55bd551_26.remit = .yes :=
  seen_iff check_26eca55bd551_26 e
example : tests check_26eca55bd551_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十七条（节选）　电信设施建设单位应当对电磁环境影响符合国家标准作出公开承诺，承诺履行情况纳入企业信用信息管理体系。
机构身份与应办事项记录
-/
def check_26eca55bd551_27 : Rule :=
  ⟨"电信设施建设单位", "对电磁环境影响符合国家标准作出公开承诺，承诺履行情况纳入企业信用信息管理体系", .duty⟩
theorem rule_26eca55bd551_27 (e : Evidence) :
    review check_26eca55bd551_27 e = finding check_26eca55bd551_27.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_27.office check_26eca55bd551_27.remit = .yes :=
  seen_iff check_26eca55bd551_27 e
example : tests check_26eca55bd551_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十八条（节选）　县级以上人民政府环境保护主管部门应当履行电磁环境影响监管职责，宣传普及电磁环境影响科学知识，对电磁环境影响不符合国家控制标准的通信基站依法予以处理。
机构身份与应办事项记录
-/
def check_26eca55bd551_28 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门", "履行电磁环境影响监管职责，宣传普及电磁环境影响科学知识，对电磁环境影响不符合国家控制标准的通信基站依法予以处理", .duty⟩
theorem rule_26eca55bd551_28 (e : Evidence) :
    review check_26eca55bd551_28 e = finding check_26eca55bd551_28.role true ↔ e.sameCase = true ∧
    e.identity check_26eca55bd551_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26eca55bd551_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26eca55bd551_28.office check_26eca55bd551_28.remit = .yes :=
  seen_iff check_26eca55bd551_28 e
example : tests check_26eca55bd551_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三条（节选）　县级以上人民政府应当加强对本行政区域内电梯安全工作的组织领导，督促和支持有关部门依法履行电梯安全监督管理职责，及时协调、解决电梯安全监督管理中的问题。
机构身份与应办事项记录
-/
def check_aa9480b84d91_3 : Rule :=
  ⟨"县级以上人民政府", "加强对本行政区域内电梯安全工作的组织领导，督促和支持有关部门依法履行电梯安全监督管理职责，及时协调、解决电梯安全监督管理中的问题", .duty⟩
theorem rule_aa9480b84d91_3 (e : Evidence) :
    review check_aa9480b84d91_3 e = finding check_aa9480b84d91_3.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_3.office check_aa9480b84d91_3.remit = .yes :=
  seen_iff check_aa9480b84d91_3 e
example : tests check_aa9480b84d91_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第七条（节选）　特种设备安全监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。
机构身份与应办事项记录
-/
def check_aa9480b84d91_7 : Rule :=
  ⟨"特种设备安全监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .duty⟩
theorem rule_aa9480b84d91_7 (e : Evidence) :
    review check_aa9480b84d91_7 e = finding check_aa9480b84d91_7.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_7.office check_aa9480b84d91_7.remit = .yes :=
  seen_iff check_aa9480b84d91_7 e
example : tests check_aa9480b84d91_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第八条（节选）　电梯行业协会等有关社会组织应当建立行业自律机制，提供电梯安全培训、宣传教育、咨询等服务，协助、配合开展技术鉴定、监督检查、安全评估等工作，提高行业服务水平。
机构身份与应办事项记录
-/
def check_aa9480b84d91_8 : Rule :=
  ⟨"电梯行业协会等有关社会组织", "建立行业自律机制，提供电梯安全培训、宣传教育、咨询等服务，协助、配合开展技术鉴定、监督检查、安全评估等工作，提高行业服务水平", .duty⟩
theorem rule_aa9480b84d91_8 (e : Evidence) :
    review check_aa9480b84d91_8 e = finding check_aa9480b84d91_8.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_8.office check_aa9480b84d91_8.remit = .yes :=
  seen_iff check_aa9480b84d91_8 e
example : tests check_aa9480b84d91_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十一条（节选）　建设单位应当委托工程设计单位按照工程质量要求和电梯安全技术规范以及相关标准的要求，根据电梯的使用频率、使用场所等因素，设计电梯的数量、参数、位置。
机构身份与应办事项记录
-/
def check_aa9480b84d91_11 : Rule :=
  ⟨"建设单位", "委托工程设计单位按照工程质量要求和电梯安全技术规范以及相关标准的要求，根据电梯的使用频率、使用场所等因素，设计电梯的数量、参数、位置", .duty⟩
theorem rule_aa9480b84d91_11 (e : Evidence) :
    review check_aa9480b84d91_11 e = finding check_aa9480b84d91_11.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_11.office check_aa9480b84d91_11.remit = .yes :=
  seen_iff check_aa9480b84d91_11 e
example : tests check_aa9480b84d91_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十四条（节选）　电梯安装、改造、修理单位不得将其承揽的安装、改造、修理业务进行分包、转包。
机构身份与禁止事项记录
-/
def check_aa9480b84d91_14 : Rule :=
  ⟨"电梯安装、改造、修理单位", "将其承揽的安装、改造、修理业务进行分包、转包", .prohibition⟩
theorem rule_aa9480b84d91_14 (e : Evidence) :
    review check_aa9480b84d91_14 e = finding check_aa9480b84d91_14.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_14.office check_aa9480b84d91_14.remit = .yes :=
  seen_iff check_aa9480b84d91_14 e
example : tests check_aa9480b84d91_14 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十五条（节选）　电梯制造、安装、改造、修理单位不得在电梯控制系统中人为设置技术障碍。
机构身份与禁止事项记录
-/
def check_aa9480b84d91_15 : Rule :=
  ⟨"电梯制造、安装、改造、修理单位", "在电梯控制系统中人为设置技术障碍", .prohibition⟩
theorem rule_aa9480b84d91_15 (e : Evidence) :
    review check_aa9480b84d91_15 e = finding check_aa9480b84d91_15.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_15.office check_aa9480b84d91_15.remit = .yes :=
  seen_iff check_aa9480b84d91_15 e
example : tests check_aa9480b84d91_15 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十条（节选）　基础电信运营企业以及信息基础设施服务企业应当根据使用管理单位的申请，及时装设通信设施，确保电梯轿厢、井道信号覆盖。
机构身份与应办事项记录
-/
def check_aa9480b84d91_20 : Rule :=
  ⟨"基础电信运营企业以及信息基础设施服务企业", "根据使用管理单位的申请，及时装设通信设施，确保电梯轿厢、井道信号覆盖", .duty⟩
theorem rule_aa9480b84d91_20 (e : Evidence) :
    review check_aa9480b84d91_20 e = finding check_aa9480b84d91_20.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_20.office check_aa9480b84d91_20.remit = .yes :=
  seen_iff check_aa9480b84d91_20 e
example : tests check_aa9480b84d91_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十七条（节选）　维护保养单位不得将维护保养业务分包、转包至未取得相应资质的单位。
机构身份与禁止事项记录
-/
def check_aa9480b84d91_27 : Rule :=
  ⟨"维护保养单位", "将维护保养业务分包、转包至未取得相应资质的单位", .prohibition⟩
theorem rule_aa9480b84d91_27 (e : Evidence) :
    review check_aa9480b84d91_27 e = finding check_aa9480b84d91_27.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_27.office check_aa9480b84d91_27.remit = .yes :=
  seen_iff check_aa9480b84d91_27 e
example : tests check_aa9480b84d91_27 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十八条（节选）　设区的市、县（市）人民政府特种设备安全监督管理部门应当及时通过政务网站公开备案的维护保养单位信息。
机构身份与应办事项记录
-/
def check_aa9480b84d91_28 : Rule :=
  ⟨"设区的市、县（市）人民政府特种设备安全监督管理部门", "及时通过政务网站公开备案的维护保养单位信息", .duty⟩
theorem rule_aa9480b84d91_28 (e : Evidence) :
    review check_aa9480b84d91_28 e = finding check_aa9480b84d91_28.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_28.office check_aa9480b84d91_28.remit = .yes :=
  seen_iff check_aa9480b84d91_28 e
example : tests check_aa9480b84d91_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十九条（节选）　维护保养单位应当定期对作业人员进行安全教育和技术培训，建立作业人员培训教育档案，并保存不少于四年。
机构身份与应办事项记录
-/
def check_aa9480b84d91_29 : Rule :=
  ⟨"维护保养单位", "定期对作业人员进行安全教育和技术培训，建立作业人员培训教育档案，并保存不少于四年", .duty⟩
theorem rule_aa9480b84d91_29 (e : Evidence) :
    review check_aa9480b84d91_29 e = finding check_aa9480b84d91_29.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_29.office check_aa9480b84d91_29.remit = .yes :=
  seen_iff check_aa9480b84d91_29 e
example : tests check_aa9480b84d91_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十条（节选）　电梯维护保养单位应当确保二十四小时维护保养值班电话畅通，保证有效应答并做好记录。
机构身份与应办事项记录
-/
def check_aa9480b84d91_30 : Rule :=
  ⟨"电梯维护保养单位", "确保二十四小时维护保养值班电话畅通，保证有效应答并做好记录", .duty⟩
theorem rule_aa9480b84d91_30 (e : Evidence) :
    review check_aa9480b84d91_30 e = finding check_aa9480b84d91_30.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_30.office check_aa9480b84d91_30.remit = .yes :=
  seen_iff check_aa9480b84d91_30 e
example : tests check_aa9480b84d91_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十六条（节选）　县级以上人民政府住房城乡建设主管部门应当对在建项目中的电梯井道、机房、底坑等工程质量加强监督管理。
机构身份与应办事项记录
-/
def check_aa9480b84d91_36 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "对在建项目中的电梯井道、机房、底坑等工程质量加强监督管理", .duty⟩
theorem rule_aa9480b84d91_36 (e : Evidence) :
    review check_aa9480b84d91_36 e = finding check_aa9480b84d91_36.role true ↔ e.sameCase = true ∧
    e.identity check_aa9480b84d91_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa9480b84d91_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa9480b84d91_36.office check_aa9480b84d91_36.remit = .yes :=
  seen_iff check_aa9480b84d91_36 e
example : tests check_aa9480b84d91_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四条（节选）　县级以上人民政府应当统筹推进知识产权保护和促进工作，将其纳入国民经济和社会发展规划，完善工作体系，协调解决重大问题，将所需经费列入本级预算。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_4 : Rule :=
  ⟨"县级以上人民政府", "统筹推进知识产权保护和促进工作，将其纳入国民经济和社会发展规划，完善工作体系，协调解决重大问题，将所需经费列入本级预算", .duty⟩
theorem rule_ce6ed26cd901_4 (e : Evidence) :
    review check_ce6ed26cd901_4 e = finding check_ce6ed26cd901_4.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_4.office check_ce6ed26cd901_4.remit = .yes :=
  seen_iff check_ce6ed26cd901_4 e
example : tests check_ce6ed26cd901_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第七条（节选）　县级以上人民政府应当综合运用财政、税收、金融、产业、科技、人才等政策措施，建立健全以企业为主体、以市场为导向、产学研服相结合的知识产权高质量创造和高效益运用机制。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_7 : Rule :=
  ⟨"县级以上人民政府", "综合运用财政、税收、金融、产业、科技、人才等政策措施，建立健全以企业为主体、以市场为导向、产学研服相结合的知识产权高质量创造和高效益运用机制", .duty⟩
theorem rule_ce6ed26cd901_7 (e : Evidence) :
    review check_ce6ed26cd901_7 e = finding check_ce6ed26cd901_7.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_7.office check_ce6ed26cd901_7.remit = .yes :=
  seen_iff check_ce6ed26cd901_7 e
example : tests check_ce6ed26cd901_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第八条（节选）　县级以上人民政府发展改革、教育、科技、工业和信息化等部门应当强化知识产权导向，将知识产权产出和运用作为利用财政资金的高技术产业发展项目、科技计划项目、制造业重点项目、企业技术改造项目等立项和验收的重要内容和依据。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_8 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、科技、工业和信息化等部门", "强化知识产权导向，将知识产权产出和运用作为利用财政资金的高技术产业发展项目、科技计划项目、制造业重点项目、企业技术改造项目等立项和验收的重要内容和依据", .duty⟩
theorem rule_ce6ed26cd901_8 (e : Evidence) :
    review check_ce6ed26cd901_8 e = finding check_ce6ed26cd901_8.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_8.office check_ce6ed26cd901_8.remit = .yes :=
  seen_iff check_ce6ed26cd901_8 e
example : tests check_ce6ed26cd901_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当采取措施，支持作品创作和传播，引导著作权人依法进行作品登记，推动文化创意、时尚、计算机软件、影视等领域的著作权产业转化。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取措施，支持作品创作和传播，引导著作权人依法进行作品登记，推动文化创意、时尚、计算机软件、影视等领域的著作权产业转化", .duty⟩
theorem rule_ce6ed26cd901_9 (e : Evidence) :
    review check_ce6ed26cd901_9 e = finding check_ce6ed26cd901_9.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_9.office check_ce6ed26cd901_9.remit = .yes :=
  seen_iff check_ce6ed26cd901_9 e
example : tests check_ce6ed26cd901_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十三条（节选）　县级以上人民政府应当组织开展地理标志资源信息普查，制定地理标志发展规划，优化地理标志培育机制，推动地理标志与特色产业发展、生态文明建设、历史文化传承和乡村振兴有机融合，推动地理标志纳入国际互认互保清单，支持以地理标志作为集体商标、证明商标注册申请，加强地理标志产品全球推介，提升地理标志品牌影响力和产品附加值。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_13 : Rule :=
  ⟨"县级以上人民政府", "组织开展地理标志资源信息普查，制定地理标志发展规划，优化地理标志培育机制，推动地理标志与特色产业发展、生态文明建设、历史文化传承和乡村振兴有机融合，推动地理标志纳入国际互认互保清单，支持以地理标志作为集体商标、证明商标注册申请，加强地理标志产品全球推介，提升地理标志品牌影响力和产品附加值", .duty⟩
theorem rule_ce6ed26cd901_13 (e : Evidence) :
    review check_ce6ed26cd901_13 e = finding check_ce6ed26cd901_13.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_13.office check_ce6ed26cd901_13.remit = .yes :=
  seen_iff check_ce6ed26cd901_13 e
example : tests check_ce6ed26cd901_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十条（节选）　负有知识产权管理职责的部门应当与司法机关加强知识产权行政保护与司法保护衔接，完善情况通报、案件移送、信息共享、协调配合等工作机制，依法查处知识产权违法活动。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_20 : Rule :=
  ⟨"负有知识产权管理职责的部门", "与司法机关加强知识产权行政保护与司法保护衔接，完善情况通报、案件移送、信息共享、协调配合等工作机制，依法查处知识产权违法活动", .duty⟩
theorem rule_ce6ed26cd901_20 (e : Evidence) :
    review check_ce6ed26cd901_20 e = finding check_ce6ed26cd901_20.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_20.office check_ce6ed26cd901_20.remit = .yes :=
  seen_iff check_ce6ed26cd901_20 e
example : tests check_ce6ed26cd901_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十二条（节选）　负有知识产权管理职责的部门可以选聘知识产权技术调查官，协助调查、分析、判断知识产权案件中技术事实与专业问题。
机构身份与可选事项记录
-/
def check_ce6ed26cd901_22 : Rule :=
  ⟨"负有知识产权管理职责的部门", "选聘知识产权技术调查官，协助调查、分析、判断知识产权案件中技术事实与专业问题", .permission⟩
theorem rule_ce6ed26cd901_22 (e : Evidence) :
    review check_ce6ed26cd901_22 e = finding check_ce6ed26cd901_22.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_22.office check_ce6ed26cd901_22.remit = .yes :=
  seen_iff check_ce6ed26cd901_22 e
example : tests check_ce6ed26cd901_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十三条（节选）　负有知识产权管理职责的部门、司法行政部门应当按照各自职责，指导知识产权鉴定机构完善工作规范，加强专业化、规范化建设，为知识产权保护提供专业技术支撑。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_23 : Rule :=
  ⟨"负有知识产权管理职责的部门、司法行政部门", "按照各自职责，指导知识产权鉴定机构完善工作规范，加强专业化、规范化建设，为知识产权保护提供专业技术支撑", .duty⟩
theorem rule_ce6ed26cd901_23 (e : Evidence) :
    review check_ce6ed26cd901_23 e = finding check_ce6ed26cd901_23.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_23.office check_ce6ed26cd901_23.remit = .yes :=
  seen_iff check_ce6ed26cd901_23 e
example : tests check_ce6ed26cd901_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
