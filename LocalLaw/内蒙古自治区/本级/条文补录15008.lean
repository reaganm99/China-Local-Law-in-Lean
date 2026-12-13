import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十七条（节选）　元上都文化遗产管理机构应当按照安全保护的应急预案，定期进行演练，确保游客、文物和环境的安全。
明示主体的整句履行义务
-/
def check_853764cc5acd_27 : Rule :=
  ⟨"元上都文化遗产管理机构", "元上都文化遗产管理机构", "", "按照安全保护的应急预案，定期进行演练，确保游客、文物和环境的安全", .duty⟩
theorem rule_853764cc5acd_27 (e : Evidence) :
    review check_853764cc5acd_27 e = outcome check_853764cc5acd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_853764cc5acd_27.context = .yes ∧ e.party check_853764cc5acd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_853764cc5acd_27.action = .yes ∧ qualification check_853764cc5acd_27 e = .yes :=
  review_iff check_853764cc5acd_27 e
example : tests check_853764cc5acd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第六十八条（节选）　旗县级以上人民政府有关部门、苏木乡镇人民政府、街道办事处和企业事业单位应当协助兵役机关做好兵役登记和预备役人员的管理工作。
明示主体的整句履行义务
-/
def check_18b607b76238_68 : Rule :=
  ⟨"旗县级以上人民政府有关部门、苏木乡镇人民政府、街道办事处和企业事业单位", "旗县级以上人民政府有关部门、苏木乡镇人民政府、街道办事处和企业事业单位", "", "协助兵役机关做好兵役登记和预备役人员的管理工作", .duty⟩
theorem rule_18b607b76238_68 (e : Evidence) :
    review check_18b607b76238_68 e = outcome check_18b607b76238_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_68.context = .yes ∧ e.party check_18b607b76238_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_68.action = .yes ∧ qualification check_18b607b76238_68 e = .yes :=
  review_iff check_18b607b76238_68 e
example : tests check_18b607b76238_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
