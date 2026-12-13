import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十九条（节选）　县级以上人民政府应当支持乡村政务平台建设与政务公开，推动乡镇政务服务事项一窗式办理、部门信息系统一平台整合、社会服务管理大数据一口径汇集，促进现代信息技术在基层党建、公共服务、农村集体资产管理等领域的综合应用，鼓励引导和利用社会力量推进数字乡村治理建设，探索建立“互联网+”乡村治理模式，提高乡村治理智能化、便民化水平。
机构身份与应办事项记录
-/
def check_0abd633ae6c7_59 : Rule :=
  ⟨"县级以上人民政府", "支持乡村政务平台建设与政务公开，推动乡镇政务服务事项一窗式办理、部门信息系统一平台整合、社会服务管理大数据一口径汇集，促进现代信息技术在基层党建、公共服务、农村集体资产管理等领域的综合应用，鼓励引导和利用社会力量推进数字乡村治理建设，探索建立“互联网+”乡村治理模式，提高乡村治理智能化、便民化水平", .duty⟩
theorem rule_0abd633ae6c7_59 (e : Evidence) :
    review check_0abd633ae6c7_59 e = finding check_0abd633ae6c7_59.role true ↔ e.sameCase = true ∧
    e.identity check_0abd633ae6c7_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abd633ae6c7_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abd633ae6c7_59.office check_0abd633ae6c7_59.remit = .yes :=
  seen_iff check_0abd633ae6c7_59 e
example : tests check_0abd633ae6c7_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五条（节选）　县级以上人民政府民政部门主管本行政区域内的养老服务工作，负责推进养老服务体系建设和养老服务监督管理工作。
机构身份与职责记录
-/
def check_9d2660b36a4d_5 : Rule :=
  ⟨"县级以上人民政府民政部门", "本行政区域内的养老服务工作，负责推进养老服务体系建设和养老服务监督管理工作", .responsible⟩
theorem rule_9d2660b36a4d_5 (e : Evidence) :
    review check_9d2660b36a4d_5 e = finding check_9d2660b36a4d_5.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_5.office check_9d2660b36a4d_5.remit = .yes :=
  seen_iff check_9d2660b36a4d_5 e
example : tests check_9d2660b36a4d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障行政部门负责指导本行政区域内的劳动人事争议处理工作，组织协调处理跨地区、有影响的重大劳动人事争议，负责仲裁员的管理、培训等工作。
机构身份与职责记录
-/
def check_ee0877faad2f_5 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "指导本行政区域内的劳动人事争议处理工作，组织协调处理跨地区、有影响的重大劳动人事争议，负责仲裁员的管理、培训等工作", .responsible⟩
theorem rule_ee0877faad2f_5 (e : Evidence) :
    review check_ee0877faad2f_5 e = finding check_ee0877faad2f_5.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_5.office check_ee0877faad2f_5.remit = .yes :=
  seen_iff check_ee0877faad2f_5 e
example : tests check_ee0877faad2f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十条（节选）　博物馆、图书馆以及其他文物收藏单位应当按照规定建立藏品保护管理制度和藏品档案，对所收藏的文物要逐件登记，分级造册，账、物分别指定专人保管。
机构身份与应办事项记录
-/
def check_9a7551d8aa07_20 : Rule :=
  ⟨"博物馆、图书馆以及其他文物收藏单位", "按照规定建立藏品保护管理制度和藏品档案，对所收藏的文物要逐件登记，分级造册，账、物分别指定专人保管", .duty⟩
theorem rule_9a7551d8aa07_20 (e : Evidence) :
    review check_9a7551d8aa07_20 e = finding check_9a7551d8aa07_20.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_20.office check_9a7551d8aa07_20.remit = .yes :=
  seen_iff check_9a7551d8aa07_20 e
example : tests check_9a7551d8aa07_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四条（节选）　县级以上人民政府林业主管部门主管本行政区域林木种苗工作，其所属的林木种苗机构负责林木种苗具体工作。
机构身份与职责记录
-/
def check_a1748d8fa2ae_4 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "本行政区域林木种苗工作，其所属的林木种苗机构负责林木种苗具体工作", .responsible⟩
theorem rule_a1748d8fa2ae_4 (e : Evidence) :
    review check_a1748d8fa2ae_4 e = finding check_a1748d8fa2ae_4.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_4.office check_a1748d8fa2ae_4.remit = .yes :=
  seen_iff check_a1748d8fa2ae_4 e
example : tests check_a1748d8fa2ae_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三条（节选）　县级以上气象主管机构是本级人民政府主管气象工作的部门，在上级气象主管机构和本级人民政府的领导下，负责本行政区域内的气象工作。
机构身份与职责记录
-/
def check_9444dac13ef7_3 : Rule :=
  ⟨"县级以上气象主管机构是本级人民政府", "气象工作的部门，在上级气象主管机构和本级人民政府的领导下，负责本行政区域内的气象工作", .responsible⟩
theorem rule_9444dac13ef7_3 (e : Evidence) :
    review check_9444dac13ef7_3 e = finding check_9444dac13ef7_3.role true ↔ e.sameCase = true ∧
    e.identity check_9444dac13ef7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9444dac13ef7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9444dac13ef7_3.office check_9444dac13ef7_3.remit = .yes :=
  seen_iff check_9444dac13ef7_3 e
example : tests check_9444dac13ef7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责河道采砂的统一管理和监督检查工作，编制河道采砂规划和制定年度采砂实施方案，实施河道采砂许可。
机构身份与职责记录
-/
def check_ef0837f3a3ad_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "河道采砂的统一管理和监督检查工作，编制河道采砂规划和制定年度采砂实施方案，实施河道采砂许可", .responsible⟩
theorem rule_ef0837f3a3ad_5 (e : Evidence) :
    review check_ef0837f3a3ad_5 e = finding check_ef0837f3a3ad_5.role true ↔ e.sameCase = true ∧
    e.identity check_ef0837f3a3ad_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef0837f3a3ad_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef0837f3a3ad_5.office check_ef0837f3a3ad_5.remit = .yes :=
  seen_iff check_ef0837f3a3ad_5 e
example : tests check_ef0837f3a3ad_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第七条（节选）　铁路沿线乡镇人民政府、街道办事处应当做好辖区内铁路安全管理相关工作，落实护路联防责任，在村(居)民中开展爱路护路宣传教育活动，组织村(居)民维护铁路安全。
机构身份与应办事项记录
-/
def check_2defe9659d0d_7 : Rule :=
  ⟨"铁路沿线乡镇人民政府、街道办事处", "做好辖区内铁路安全管理相关工作，落实护路联防责任，在村(居)民中开展爱路护路宣传教育活动，组织村(居)民维护铁路安全", .duty⟩
theorem rule_2defe9659d0d_7 (e : Evidence) :
    review check_2defe9659d0d_7 e = finding check_2defe9659d0d_7.role true ↔ e.sameCase = true ∧
    e.identity check_2defe9659d0d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2defe9659d0d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2defe9659d0d_7.office check_2defe9659d0d_7.remit = .yes :=
  seen_iff check_2defe9659d0d_7 e
example : tests check_2defe9659d0d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
