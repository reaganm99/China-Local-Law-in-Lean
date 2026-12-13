import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第六条（节选）　城市管理部门负责指导、监督城市公园、广场、公共绿地等公共场所设置犬只禁入标识，并查处违法进入行为；
分句明示机构与承办事项
-/
def check_1d38b14489e8_6 : Rule :=
  ⟨"城市管理部门", "负责指导、监督城市公园、广场、公共绿地等公共场所设置犬只禁入标识，并查处违法进入行为", .responsible⟩
theorem rule_1d38b14489e8_6 (e : Evidence) :
    review check_1d38b14489e8_6 e = finding check_1d38b14489e8_6.role true ↔ e.sameCase = true ∧
    e.identity check_1d38b14489e8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d38b14489e8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d38b14489e8_6.office check_1d38b14489e8_6.remit = .yes :=
  seen_iff check_1d38b14489e8_6 e
example : tests check_1d38b14489e8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第十六条（节选）　生态环境主管部门在职责范围内对机动车、非道路移动机械排放检验机构的排放检验操作规范性进行监督检查。
分句明示机构与承办事项
-/
def check_66b0fbec1776_16 : Rule :=
  ⟨"生态环境主管部门", "在职责范围内对机动车、非道路移动机械排放检验机构的排放检验操作规范性进行监督检查", .responsible⟩
theorem rule_66b0fbec1776_16 (e : Evidence) :
    review check_66b0fbec1776_16 e = finding check_66b0fbec1776_16.role true ↔ e.sameCase = true ∧
    e.identity check_66b0fbec1776_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66b0fbec1776_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66b0fbec1776_16.office check_66b0fbec1776_16.remit = .yes :=
  seen_iff check_66b0fbec1776_16 e
example : tests check_66b0fbec1776_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十四条（节选）　农业农村主管部门负责监督管理农药、肥料等农业投入品的合理使用，指导和监督管理农作物秸秆和畜禽粪便、污水等农业废弃物资源化利用、农田退水治理以及畜禽、水产生态健康养殖，参与监督指导种植、养殖和渔港渔业船舶的水污染防治工作。
分句明示机构与承办事项
-/
def check_037a28b8c8f0_14 : Rule :=
  ⟨"农业农村主管部门", "负责监督管理农药、肥料等农业投入品的合理使用，指导和监督管理农作物秸秆和畜禽粪便、污水等农业废弃物资源化利用、农田退水治理以及畜禽、水产生态健康养殖，参与监督指导种植、养殖和渔港渔业船舶的水污染防治工作", .responsible⟩
theorem rule_037a28b8c8f0_14 (e : Evidence) :
    review check_037a28b8c8f0_14 e = finding check_037a28b8c8f0_14.role true ↔ e.sameCase = true ∧
    e.identity check_037a28b8c8f0_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_037a28b8c8f0_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_037a28b8c8f0_14.office check_037a28b8c8f0_14.remit = .yes :=
  seen_iff check_037a28b8c8f0_14 e
example : tests check_037a28b8c8f0_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第九条（节选）　沿河村民委员会、居民委员会协助做好本村（居）河段的环境综合整治工作。
分句明示机构与承办事项
-/
def check_e4bb4907277a_9 : Rule :=
  ⟨"沿河村民委员会、居民委员会", "协助做好本村（居）河段的环境综合整治工作", .responsible⟩
theorem rule_e4bb4907277a_9 (e : Evidence) :
    review check_e4bb4907277a_9 e = finding check_e4bb4907277a_9.role true ↔ e.sameCase = true ∧
    e.identity check_e4bb4907277a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4bb4907277a_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4bb4907277a_9.office check_e4bb4907277a_9.remit = .yes :=
  seen_iff check_e4bb4907277a_9 e
example : tests check_e4bb4907277a_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第四条（节选）　市、鱼台县人民政府生态环境部门负责对鱼台大米种植区域的规模灌区灌溉用水水质、大气环境质量开展监测和评价。
分句明示机构与承办事项
-/
def check_5592ea641fa4_4 : Rule :=
  ⟨"市、鱼台县人民政府生态环境部门", "负责对鱼台大米种植区域的规模灌区灌溉用水水质、大气环境质量开展监测和评价", .responsible⟩
theorem rule_5592ea641fa4_4 (e : Evidence) :
    review check_5592ea641fa4_4 e = finding check_5592ea641fa4_4.role true ↔ e.sameCase = true ∧
    e.identity check_5592ea641fa4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5592ea641fa4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5592ea641fa4_4.office check_5592ea641fa4_4.remit = .yes :=
  seen_iff check_5592ea641fa4_4 e
example : tests check_5592ea641fa4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
