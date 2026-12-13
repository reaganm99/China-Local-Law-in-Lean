import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二条（节选）　市人民代表大会审查和批准市中长期计划和年度计划及其执行情况的报告；
分句明示机构与承办事项
-/
def check_553514854e2c_2 : Rule :=
  ⟨"市人民代表大会", "审查和批准市中长期计划和年度计划及其执行情况的报告", .responsible⟩
theorem rule_553514854e2c_2 (e : Evidence) :
    review check_553514854e2c_2 e = finding check_553514854e2c_2.role true ↔ e.sameCase = true ∧
    e.identity check_553514854e2c_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_553514854e2c_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_553514854e2c_2.office check_553514854e2c_2.remit = .yes :=
  seen_iff check_553514854e2c_2 e
example : tests check_553514854e2c_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十二条（节选）　市、区人民政府负责本行政区域内旅游安全工作，建立健全旅游安全工作责任制；
分句明示机构与承办事项
-/
def check_f4392cc579cb_32 : Rule :=
  ⟨"市、区人民政府", "负责本行政区域内旅游安全工作，建立健全旅游安全工作责任制", .responsible⟩
theorem rule_f4392cc579cb_32 (e : Evidence) :
    review check_f4392cc579cb_32 e = finding check_f4392cc579cb_32.role true ↔ e.sameCase = true ∧
    e.identity check_f4392cc579cb_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4392cc579cb_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4392cc579cb_32.office check_f4392cc579cb_32.remit = .yes :=
  seen_iff check_f4392cc579cb_32 e
example : tests check_f4392cc579cb_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十五条（节选）　建设单位依法对建设工程消防设计、施工质量负首要责任。
分句明示机构与承办事项
-/
def check_46663b52e1c9_35 : Rule :=
  ⟨"建设单位", "依法对建设工程消防设计、施工质量负首要责任", .responsible⟩
theorem rule_46663b52e1c9_35 (e : Evidence) :
    review check_46663b52e1c9_35 e = finding check_46663b52e1c9_35.role true ↔ e.sameCase = true ∧
    e.identity check_46663b52e1c9_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46663b52e1c9_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46663b52e1c9_35.office check_46663b52e1c9_35.remit = .yes :=
  seen_iff check_46663b52e1c9_35 e
example : tests check_46663b52e1c9_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第六条（节选）　联席会议成员单位按照各自职责，协同做好献血工作。
分句明示机构与承办事项
-/
def check_64ce80d6b047_6 : Rule :=
  ⟨"联席会议成员单位", "按照各自职责，协同做好献血工作", .responsible⟩
theorem rule_64ce80d6b047_6 (e : Evidence) :
    review check_64ce80d6b047_6 e = finding check_64ce80d6b047_6.role true ↔ e.sameCase = true ∧
    e.identity check_64ce80d6b047_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64ce80d6b047_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64ce80d6b047_6.office check_64ce80d6b047_6.remit = .yes :=
  seen_iff check_64ce80d6b047_6 e
example : tests check_64ce80d6b047_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十八条（节选）　卫生健康（中医药）部门会同有关部门推动中医药知识产权协同保护，建立中医药传统知识保护数据库、保护名录等，加强以经典名方等为基础的中药新药研发、工艺制法等方面的保护。
分句明示机构与承办事项
-/
def check_719bc0378481_38 : Rule :=
  ⟨"卫生健康（中医药）部门", "会同有关部门推动中医药知识产权协同保护，建立中医药传统知识保护数据库、保护名录等，加强以经典名方等为基础的中药新药研发、工艺制法等方面的保护", .responsible⟩
theorem rule_719bc0378481_38 (e : Evidence) :
    review check_719bc0378481_38 e = finding check_719bc0378481_38.role true ↔ e.sameCase = true ∧
    e.identity check_719bc0378481_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_719bc0378481_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_719bc0378481_38.office check_719bc0378481_38.remit = .yes :=
  seen_iff check_719bc0378481_38 e
example : tests check_719bc0378481_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三十三条（节选）　管线产权、管理单位配合做好迁移、改建工作。
分句明示机构与承办事项
-/
def check_6713cf1183f8_33 : Rule :=
  ⟨"管线产权、管理单位", "配合做好迁移、改建工作", .responsible⟩
theorem rule_6713cf1183f8_33 (e : Evidence) :
    review check_6713cf1183f8_33 e = finding check_6713cf1183f8_33.role true ↔ e.sameCase = true ∧
    e.identity check_6713cf1183f8_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6713cf1183f8_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6713cf1183f8_33.office check_6713cf1183f8_33.remit = .yes :=
  seen_iff check_6713cf1183f8_33 e
example : tests check_6713cf1183f8_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
