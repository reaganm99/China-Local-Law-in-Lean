import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二十四条（节选）　动物卫生监督机构应当将犬只伤人情况和检验情况报送公安部门，
首项明确行为的履行义务
-/
def check_4695495632b4_24 : Rule :=
  ⟨"本条适用范围与共同条件", "动物卫生监督机构", "", "将犬只伤人情况和检验情况报送公安部门", .duty⟩
theorem rule_4695495632b4_24 (e : Evidence) :
    review check_4695495632b4_24 e = outcome check_4695495632b4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4695495632b4_24.context = .yes ∧ e.party check_4695495632b4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4695495632b4_24.action = .yes ∧ qualification check_4695495632b4_24 e = .yes :=
  review_iff check_4695495632b4_24 e
example : tests check_4695495632b4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十一条（节选）　学校应当成立消防安全组织机构，
首项明确行为的履行义务
-/
def check_a968ed3179a0_31 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "成立消防安全组织机构", .duty⟩
theorem rule_a968ed3179a0_31 (e : Evidence) :
    review check_a968ed3179a0_31 e = outcome check_a968ed3179a0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a968ed3179a0_31.context = .yes ∧ e.party check_a968ed3179a0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a968ed3179a0_31.action = .yes ∧ qualification check_a968ed3179a0_31 e = .yes :=
  review_iff check_a968ed3179a0_31 e
example : tests check_a968ed3179a0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十条（节选）　居民饲养犬、猫等动物的，应当遵守有关管理规定，
首项明确行为的履行义务
-/
def check_6106e8ddad70_20 : Rule :=
  ⟨"居民饲养犬、猫等动物的，", "本分句依上下文确定的适用主体", "", "遵守有关管理规定", .duty⟩
theorem rule_6106e8ddad70_20 (e : Evidence) :
    review check_6106e8ddad70_20 e = outcome check_6106e8ddad70_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6106e8ddad70_20.context = .yes ∧ e.party check_6106e8ddad70_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6106e8ddad70_20.action = .yes ∧ qualification check_6106e8ddad70_20 e = .yes :=
  review_iff check_6106e8ddad70_20 e
example : tests check_6106e8ddad70_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
