import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十八条（节选）　自治州人民政府应当根据文物应急抢险等特殊需要落实专项经费。
明示主体的整句履行义务
-/
def check_af0ef165764b_18 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "根据文物应急抢险等特殊需要落实专项经费", .duty⟩
theorem rule_af0ef165764b_18 (e : Evidence) :
    review check_af0ef165764b_18 e = outcome check_af0ef165764b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_18.context = .yes ∧ e.party check_af0ef165764b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_18.action = .yes ∧ qualification check_af0ef165764b_18 e = .yes :=
  review_iff check_af0ef165764b_18 e
example : tests check_af0ef165764b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十四条（节选）　自治州、县（市）人民政府应急管理部门应当结合当地实际编制森林草原火灾应急预案，报本级人民政府批准，并报上一级人民政府应急管理部门备案。
明示主体的整句履行义务
-/
def check_16a9b8ecc40f_14 : Rule :=
  ⟨"自治州、县（市）人民政府应急管理部门", "自治州、县（市）人民政府应急管理部门", "", "结合当地实际编制森林草原火灾应急预案，报本级人民政府批准，并报上一级人民政府应急管理部门备案", .duty⟩
theorem rule_16a9b8ecc40f_14 (e : Evidence) :
    review check_16a9b8ecc40f_14 e = outcome check_16a9b8ecc40f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_14.context = .yes ∧ e.party check_16a9b8ecc40f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_14.action = .yes ∧ qualification check_16a9b8ecc40f_14 e = .yes :=
  review_iff check_16a9b8ecc40f_14 e
example : tests check_16a9b8ecc40f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十条（节选）　公安、林业和草原行政主管部门应当立即到达现场，开展火案线索排查等相关工作。
明示主体的整句履行义务
-/
def check_16a9b8ecc40f_30 : Rule :=
  ⟨"公安、林业和草原行政主管部门", "公安、林业和草原行政主管部门", "", "立即到达现场，开展火案线索排查等相关工作", .duty⟩
theorem rule_16a9b8ecc40f_30 (e : Evidence) :
    review check_16a9b8ecc40f_30 e = outcome check_16a9b8ecc40f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_30.context = .yes ∧ e.party check_16a9b8ecc40f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_30.action = .yes ∧ qualification check_16a9b8ecc40f_30 e = .yes :=
  review_iff check_16a9b8ecc40f_30 e
example : tests check_16a9b8ecc40f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十三条（节选）　本级人民政府应当根据调查报告，确定火灾责任单位和责任人，并依法处理。
明示主体的整句履行义务
-/
def check_16a9b8ecc40f_33 : Rule :=
  ⟨"本级人民政府", "本级人民政府", "", "根据调查报告，确定火灾责任单位和责任人，并依法处理", .duty⟩
theorem rule_16a9b8ecc40f_33 (e : Evidence) :
    review check_16a9b8ecc40f_33 e = outcome check_16a9b8ecc40f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_33.context = .yes ∧ e.party check_16a9b8ecc40f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_33.action = .yes ∧ qualification check_16a9b8ecc40f_33 e = .yes :=
  review_iff check_16a9b8ecc40f_33 e
example : tests check_16a9b8ecc40f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
