import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五十四条（节选）　市、区（市）人民政府及其有关部门应当对养老服务领域非法集资、诈骗等违法行为的有关情况进行监测和分析，加强风险提示。
适用语境与履行义务
-/
def check_bd1639866ec0_54 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门", "市、区（市）人民政府及其有关部门", "", "对养老服务领域非法集资、诈骗等违法行为的有关情况进行监测和分析，加强风险提示", .duty⟩
theorem rule_bd1639866ec0_54 (e : Evidence) :
    review check_bd1639866ec0_54 e = outcome check_bd1639866ec0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd1639866ec0_54.context = .yes ∧ e.party check_bd1639866ec0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd1639866ec0_54.action = .yes ∧ qualification check_bd1639866ec0_54 e = .yes :=
  review_iff check_bd1639866ec0_54 e
example : tests check_bd1639866ec0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十三条（节选）　海岸带整治修复应当重点安排沙滩修复养护、近岸构筑物清理与清淤疏浚整治、滨海湿地植被种植与恢复、海岸生态廊道建设等工程。
适用语境与履行义务
-/
def check_3b89890049c7_23 : Rule :=
  ⟨"海岸带整治修复", "海岸带整治修复", "", "重点安排沙滩修复养护、近岸构筑物清理与清淤疏浚整治、滨海湿地植被种植与恢复、海岸生态廊道建设等工程", .duty⟩
theorem rule_3b89890049c7_23 (e : Evidence) :
    review check_3b89890049c7_23 e = outcome check_3b89890049c7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b89890049c7_23.context = .yes ∧ e.party check_3b89890049c7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b89890049c7_23.action = .yes ∧ qualification check_3b89890049c7_23 e = .yes :=
  review_iff check_3b89890049c7_23 e
example : tests check_3b89890049c7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十三条（节选）　船舶必须配置并使用相应的防污设备和器材。
适用语境与履行义务
-/
def check_e4c982dcb40d_33 : Rule :=
  ⟨"船舶", "船舶", "", "配置并使用相应的防污设备和器材", .duty⟩
theorem rule_e4c982dcb40d_33 (e : Evidence) :
    review check_e4c982dcb40d_33 e = outcome check_e4c982dcb40d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c982dcb40d_33.context = .yes ∧ e.party check_e4c982dcb40d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c982dcb40d_33.action = .yes ∧ qualification check_e4c982dcb40d_33 e = .yes :=
  review_iff check_e4c982dcb40d_33 e
example : tests check_e4c982dcb40d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十三条（节选）　市、区（市）人民政府应当聚焦绿色低碳高质量发展，以科技创新为引领，改造提升传统产业，培育壮大新兴产业，布局建设未来产业，完善现代化产业体系。
适用语境与履行义务
-/
def check_fe5095ff7cc8_13 : Rule :=
  ⟨"市、区（市）人民政府", "市、区（市）人民政府", "", "聚焦绿色低碳高质量发展，以科技创新为引领，改造提升传统产业，培育壮大新兴产业，布局建设未来产业，完善现代化产业体系", .duty⟩
theorem rule_fe5095ff7cc8_13 (e : Evidence) :
    review check_fe5095ff7cc8_13 e = outcome check_fe5095ff7cc8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe5095ff7cc8_13.context = .yes ∧ e.party check_fe5095ff7cc8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe5095ff7cc8_13.action = .yes ∧ qualification check_fe5095ff7cc8_13 e = .yes :=
  review_iff check_fe5095ff7cc8_13 e
example : tests check_fe5095ff7cc8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
