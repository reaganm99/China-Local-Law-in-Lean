import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十五条（节选）　县（市）城市管理行政执法部门应当与公安、农业农村等部门实行养犬管理信息共享，并逐步实现犬只免疫和登记在同一场所办理。
同一主体整组行为的履行义务
-/
def check_bac08cd5f46c_15 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市）城市管理行政执法部门", "", "与公安、农业农村等部门实行养犬管理信息共享，并逐步实现犬只免疫和登记在同一场所办理", .duty⟩
theorem rule_bac08cd5f46c_15 (e : Evidence) :
    review check_bac08cd5f46c_15 e = outcome check_bac08cd5f46c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_15.context = .yes ∧ e.party check_bac08cd5f46c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_15.action = .yes ∧ qualification check_bac08cd5f46c_15 e = .yes :=
  review_iff check_bac08cd5f46c_15 e
example : tests check_bac08cd5f46c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十六条（节选）　州、县（市）人民政府应当根据本行政区域特点和需要，制定综合性应急救援队伍建设方案，建立应急队伍，细化队伍职责，配备必要的物资装备，加强队伍演练，提高队伍综合应急能力。
同一主体整组行为的履行义务
-/
def check_485532ed9ccc_36 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府", "", "根据本行政区域特点和需要，制定综合性应急救援队伍建设方案，建立应急队伍，细化队伍职责，配备必要的物资装备，加强队伍演练，提高队伍综合应急能力", .duty⟩
theorem rule_485532ed9ccc_36 (e : Evidence) :
    review check_485532ed9ccc_36 e = outcome check_485532ed9ccc_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_36.context = .yes ∧ e.party check_485532ed9ccc_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_36.action = .yes ∧ qualification check_485532ed9ccc_36 e = .yes :=
  review_iff check_485532ed9ccc_36 e
example : tests check_485532ed9ccc_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
