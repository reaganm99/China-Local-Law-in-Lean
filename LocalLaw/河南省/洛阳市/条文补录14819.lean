import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第四条（节选）　市、县（市、区）人民政府负责本条例在本行政区域内的贯彻实施。
机构身份与职责记录
-/
def check_7cbb41a6faf5_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "本条例在本行政区域内的贯彻实施", .responsible⟩
theorem rule_7cbb41a6faf5_4 (e : Evidence) :
    review check_7cbb41a6faf5_4 e = finding check_7cbb41a6faf5_4.role true ↔ e.sameCase = true ∧
    e.identity check_7cbb41a6faf5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7cbb41a6faf5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7cbb41a6faf5_4.office check_7cbb41a6faf5_4.remit = .yes :=
  seen_iff check_7cbb41a6faf5_4 e
example : tests check_7cbb41a6faf5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第九条（节选）　国有及国有控股企业应当建立以职工代表大会为基本形式的民主管理制度。
机构身份与应办事项记录
-/
def check_7cbb41a6faf5_9 : Rule :=
  ⟨"国有及国有控股企业", "建立以职工代表大会为基本形式的民主管理制度", .duty⟩
theorem rule_7cbb41a6faf5_9 (e : Evidence) :
    review check_7cbb41a6faf5_9 e = finding check_7cbb41a6faf5_9.role true ↔ e.sameCase = true ∧
    e.identity check_7cbb41a6faf5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7cbb41a6faf5_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7cbb41a6faf5_9.office check_7cbb41a6faf5_9.remit = .yes :=
  seen_iff check_7cbb41a6faf5_9 e
example : tests check_7cbb41a6faf5_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第四条（节选）　市、县（市、区）人民政府应当将中小学校、幼儿园规划建设纳入国民经济和社会发展规划及城市总体规划，并负责组织实施。
机构身份与应办事项记录
-/
def check_9ad8c88dbd6b_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "将中小学校、幼儿园规划建设纳入国民经济和社会发展规划及城市总体规划，并负责组织实施", .duty⟩
theorem rule_9ad8c88dbd6b_4 (e : Evidence) :
    review check_9ad8c88dbd6b_4 e = finding check_9ad8c88dbd6b_4.role true ↔ e.sameCase = true ∧
    e.identity check_9ad8c88dbd6b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad8c88dbd6b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad8c88dbd6b_4.office check_9ad8c88dbd6b_4.remit = .yes :=
  seen_iff check_9ad8c88dbd6b_4 e
example : tests check_9ad8c88dbd6b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据经济发展速度和人口增长需要，按照中小学校、幼儿园布局专项规划的要求组织建设。
机构身份与应办事项记录
-/
def check_9ad8c88dbd6b_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "根据经济发展速度和人口增长需要，按照中小学校、幼儿园布局专项规划的要求组织建设", .duty⟩
theorem rule_9ad8c88dbd6b_12 (e : Evidence) :
    review check_9ad8c88dbd6b_12 e = finding check_9ad8c88dbd6b_12.role true ↔ e.sameCase = true ∧
    e.identity check_9ad8c88dbd6b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ad8c88dbd6b_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ad8c88dbd6b_12.office check_9ad8c88dbd6b_12.remit = .yes :=
  seen_iff check_9ad8c88dbd6b_12 e
example : tests check_9ad8c88dbd6b_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三条（节选）　市、县（市、区）地质矿产行政主管部门负责本行政区域内矿产资源勘查、开采的监督管理和矿产品经营的有关监督管理工作，其他有关部门按照各自的职责会同同级地质矿产行政主管部门进行矿产资源勘查、开采的监督管理工作。
机构身份与职责记录
-/
def check_5a6081d19124_3 : Rule :=
  ⟨"市、县（市、区）地质矿产行政主管部门", "本行政区域内矿产资源勘查、开采的监督管理和矿产品经营的有关监督管理工作，其他有关部门按照各自的职责会同同级地质矿产行政主管部门进行矿产资源勘查、开采的监督管理工作", .responsible⟩
theorem rule_5a6081d19124_3 (e : Evidence) :
    review check_5a6081d19124_3 e = finding check_5a6081d19124_3.role true ↔ e.sameCase = true ∧
    e.identity check_5a6081d19124_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a6081d19124_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a6081d19124_3.office check_5a6081d19124_3.remit = .yes :=
  seen_iff check_5a6081d19124_3 e
