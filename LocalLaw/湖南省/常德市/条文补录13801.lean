import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第七条（节选）　利用共用部位、共用设施设备进行经营所得收益应当单独列账，存入银行专用账户。
适用语境与履行义务
-/
def check_205aa8142ac2_7 : Rule :=
  ⟨"利用共用部位、共用设施设备进行经营所得收益", "利用共用部位、共用设施设备进行经营所得收益", "", "单独列账，存入银行专用账户", .duty⟩
theorem rule_205aa8142ac2_7 (e : Evidence) :
    review check_205aa8142ac2_7 e = outcome check_205aa8142ac2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_205aa8142ac2_7.context = .yes ∧ e.party check_205aa8142ac2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_205aa8142ac2_7.action = .yes ∧ qualification check_205aa8142ac2_7 e = .yes :=
  review_iff check_205aa8142ac2_7 e
example : tests check_205aa8142ac2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第十四条（节选）　市、县（市、区）人民政府应当发展城市公共交通，优化公交线路，增加客流高峰期公交车辆的投放量，完善自行车和步行交通系统，方便公众选择绿色出行方式。
适用语境与履行义务
-/
def check_cb3c27fdc79d_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "发展城市公共交通，优化公交线路，增加客流高峰期公交车辆的投放量，完善自行车和步行交通系统，方便公众选择绿色出行方式", .duty⟩
theorem rule_cb3c27fdc79d_14 (e : Evidence) :
    review check_cb3c27fdc79d_14 e = outcome check_cb3c27fdc79d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb3c27fdc79d_14.context = .yes ∧ e.party check_cb3c27fdc79d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb3c27fdc79d_14.action = .yes ∧ qualification check_cb3c27fdc79d_14 e = .yes :=
  review_iff check_cb3c27fdc79d_14 e
example : tests check_cb3c27fdc79d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
