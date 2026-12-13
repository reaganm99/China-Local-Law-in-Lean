import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十一条（节选）　各级各类档案馆（室）对从事档案工作接触有毒有害物质的工作人员，应当采取措施，保障其身体健康。
同一主体整组行为的履行义务
-/
def check_2baa97a9bbce_11 : Rule :=
  ⟨"本条适用范围与共同条件", "各级各类档案馆（室）对从事档案工作接触有毒有害物质的工作人员", "", "采取措施，保障其身体健康", .duty⟩
theorem rule_2baa97a9bbce_11 (e : Evidence) :
    review check_2baa97a9bbce_11 e = outcome check_2baa97a9bbce_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2baa97a9bbce_11.context = .yes ∧ e.party check_2baa97a9bbce_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2baa97a9bbce_11.action = .yes ∧ qualification check_2baa97a9bbce_11 e = .yes :=
  review_iff check_2baa97a9bbce_11 e
example : tests check_2baa97a9bbce_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十二条（节选）　民航管理机构、航空运输企业及其他驻场单位应当配备应急救援设备和器材，加强管理，保证应急救援设备和器材的正常运转和使用。
同一主体整组行为的履行义务
-/
def check_655d09f74285_22 : Rule :=
  ⟨"本条适用范围与共同条件", "民航管理机构、航空运输企业及其他驻场单位", "", "配备应急救援设备和器材，加强管理，保证应急救援设备和器材的正常运转和使用", .duty⟩
theorem rule_655d09f74285_22 (e : Evidence) :
    review check_655d09f74285_22 e = outcome check_655d09f74285_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_655d09f74285_22.context = .yes ∧ e.party check_655d09f74285_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655d09f74285_22.action = .yes ∧ qualification check_655d09f74285_22 e = .yes :=
  review_iff check_655d09f74285_22 e
example : tests check_655d09f74285_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
