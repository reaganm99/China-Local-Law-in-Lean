import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内学校安全管理工作的统筹协调、指导和监督，其他学校主管部门按照职责做好有关学校的安全管理工作。
机构身份与职责记录
-/
def check_1e50f183f091_5 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "本行政区域内学校安全管理工作的统筹协调、指导和监督，其他学校主管部门按照职责做好有关学校的安全管理工作", .responsible⟩
theorem rule_1e50f183f091_5 (e : Evidence) :
    review check_1e50f183f091_5 e = finding check_1e50f183f091_5.role true ↔ e.sameCase = true ∧
    e.identity check_1e50f183f091_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e50f183f091_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e50f183f091_5.office check_1e50f183f091_5.remit = .yes :=
  seen_iff check_1e50f183f091_5 e
example : tests check_1e50f183f091_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十六条（节选）　县级以上人民政府应当依法划定饮用水水源保护区，并采取措施防止饮用水水源污染，保证城乡居民饮用水的安全。
机构身份与应办事项记录
-/
def check_d947b7882b46_16 : Rule :=
  ⟨"县级以上人民政府", "依法划定饮用水水源保护区，并采取措施防止饮用水水源污染，保证城乡居民饮用水的安全", .duty⟩
theorem rule_d947b7882b46_16 (e : Evidence) :
    review check_d947b7882b46_16 e = finding check_d947b7882b46_16.role true ↔ e.sameCase = true ∧
    e.identity check_d947b7882b46_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d947b7882b46_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d947b7882b46_16.office check_d947b7882b46_16.remit = .yes :=
  seen_iff check_d947b7882b46_16 e
example : tests check_d947b7882b46_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第四条（节选）　县级以上人民政府林业主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划编制、湿地开发利用的监督管理、湿地生态保护修复工作。
机构身份与职责记录
-/
def check_cfc8f1578083_4 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "本行政区域内湿地资源的监督管理，负责湿地保护规划编制、湿地开发利用的监督管理、湿地生态保护修复工作", .responsible⟩
theorem rule_cfc8f1578083_4 (e : Evidence) :
    review check_cfc8f1578083_4 e = finding check_cfc8f1578083_4.role true ↔ e.sameCase = true ∧
    e.identity check_cfc8f1578083_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cfc8f1578083_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cfc8f1578083_4.office check_cfc8f1578083_4.remit = .yes :=
  seen_iff check_cfc8f1578083_4 e
example : tests check_cfc8f1578083_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十三条（节选）　设区的市人民政府可以根据本地实际，优化用血优惠政策。
机构身份与可选事项记录
-/
def check_b50419df9aef_13 : Rule :=
  ⟨"设区的市人民政府", "根据本地实际，优化用血优惠政策", .permission⟩
theorem rule_b50419df9aef_13 (e : Evidence) :
    review check_b50419df9aef_13 e = finding check_b50419df9aef_13.role true ↔ e.sameCase = true ∧
    e.identity check_b50419df9aef_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b50419df9aef_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b50419df9aef_13.office check_b50419df9aef_13.remit = .yes :=
  seen_iff check_b50419df9aef_13 e
example : tests check_b50419df9aef_13 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
