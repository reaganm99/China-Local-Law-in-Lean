import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十五条（节选）　市、县（区）人民政府以及相关主管部门应当建立不文明行为举报、投诉、查处制度，向社会公布举报、投诉的方式和途径，及时受理、查处不文明行为。
适用语境与履行义务
-/
def check_7e072be06668_25 : Rule :=
  ⟨"市、县（区）人民政府以及相关主管部门", "市、县（区）人民政府以及相关主管部门", "", "建立不文明行为举报、投诉、查处制度，向社会公布举报、投诉的方式和途径，及时受理、查处不文明行为", .duty⟩
theorem rule_7e072be06668_25 (e : Evidence) :
    review check_7e072be06668_25 e = outcome check_7e072be06668_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e072be06668_25.context = .yes ∧ e.party check_7e072be06668_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e072be06668_25.action = .yes ∧ qualification check_7e072be06668_25 e = .yes :=
  review_iff check_7e072be06668_25 e
example : tests check_7e072be06668_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十三条（节选）　县级以上自然资源主管部门在履行矿山地质环境保护的监督检查职责时，有权对矿山地质环境与土地复垦方案确立的治理恢复措施落实情况和砂石料矿山地质环境监测情况进行现场检查，对违反本条例的行为依法查处。
适用语境与行使权利
-/
def check_ad216f7c397d_33 : Rule :=
  ⟨"县级以上自然资源主管部门在履行矿山地质环境保护的监督检查职责时", "县级以上自然资源主管部门在履行矿山地质环境保护的监督检查职责时", "", "对矿山地质环境与土地复垦方案确立的治理恢复措施落实情况和砂石料矿山地质环境监测情况进行现场检查，对违反本条例的行为依法查处", .right⟩
theorem rule_ad216f7c397d_33 (e : Evidence) :
    review check_ad216f7c397d_33 e = outcome check_ad216f7c397d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad216f7c397d_33.context = .yes ∧ e.party check_ad216f7c397d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad216f7c397d_33.action = .yes ∧ qualification check_ad216f7c397d_33 e = .yes :=
  review_iff check_ad216f7c397d_33 e
example : tests check_ad216f7c397d_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十条（节选）　市、雅鲁藏布江流域县（区）人民政府应当因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理。
适用语境与履行义务
-/
def check_c45053ce1cc2_30 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", "市、雅鲁藏布江流域县（区）人民政府", "", "因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理", .duty⟩
theorem rule_c45053ce1cc2_30 (e : Evidence) :
    review check_c45053ce1cc2_30 e = outcome check_c45053ce1cc2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c45053ce1cc2_30.context = .yes ∧ e.party check_c45053ce1cc2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c45053ce1cc2_30.action = .yes ∧ qualification check_c45053ce1cc2_30 e = .yes :=
  review_iff check_c45053ce1cc2_30 e
example : tests check_c45053ce1cc2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
