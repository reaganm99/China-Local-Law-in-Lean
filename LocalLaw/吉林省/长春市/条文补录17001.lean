import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十五条（节选）　市、县（市）区人民政府应当支持企业、高等学校、研究开发机构建设科技创新基地、科技基础设施和新型基础设施等。
同一主体整组行为的履行义务
-/
def check_61cff7ee9619_15 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区人民政府", "", "支持企业、高等学校、研究开发机构建设科技创新基地、科技基础设施和新型基础设施等", .duty⟩
theorem rule_61cff7ee9619_15 (e : Evidence) :
    review check_61cff7ee9619_15 e = outcome check_61cff7ee9619_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_61cff7ee9619_15.context = .yes ∧ e.party check_61cff7ee9619_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61cff7ee9619_15.action = .yes ∧ qualification check_61cff7ee9619_15 e = .yes :=
  review_iff check_61cff7ee9619_15 e
example : tests check_61cff7ee9619_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十三条（节选）　轨道交通建设单位、运营单位应当配套建设应急救援场所，配备相应的设施、设备，储备相应物资，建立与全市应急保障体系联动的机制。
同一主体整组行为的履行义务
-/
def check_2ed894ca30c5_43 : Rule :=
  ⟨"本条适用范围与共同条件", "轨道交通建设单位、运营单位", "", "配套建设应急救援场所，配备相应的设施、设备，储备相应物资，建立与全市应急保障体系联动的机制", .duty⟩
theorem rule_2ed894ca30c5_43 (e : Evidence) :
    review check_2ed894ca30c5_43 e = outcome check_2ed894ca30c5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_43.context = .yes ∧ e.party check_2ed894ca30c5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_43.action = .yes ∧ qualification check_2ed894ca30c5_43 e = .yes :=
  review_iff check_2ed894ca30c5_43 e
example : tests check_2ed894ca30c5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第三十七条（节选）　逾期不采取治理措施的，生态环境部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；
同一主体整组行为的选择办理
-/
def check_5c11ad1a5271_37 : Rule :=
  ⟨"逾期不采取治理措施的", "生态环境部门", "", "指定有治理能力的单位代为治理，所需费用由违法者承担", .choice⟩
theorem rule_5c11ad1a5271_37 (e : Evidence) :
    review check_5c11ad1a5271_37 e = outcome check_5c11ad1a5271_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c11ad1a5271_37.context = .yes ∧ e.party check_5c11ad1a5271_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c11ad1a5271_37.action = .yes ∧ qualification check_5c11ad1a5271_37 e = .yes :=
  review_iff check_5c11ad1a5271_37 e
example : tests check_5c11ad1a5271_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
