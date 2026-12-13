import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第五条（节选）　市、县级人民政府及有关部门应当支持城市公共汽车客运的优先发展，在国土空间规划、用地供给、设施建设、道路通行、交通管理、安全防范、资金安排、财政补贴、税收优惠和用水用电用气等方面优先给予保障。
同一主体整组行为的履行义务
-/
def check_ff77a28c0f33_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级人民政府及有关部门", "", "支持城市公共汽车客运的优先发展，在国土空间规划、用地供给、设施建设、道路通行、交通管理、安全防范、资金安排、财政补贴、税收优惠和用水用电用气等方面优先给予保障", .duty⟩
theorem rule_ff77a28c0f33_5 (e : Evidence) :
    review check_ff77a28c0f33_5 e = outcome check_ff77a28c0f33_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff77a28c0f33_5.context = .yes ∧ e.party check_ff77a28c0f33_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff77a28c0f33_5.action = .yes ∧ qualification check_ff77a28c0f33_5 e = .yes :=
  review_iff check_ff77a28c0f33_5 e
example : tests check_ff77a28c0f33_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第二十八条（节选）　逾期仍不治理的，县级以上人民政府水行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
同一主体整组行为的选择办理
-/
def check_77b68d9072af_28 : Rule :=
  ⟨"逾期仍不治理的", "县级以上人民政府水行政主管部门", "", "指定有治理能力的单位代为治理，所需费用由违法行为人承担", .choice⟩
theorem rule_77b68d9072af_28 (e : Evidence) :
    review check_77b68d9072af_28 e = outcome check_77b68d9072af_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_77b68d9072af_28.context = .yes ∧ e.party check_77b68d9072af_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77b68d9072af_28.action = .yes ∧ qualification check_77b68d9072af_28 e = .yes :=
  review_iff check_77b68d9072af_28 e
example : tests check_77b68d9072af_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十条（节选）　教育及相关部门、学校应当加强对中小学生和未成年人的见义勇为宣传教育和安全防范教育，以避免其进行与自身能力不相符的见义勇为。
同一主体整组行为的履行义务
-/
def check_4c1e339b97ca_30 : Rule :=
  ⟨"本条适用范围与共同条件", "教育及相关部门、学校", "", "加强对中小学生和未成年人的见义勇为宣传教育和安全防范教育，以避免其进行与自身能力不相符的见义勇为", .duty⟩
theorem rule_4c1e339b97ca_30 (e : Evidence) :
    review check_4c1e339b97ca_30 e = outcome check_4c1e339b97ca_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c1e339b97ca_30.context = .yes ∧ e.party check_4c1e339b97ca_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c1e339b97ca_30.action = .yes ∧ qualification check_4c1e339b97ca_30 e = .yes :=
  review_iff check_4c1e339b97ca_30 e
example : tests check_4c1e339b97ca_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
