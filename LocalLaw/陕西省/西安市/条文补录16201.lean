import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第九条（节选）　管理中心根据西安住房公积金管理委员会的统一决策，统一负责本市行政区域内住房公积金的管理运作，实行统一规章制度、统一核算，并实行一厅式办公。
分句明示机构与承办事项
-/
def check_aa3fb0c3dd9d_9 : Rule :=
  ⟨"管理中心", "根据西安住房公积金管理委员会的统一决策，统一负责本市行政区域内住房公积金的管理运作，实行统一规章制度、统一核算，并实行一厅式办公", .responsible⟩
theorem rule_aa3fb0c3dd9d_9 (e : Evidence) :
    review check_aa3fb0c3dd9d_9 e = finding check_aa3fb0c3dd9d_9.role true ↔ e.sameCase = true ∧
    e.identity check_aa3fb0c3dd9d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa3fb0c3dd9d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa3fb0c3dd9d_9.office check_aa3fb0c3dd9d_9.remit = .yes :=
  seen_iff check_aa3fb0c3dd9d_9 e
example : tests check_aa3fb0c3dd9d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第十九条（节选）　农林行政管理部门协助生态环境行政主管部门制定保护区内农药、化肥的施用标准，负责农药、化肥施用的监督管理和林地植被的保护管理。
分句明示机构与承办事项
-/
def check_db0e6432d667_19 : Rule :=
  ⟨"农林行政管理部门", "协助生态环境行政主管部门制定保护区内农药、化肥的施用标准，负责农药、化肥施用的监督管理和林地植被的保护管理", .responsible⟩
theorem rule_db0e6432d667_19 (e : Evidence) :
    review check_db0e6432d667_19 e = finding check_db0e6432d667_19.role true ↔ e.sameCase = true ∧
    e.identity check_db0e6432d667_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db0e6432d667_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db0e6432d667_19.office check_db0e6432d667_19.remit = .yes :=
  seen_iff check_db0e6432d667_19 e
example : tests check_db0e6432d667_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十七条（节选）　企业工会依法监督本企业的劳动保护工作，维护职工在生产劳动中的安全和健康，参与本企业职工因工伤亡事故的调查处理。
分句明示机构与承办事项
-/
def check_8c883f548e4a_17 : Rule :=
  ⟨"企业工会", "依法监督本企业的劳动保护工作，维护职工在生产劳动中的安全和健康，参与本企业职工因工伤亡事故的调查处理", .responsible⟩
theorem rule_8c883f548e4a_17 (e : Evidence) :
    review check_8c883f548e4a_17 e = finding check_8c883f548e4a_17.role true ↔ e.sameCase = true ∧
    e.identity check_8c883f548e4a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c883f548e4a_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c883f548e4a_17.office check_8c883f548e4a_17.remit = .yes :=
  seen_iff check_8c883f548e4a_17 e
example : tests check_8c883f548e4a_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第三十条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的居民住宅区消防安全管理工作。
分句明示机构与承办事项
-/
def check_077758eb21d3_30 : Rule :=
  ⟨"开发区管理委员会", "依照市人民政府授权，负责开发区职责范围内的居民住宅区消防安全管理工作", .responsible⟩
theorem rule_077758eb21d3_30 (e : Evidence) :
    review check_077758eb21d3_30 e = finding check_077758eb21d3_30.role true ↔ e.sameCase = true ∧
    e.identity check_077758eb21d3_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_077758eb21d3_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_077758eb21d3_30.office check_077758eb21d3_30.remit = .yes :=
  seen_iff check_077758eb21d3_30 e
example : tests check_077758eb21d3_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十八条（节选）　市住房建设行政主管部门依照有关法律、法规,制定建筑装饰装修发展规划和管理措施；
分句明示机构与承办事项
-/
def check_f4013dba9c85_48 : Rule :=
  ⟨"市住房建设行政主管部门", "依照有关法律、法规,制定建筑装饰装修发展规划和管理措施", .responsible⟩
theorem rule_f4013dba9c85_48 (e : Evidence) :
    review check_f4013dba9c85_48 e = finding check_f4013dba9c85_48.role true ↔ e.sameCase = true ∧
    e.identity check_f4013dba9c85_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4013dba9c85_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4013dba9c85_48.office check_f4013dba9c85_48.remit = .yes :=
  seen_iff check_f4013dba9c85_48 e
example : tests check_f4013dba9c85_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第六条（节选）　市、区、县人民政府发改、城乡建设、市政公用、工业和信息化、财政、规划、国土资源、公安、交通、水务、农林、环境保护、安全生产监督、民政、卫生计生、旅游、电力等有关部门按照各自职责，共同做好气象灾害防御工作。
分句明示机构与承办事项
-/
def check_d54a50f9525d_6 : Rule :=
  ⟨"市、区、县人民政府发改、城乡建设、市政公用、工业和信息化、财政、规划、国土资源、公安、交通、水务、农林、环境保护、安全生产监督、民政、卫生计生、旅游、电力等有关部门", "按照各自职责，共同做好气象灾害防御工作", .responsible⟩
theorem rule_d54a50f9525d_6 (e : Evidence) :
    review check_d54a50f9525d_6 e = finding check_d54a50f9525d_6.role true ↔ e.sameCase = true ∧
    e.identity check_d54a50f9525d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54a50f9525d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54a50f9525d_6.office check_d54a50f9525d_6.remit = .yes :=
  seen_iff check_d54a50f9525d_6 e
example : tests check_d54a50f9525d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
