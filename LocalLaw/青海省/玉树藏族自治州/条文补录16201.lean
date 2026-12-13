import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十一条（节选）　县（市）人民政府住房和城乡建设主管部门会同传统村落所在地的乡（镇）人民政府，对传统村落保护范围内现有不符合传统村落保护发展规划要求，严重影响传统村落整体格局、历史风貌的建筑物、构筑物，依法采取补偿、置换等方式予以改造或者拆除。
分句明示机构与承办事项
-/
def check_2523b0ec3d4b_31 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "会同传统村落所在地的乡（镇）人民政府，对传统村落保护范围内现有不符合传统村落保护发展规划要求，严重影响传统村落整体格局、历史风貌的建筑物、构筑物，依法采取补偿、置换等方式予以改造或者拆除", .responsible⟩
theorem rule_2523b0ec3d4b_31 (e : Evidence) :
    review check_2523b0ec3d4b_31 e = finding check_2523b0ec3d4b_31.role true ↔ e.sameCase = true ∧
    e.identity check_2523b0ec3d4b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2523b0ec3d4b_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2523b0ec3d4b_31.office check_2523b0ec3d4b_31.remit = .yes :=
  seen_iff check_2523b0ec3d4b_31 e
example : tests check_2523b0ec3d4b_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十六条（节选）　州、县（市）人民政府野生动物保护主管部门根据野生动物及其栖息地调查、监测和评估情况，对个别种群数量明显超过环境容量并对生产生活造成严重危害的物种，依照国家有关规定，分级分类开展种群调控。
分句明示机构与承办事项
-/
def check_c31caf11170d_16 : Rule :=
  ⟨"州、县（市）人民政府野生动物保护主管部门", "根据野生动物及其栖息地调查、监测和评估情况，对个别种群数量明显超过环境容量并对生产生活造成严重危害的物种，依照国家有关规定，分级分类开展种群调控", .responsible⟩
theorem rule_c31caf11170d_16 (e : Evidence) :
    review check_c31caf11170d_16 e = finding check_c31caf11170d_16.role true ↔ e.sameCase = true ∧
    e.identity check_c31caf11170d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c31caf11170d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c31caf11170d_16.office check_c31caf11170d_16.remit = .yes :=
  seen_iff check_c31caf11170d_16 e
example : tests check_c31caf11170d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
