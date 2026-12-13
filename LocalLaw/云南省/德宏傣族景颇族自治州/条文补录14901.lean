import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十四条（节选）　乡村医疗卫生机构和医疗废物集中处置单位应当按照规定分类收集、贮存、运送、处理医疗废物。
明示主体的整句履行义务
-/
def check_15fd050bfd24_14 : Rule :=
  ⟨"乡村医疗卫生机构和医疗废物集中处置单位", "乡村医疗卫生机构和医疗废物集中处置单位", "", "按照规定分类收集、贮存、运送、处理医疗废物", .duty⟩
theorem rule_15fd050bfd24_14 (e : Evidence) :
    review check_15fd050bfd24_14 e = outcome check_15fd050bfd24_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_15fd050bfd24_14.context = .yes ∧ e.party check_15fd050bfd24_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15fd050bfd24_14.action = .yes ∧ qualification check_15fd050bfd24_14 e = .yes :=
  review_iff check_15fd050bfd24_14 e
example : tests check_15fd050bfd24_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当建立平时和应急城乡网格化服务管理转换机制。
明示主体的整句履行义务
-/
def check_689f1197be44_27 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立平时和应急城乡网格化服务管理转换机制", .duty⟩
theorem rule_689f1197be44_27 (e : Evidence) :
    review check_689f1197be44_27 e = outcome check_689f1197be44_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_27.context = .yes ∧ e.party check_689f1197be44_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_27.action = .yes ∧ qualification check_689f1197be44_27 e = .yes :=
  review_iff check_689f1197be44_27 e
example : tests check_689f1197be44_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十九条（节选）　自治州各级人民政府和有关部门应当健全基层应急管理组织体系，细化、完善应急预案，做好风险排查、预警发布、先期处置等工作，建立统一指挥的应急管理队伍，定期组织开展基层应急综合演练，储备应急物资，提升基层事故灾害早期应急处置能力。
明示主体的整句履行义务
-/
def check_cbceb2a9c5d9_29 : Rule :=
  ⟨"自治州各级人民政府和有关部门", "自治州各级人民政府和有关部门", "", "健全基层应急管理组织体系，细化、完善应急预案，做好风险排查、预警发布、先期处置等工作，建立统一指挥的应急管理队伍，定期组织开展基层应急综合演练，储备应急物资，提升基层事故灾害早期应急处置能力", .duty⟩
theorem rule_cbceb2a9c5d9_29 (e : Evidence) :
    review check_cbceb2a9c5d9_29 e = outcome check_cbceb2a9c5d9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbceb2a9c5d9_29.context = .yes ∧ e.party check_cbceb2a9c5d9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbceb2a9c5d9_29.action = .yes ∧ qualification check_cbceb2a9c5d9_29 e = .yes :=
  review_iff check_cbceb2a9c5d9_29 e
example : tests check_cbceb2a9c5d9_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
