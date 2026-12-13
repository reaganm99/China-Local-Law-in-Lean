import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第八条（节选）　出租汽车经营者可以依法组建行业协会，制定行业规范及相关管理制度，按照协会章程开展活动，维护会员的合法权益，并接受市交通部门的业务指导。
机构身份与可选事项记录
-/
def check_eb2336caf7cb_8 : Rule :=
  ⟨"出租汽车经营者", "依法组建行业协会，制定行业规范及相关管理制度，按照协会章程开展活动，维护会员的合法权益，并接受市交通部门的业务指导", .permission⟩
theorem rule_eb2336caf7cb_8 (e : Evidence) :
    review check_eb2336caf7cb_8 e = finding check_eb2336caf7cb_8.role true ↔ e.sameCase = true ∧
    e.identity check_eb2336caf7cb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb2336caf7cb_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb2336caf7cb_8.office check_eb2336caf7cb_8.remit = .yes :=
  seen_iff check_eb2336caf7cb_8 e
example : tests check_eb2336caf7cb_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三条（节选）　市水行政主管部门可以委托专门管理机构，负责日常监督和管理工作。
机构身份与可选事项记录
-/
def check_e7d249ff2f7c_3 : Rule :=
  ⟨"市水行政主管部门", "委托专门管理机构，负责日常监督和管理工作", .permission⟩
theorem rule_e7d249ff2f7c_3 (e : Evidence) :
    review check_e7d249ff2f7c_3 e = finding check_e7d249ff2f7c_3.role true ↔ e.sameCase = true ∧
    e.identity check_e7d249ff2f7c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7d249ff2f7c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7d249ff2f7c_3.office check_e7d249ff2f7c_3.remit = .yes :=
  seen_iff check_e7d249ff2f7c_3 e
example : tests check_e7d249ff2f7c_3 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十五条（节选）　城市供水企业负责管理公共供水管网至用户注册水表的设施，用户负责管理注册水表（含注册水表）以内的管道等用水设施。
机构身份与职责记录
-/
def check_e7d249ff2f7c_35 : Rule :=
  ⟨"城市供水企业", "管理公共供水管网至用户注册水表的设施，用户负责管理注册水表（含注册水表）以内的管道等用水设施", .responsible⟩
theorem rule_e7d249ff2f7c_35 (e : Evidence) :
    review check_e7d249ff2f7c_35 e = finding check_e7d249ff2f7c_35.role true ↔ e.sameCase = true ∧
    e.identity check_e7d249ff2f7c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7d249ff2f7c_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7d249ff2f7c_35.office check_e7d249ff2f7c_35.remit = .yes :=
  seen_iff check_e7d249ff2f7c_35 e
example : tests check_e7d249ff2f7c_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十六条（节选）　水行政主管部门应当在受理排水许可申请二十日内作出是否核发排水许可证的决定。
机构身份与应办事项记录
-/
def check_e7d249ff2f7c_46 : Rule :=
  ⟨"水行政主管部门", "在受理排水许可申请二十日内作出是否核发排水许可证的决定", .duty⟩
theorem rule_e7d249ff2f7c_46 (e : Evidence) :
    review check_e7d249ff2f7c_46 e = finding check_e7d249ff2f7c_46.role true ↔ e.sameCase = true ∧
    e.identity check_e7d249ff2f7c_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7d249ff2f7c_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7d249ff2f7c_46.office check_e7d249ff2f7c_46.remit = .yes :=
  seen_iff check_e7d249ff2f7c_46 e
example : tests check_e7d249ff2f7c_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十一条（节选）　市、区人民政府应当广泛开展节约用水的宣传教育，提高公民节约用水意识。
机构身份与应办事项记录
-/
def check_e7d249ff2f7c_61 : Rule :=
  ⟨"市、区人民政府", "广泛开展节约用水的宣传教育，提高公民节约用水意识", .duty⟩
theorem rule_e7d249ff2f7c_61 (e : Evidence) :
    review check_e7d249ff2f7c_61 e = finding check_e7d249ff2f7c_61.role true ↔ e.sameCase = true ∧
    e.identity check_e7d249ff2f7c_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7d249ff2f7c_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7d249ff2f7c_61.office check_e7d249ff2f7c_61.remit = .yes :=
  seen_iff check_e7d249ff2f7c_61 e
example : tests check_e7d249ff2f7c_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十六条（节选）　市、区人民政府及其有关部门应当将危旧房屋相对集中的区域优先纳入旧城区改造规划。
机构身份与应办事项记录
-/
def check_60382a2061a4_36 : Rule :=
  ⟨"市、区人民政府及其有关部门", "将危旧房屋相对集中的区域优先纳入旧城区改造规划", .duty⟩
theorem rule_60382a2061a4_36 (e : Evidence) :
    review check_60382a2061a4_36 e = finding check_60382a2061a4_36.role true ↔ e.sameCase = true ∧
    e.identity check_60382a2061a4_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60382a2061a4_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60382a2061a4_36.office check_60382a2061a4_36.remit = .yes :=
  seen_iff check_60382a2061a4_36 e
example : tests check_60382a2061a4_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十六条（节选）　市、区人民政府应当建立健全科技资源共享机制，提供科技基础设施、科学仪器设施、科研文献、科技数据等科技资源开放共享和增值服务。
机构身份与应办事项记录
-/
def check_199af14e04bf_26 : Rule :=
  ⟨"市、区人民政府", "建立健全科技资源共享机制，提供科技基础设施、科学仪器设施、科研文献、科技数据等科技资源开放共享和增值服务", .duty⟩
theorem rule_199af14e04bf_26 (e : Evidence) :
    review check_199af14e04bf_26 e = finding check_199af14e04bf_26.role true ↔ e.sameCase = true ∧
    e.identity check_199af14e04bf_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_199af14e04bf_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_199af14e04bf_26.office check_199af14e04bf_26.remit = .yes :=
  seen_iff check_199af14e04bf_26 e
example : tests check_199af14e04bf_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第五条（节选）　市、区生态环境保护行政主管部门负责龙塘饮用水水源环境保护管理具体工作，对龙塘饮用水水源污染防治实施统一监督管理。
机构身份与职责记录
-/
def check_c3860c10e9f3_5 : Rule :=
  ⟨"市、区生态环境保护行政主管部门", "龙塘饮用水水源环境保护管理具体工作，对龙塘饮用水水源污染防治实施统一监督管理", .responsible⟩
theorem rule_c3860c10e9f3_5 (e : Evidence) :
    review check_c3860c10e9f3_5 e = finding check_c3860c10e9f3_5.role true ↔ e.sameCase = true ∧
    e.identity check_c3860c10e9f3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3860c10e9f3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3860c10e9f3_5.office check_c3860c10e9f3_5.remit = .yes :=
  seen_iff check_c3860c10e9f3_5 e
example : tests check_c3860c10e9f3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
