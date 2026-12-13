import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十三条（节选）　省公共图书馆负责全省的文献信息保障、地方文献信息收藏、古籍保护、学术研究、业务指导和培训、行业协作协调、业务标准制定、科技运用与信息化推广等业务，推动全民阅读，开展交流与合作。
同一办理主体的机构身份与职责记录
-/
def check_3b1abaed1961_13 : Rule :=
  ⟨"省公共图书馆", "全省的文献信息保障、地方文献信息收藏、古籍保护、学术研究、业务指导和培训、行业协作协调、业务标准制定、科技运用与信息化推广等业务，推动全民阅读，开展交流与合作", .responsible⟩
theorem rule_3b1abaed1961_13 (e : Evidence) :
    review check_3b1abaed1961_13 e = finding check_3b1abaed1961_13.role true ↔ e.sameCase = true ∧
    e.identity check_3b1abaed1961_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b1abaed1961_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b1abaed1961_13.office check_3b1abaed1961_13.remit = .yes :=
  seen_iff check_3b1abaed1961_13 e
example : tests check_3b1abaed1961_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十四条（节选）　市州公共图书馆负责区域内公共图书馆业务的指导和协调，组织实施统一的业务标准和服务规范，推进信息化管理系统和图书馆数字化建设，组织专业化培训。
同一办理主体的机构身份与职责记录
-/
def check_3b1abaed1961_14 : Rule :=
  ⟨"市州公共图书馆", "区域内公共图书馆业务的指导和协调，组织实施统一的业务标准和服务规范，推进信息化管理系统和图书馆数字化建设，组织专业化培训", .responsible⟩
theorem rule_3b1abaed1961_14 (e : Evidence) :
    review check_3b1abaed1961_14 e = finding check_3b1abaed1961_14.role true ↔ e.sameCase = true ∧
    e.identity check_3b1abaed1961_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b1abaed1961_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b1abaed1961_14.office check_3b1abaed1961_14.remit = .yes :=
  seen_iff check_3b1abaed1961_14 e
example : tests check_3b1abaed1961_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十九条（节选）　供水单位负责组织本单位人员进行卫生知识培训和健康检查。
同一办理主体的机构身份与职责记录
-/
def check_801b24a25628_19 : Rule :=
  ⟨"供水单位", "组织本单位人员进行卫生知识培训和健康检查", .responsible⟩
theorem rule_801b24a25628_19 (e : Evidence) :
    review check_801b24a25628_19 e = finding check_801b24a25628_19.role true ↔ e.sameCase = true ∧
    e.identity check_801b24a25628_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_801b24a25628_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_801b24a25628_19.office check_801b24a25628_19.remit = .yes :=
  seen_iff check_801b24a25628_19 e
example : tests check_801b24a25628_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三十二条（节选）　县级以上人民政府农业农村主管部门和乡镇人民政府、街道办事处应当建立举报制度，公布举报电话、通信地址或者电子邮箱，受理对违反本条例规定行为的举报，及时依法处理，并为举报人保密。
同一办理主体的机构身份与应办事项记录
-/
def check_a05095de9da9_32 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门和乡镇人民政府、街道办事处", "建立举报制度，公布举报电话、通信地址或者电子邮箱，受理对违反本条例规定行为的举报，及时依法处理，并为举报人保密", .duty⟩
theorem rule_a05095de9da9_32 (e : Evidence) :
    review check_a05095de9da9_32 e = finding check_a05095de9da9_32.role true ↔ e.sameCase = true ∧
    e.identity check_a05095de9da9_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a05095de9da9_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a05095de9da9_32.office check_a05095de9da9_32.remit = .yes :=
  seen_iff check_a05095de9da9_32 e
example : tests check_a05095de9da9_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