example : tests check_5a6081d19124_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第四条（节选）　市、县（市、区）人民政府必须加强矿产资源的保护和管理工作，保障矿产资源法律、法规在本行政区域内的贯彻实施。
机构身份与应办事项记录
-/
def check_5a6081d19124_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强矿产资源的保护和管理工作，保障矿产资源法律、法规在本行政区域内的贯彻实施", .duty⟩
theorem rule_5a6081d19124_4 (e : Evidence) :
    review check_5a6081d19124_4 e = finding check_5a6081d19124_4.role true ↔ e.sameCase = true ∧
    e.identity check_5a6081d19124_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a6081d19124_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a6081d19124_4.office check_5a6081d19124_4.remit = .yes :=
  seen_iff check_5a6081d19124_4 e
example : tests check_5a6081d19124_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四条（节选）　市、县（市）人民政府供热行政主管部门负责本行政区域内的供热用热监督管理工作。
机构身份与职责记录
-/
def check_1a591a385af0_4 : Rule :=
  ⟨"市、县（市）人民政府供热行政主管部门", "本行政区域内的供热用热监督管理工作", .responsible⟩
theorem rule_1a591a385af0_4 (e : Evidence) :
    review check_1a591a385af0_4 e = finding check_1a591a385af0_4.role true ↔ e.sameCase = true ∧
    e.identity check_1a591a385af0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a591a385af0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a591a385af0_4.office check_1a591a385af0_4.remit = .yes :=
  seen_iff check_1a591a385af0_4 e
example : tests check_1a591a385af0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第五条（节选）　市、县（市）人民政府应当将供热事业纳入国民经济和社会发展规划，加强供热基础设施建设，提升供热保障能力，提高供热普及率，改善城市生态环境。
机构身份与应办事项记录
-/
def check_1a591a385af0_5 : Rule :=
  ⟨"市、县（市）人民政府", "将供热事业纳入国民经济和社会发展规划，加强供热基础设施建设，提升供热保障能力，提高供热普及率，改善城市生态环境", .duty⟩
theorem rule_1a591a385af0_5 (e : Evidence) :
    review check_1a591a385af0_5 e = finding check_1a591a385af0_5.role true ↔ e.sameCase = true ∧
    e.identity check_1a591a385af0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a591a385af0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a591a385af0_5.office check_1a591a385af0_5.remit = .yes :=
  seen_iff check_1a591a385af0_5 e
example : tests check_1a591a385af0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第八条（节选）　市、县（市）供热行政主管部门应当会同发展改革、自然资源、规划等有关行政管理部门，依据城市、镇总体规划组织编制供热专项规划，并经本级政府批准后报上一级供热行政主管部门备案。
机构身份与应办事项记录
-/
def check_1a591a385af0_8 : Rule :=
  ⟨"市、县（市）供热行政主管部门", "会同发展改革、自然资源、规划等有关行政管理部门，依据城市、镇总体规划组织编制供热专项规划，并经本级政府批准后报上一级供热行政主管部门备案", .duty⟩
theorem rule_1a591a385af0_8 (e : Evidence) :
    review check_1a591a385af0_8 e = finding check_1a591a385af0_8.role true ↔ e.sameCase = true ∧
    e.identity check_1a591a385af0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a591a385af0_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a591a385af0_8.office check_1a591a385af0_8.remit = .yes :=
  seen_iff check_1a591a385af0_8 e
example : tests check_1a591a385af0_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十一条（节选）　市、县（市）供热行政主管部门应当依据供热专项规划制订新、老供热管网建设或者改造计划，并分步实施。
机构身份与应办事项记录
-/
def check_1a591a385af0_11 : Rule :=
  ⟨"市、县（市）供热行政主管部门", "依据供热专项规划制订新、老供热管网建设或者改造计划，并分步实施", .duty⟩
theorem rule_1a591a385af0_11 (e : Evidence) :
    review check_1a591a385af0_11 e = finding check_1a591a385af0_11.role true ↔ e.sameCase = true ∧
    e.identity check_1a591a385af0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a591a385af0_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a591a385af0_11.office check_1a591a385af0_11.remit = .yes :=
  seen_iff check_1a591a385af0_11 e
example : tests check_1a591a385af0_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十二条（节选）　热生产企业、热经营企业应当在供热开始之日十五日前具备供热条件。
机构身份与应办事项记录
-/
def check_1a591a385af0_22 : Rule :=
  ⟨"热生产企业、热经营企业", "在供热开始之日十五日前具备供热条件", .duty⟩
theorem rule_1a591a385af0_22 (e : Evidence) :
    review check_1a591a385af0_22 e = finding check_1a591a385af0_22.role true ↔ e.sameCase = true ∧
    e.identity check_1a591a385af0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a591a385af0_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a591a385af0_22.office check_1a591a385af0_22.remit = .yes :=
  seen_iff check_1a591a385af0_22 e
example : tests check_1a591a385af0_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
