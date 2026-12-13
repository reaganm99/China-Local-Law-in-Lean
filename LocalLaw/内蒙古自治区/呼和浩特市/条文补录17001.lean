import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十四条（节选）　市、有关旗县区人民政府应当建立龙头企业引领、配套协同发展的机制，支持生物制造企业智能化改造、数字化升级，推动人工智能技术与生物制造产业深度融合。
同一主体整组行为的履行义务
-/
def check_e636eba15350_14 : Rule :=
  ⟨"本条适用范围与共同条件", "市、有关旗县区人民政府", "", "建立龙头企业引领、配套协同发展的机制，支持生物制造企业智能化改造、数字化升级，推动人工智能技术与生物制造产业深度融合", .duty⟩
theorem rule_e636eba15350_14 (e : Evidence) :
    review check_e636eba15350_14 e = outcome check_e636eba15350_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e636eba15350_14.context = .yes ∧ e.party check_e636eba15350_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e636eba15350_14.action = .yes ∧ qualification check_e636eba15350_14 e = .yes :=
  review_iff check_e636eba15350_14 e
example : tests check_e636eba15350_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十六条（节选）　生物制造企业应当对生产过程中产生的废水、废气、固体废物等进行无害化处理。
同一主体整组行为的履行义务
-/
def check_e636eba15350_16 : Rule :=
  ⟨"本条适用范围与共同条件", "生物制造企业", "", "对生产过程中产生的废水、废气、固体废物等进行无害化处理", .duty⟩
theorem rule_e636eba15350_16 (e : Evidence) :
    review check_e636eba15350_16 e = outcome check_e636eba15350_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e636eba15350_16.context = .yes ∧ e.party check_e636eba15350_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e636eba15350_16.action = .yes ∧ qualification check_e636eba15350_16 e = .yes :=
  review_iff check_e636eba15350_16 e
example : tests check_e636eba15350_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十八条（节选）　市、有关旗县区人民政府及其发展改革、住房城乡建设、水务等部门应当保障生物制造企业水、电、气、暖等能源供应，降低企业用能成本。
同一主体整组行为的履行义务
-/
def check_e636eba15350_18 : Rule :=
  ⟨"本条适用范围与共同条件", "市、有关旗县区人民政府及其发展改革、住房城乡建设、水务等部门", "", "保障生物制造企业水、电、气、暖等能源供应，降低企业用能成本", .duty⟩
theorem rule_e636eba15350_18 (e : Evidence) :
    review check_e636eba15350_18 e = outcome check_e636eba15350_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e636eba15350_18.context = .yes ∧ e.party check_e636eba15350_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e636eba15350_18.action = .yes ∧ qualification check_e636eba15350_18 e = .yes :=
  review_iff check_e636eba15350_18 e
example : tests check_e636eba15350_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十条（节选）　市、有关旗县区人民政府及其农牧等部门应当推动提升玉米、马铃薯等原料作物单产水平，稳定种植面积，提高秸秆等低值生物质、一碳化合物等非粮原料供给保障和高效利用能力，加强道地药材种植基地建设，保障生物制造产业原料供应。
同一主体整组行为的履行义务
-/
def check_e636eba15350_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市、有关旗县区人民政府及其农牧等部门", "", "推动提升玉米、马铃薯等原料作物单产水平，稳定种植面积，提高秸秆等低值生物质、一碳化合物等非粮原料供给保障和高效利用能力，加强道地药材种植基地建设，保障生物制造产业原料供应", .duty⟩
theorem rule_e636eba15350_20 (e : Evidence) :
    review check_e636eba15350_20 e = outcome check_e636eba15350_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e636eba15350_20.context = .yes ∧ e.party check_e636eba15350_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e636eba15350_20.action = .yes ∧ qualification check_e636eba15350_20 e = .yes :=
  review_iff check_e636eba15350_20 e
example : tests check_e636eba15350_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
