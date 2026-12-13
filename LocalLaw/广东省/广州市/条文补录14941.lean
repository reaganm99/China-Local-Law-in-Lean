import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三条（节选）　市、区城市管理综合执法机关是本级人民政府实施城市管理综合执法的行政机关，按照市人民政府规定的市、区职责分工，依法查处本管辖范围内的违法行为，并对其作出的具体行政行为承担法律责任。
明示公共机构与工作事项核对
-/
def check_cc21165aaf13_3 : Rule :=
  ⟨"市、区城市管理综合执法机关是本级人民政府", "实施城市管理综合执法的行政机关，按照市人民政府规定的市、区职责分工，依法查处本管辖范围内的违法行为，并对其作出的具体行政行为承担法律责任", .responsible⟩
theorem rule_cc21165aaf13_3 (e : Evidence) :
    review check_cc21165aaf13_3 e = finding check_cc21165aaf13_3.role true ↔ e.sameCase = true ∧
    e.identity check_cc21165aaf13_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc21165aaf13_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc21165aaf13_3.office check_cc21165aaf13_3.remit = .yes :=
  seen_iff check_cc21165aaf13_3 e
example : tests check_cc21165aaf13_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二条（节选）　市、区人民政府负责统筹协调房屋使用安全管理工作中的重大问题，将房屋使用安全普查、应急抢险、白蚁防治、危险房屋巡查、危险房屋代管等房屋使用安全管理经费纳入财政预算。
明示公共机构与工作事项核对
-/
def check_f9097eda5949_2 : Rule :=
  ⟨"市、区人民政府", "负责统筹协调房屋使用安全管理工作中的重大问题，将房屋使用安全普查、应急抢险、白蚁防治、危险房屋巡查、危险房屋代管等房屋使用安全管理经费纳入财政预算", .responsible⟩
theorem rule_f9097eda5949_2 (e : Evidence) :
    review check_f9097eda5949_2 e = finding check_f9097eda5949_2.role true ↔ e.sameCase = true ∧
    e.identity check_f9097eda5949_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9097eda5949_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9097eda5949_2.office check_f9097eda5949_2.remit = .yes :=
  seen_iff check_f9097eda5949_2 e
example : tests check_f9097eda5949_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十五条（节选）　旅游行政主管部门会同有关部门，对本行政区域内的旅游资源进行普查与评价，建立旅游资源档案。
明示公共机构与工作事项核对
-/
def check_f7b9a5611aae_25 : Rule :=
  ⟨"旅游行政主管部门", "会同有关部门，对本行政区域内的旅游资源进行普查与评价，建立旅游资源档案", .responsible⟩
theorem rule_f7b9a5611aae_25 (e : Evidence) :
    review check_f7b9a5611aae_25 e = finding check_f7b9a5611aae_25.role true ↔ e.sameCase = true ∧
    e.identity check_f7b9a5611aae_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7b9a5611aae_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7b9a5611aae_25.office check_f7b9a5611aae_25.remit = .yes :=
  seen_iff check_f7b9a5611aae_25 e
example : tests check_f7b9a5611aae_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四十三条（节选）　海珠湿地管理机构履行湿地管护责任单位的职责，对海珠湿地的资源保护、公共设施建设和经营服务等活动实行统一管理。
明示公共机构与工作事项核对
-/
def check_67d15eb20b3b_43 : Rule :=
  ⟨"海珠湿地管理机构", "履行湿地管护责任单位的职责，对海珠湿地的资源保护、公共设施建设和经营服务等活动实行统一管理", .responsible⟩
theorem rule_67d15eb20b3b_43 (e : Evidence) :
    review check_67d15eb20b3b_43 e = finding check_67d15eb20b3b_43.role true ↔ e.sameCase = true ∧
    e.identity check_67d15eb20b3b_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67d15eb20b3b_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67d15eb20b3b_43.office check_67d15eb20b3b_43.remit = .yes :=
  seen_iff check_67d15eb20b3b_43 e
example : tests check_67d15eb20b3b_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六条（节选）　市社会保险行政部门主管本市社会医疗保险工作，并组织实施本条例。
明示公共机构与工作事项核对
-/
def check_c44b958f285e_6 : Rule :=
  ⟨"市社会保险行政部门", "主管本市社会医疗保险工作，并组织实施本条例", .responsible⟩
theorem rule_c44b958f285e_6 (e : Evidence) :
    review check_c44b958f285e_6 e = finding check_c44b958f285e_6.role true ↔ e.sameCase = true ∧
    e.identity check_c44b958f285e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c44b958f285e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c44b958f285e_6.office check_c44b958f285e_6.remit = .yes :=
  seen_iff check_c44b958f285e_6 e
example : tests check_c44b958f285e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
