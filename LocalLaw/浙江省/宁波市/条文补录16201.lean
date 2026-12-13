import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十一条（节选）　中等职业教育实行市和县（市）人民政府领导下各部门分工负责的管理体制。
分句明示机构与承办事项
-/
def check_a89cd1c9031c_11 : Rule :=
  ⟨"中等职业教育实行市和县（市）人民政府", "领导下各部门分工负责的管理体制", .responsible⟩
theorem rule_a89cd1c9031c_11 (e : Evidence) :
    review check_a89cd1c9031c_11 e = finding check_a89cd1c9031c_11.role true ↔ e.sameCase = true ∧
    e.identity check_a89cd1c9031c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a89cd1c9031c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a89cd1c9031c_11.office check_a89cd1c9031c_11.remit = .yes :=
  seen_iff check_a89cd1c9031c_11 e
example : tests check_a89cd1c9031c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第三条（节选）　市、区（县、市）科学技术主管部门和市场监督管理部门按照本条例规定承担建立健全技术秘密保护工作服务体系和管理、指导等职责。
分句明示机构与承办事项
-/
def check_5bdcca577067_3 : Rule :=
  ⟨"市、区（县、市）科学技术主管部门和市场监督管理部门", "按照本条例规定承担建立健全技术秘密保护工作服务体系和管理、指导等职责", .responsible⟩
theorem rule_5bdcca577067_3 (e : Evidence) :
    review check_5bdcca577067_3 e = finding check_5bdcca577067_3.role true ↔ e.sameCase = true ∧
    e.identity check_5bdcca577067_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5bdcca577067_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5bdcca577067_3.office check_5bdcca577067_3.remit = .yes :=
  seen_iff check_5bdcca577067_3 e
example : tests check_5bdcca577067_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第五条（节选）　市和沿江区（市）发展和改革、自然资源和规划、住房和城乡建设、城市管理、生态环境、交通运输（港口管理）、海事、公安等主管部门依照职责分工，共同做好三江河道管理的相关工作。
分句明示机构与承办事项
-/
def check_786be5bc8a2a_5 : Rule :=
  ⟨"市和沿江区（市）发展和改革、自然资源和规划、住房和城乡建设、城市管理、生态环境、交通运输（港口管理）、海事、公安等主管部门", "依照职责分工，共同做好三江河道管理的相关工作", .responsible⟩
theorem rule_786be5bc8a2a_5 (e : Evidence) :
    review check_786be5bc8a2a_5 e = finding check_786be5bc8a2a_5.role true ↔ e.sameCase = true ∧
    e.identity check_786be5bc8a2a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_786be5bc8a2a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_786be5bc8a2a_5.office check_786be5bc8a2a_5.remit = .yes :=
  seen_iff check_786be5bc8a2a_5 e
example : tests check_786be5bc8a2a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四条（节选）　市和沿象山港县（市）、区环境保护行政主管部门负责对象山港的海洋环境保护工作实施指导和监督，协调部门之间的重大环境污染防治工作，并负责防治象山港陆源污染物和海岸工程建设项目对海洋污染损害的环境保护工作。
分句明示机构与承办事项
-/
def check_28c97f0a803d_4 : Rule :=
  ⟨"市和沿象山港县（市）、区环境保护行政主管部门", "负责对象山港的海洋环境保护工作实施指导和监督，协调部门之间的重大环境污染防治工作，并负责防治象山港陆源污染物和海岸工程建设项目对海洋污染损害的环境保护工作", .responsible⟩
theorem rule_28c97f0a803d_4 (e : Evidence) :
    review check_28c97f0a803d_4 e = finding check_28c97f0a803d_4.role true ↔ e.sameCase = true ∧
    e.identity check_28c97f0a803d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28c97f0a803d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28c97f0a803d_4.office check_28c97f0a803d_4.remit = .yes :=
  seen_iff check_28c97f0a803d_4 e
example : tests check_28c97f0a803d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
