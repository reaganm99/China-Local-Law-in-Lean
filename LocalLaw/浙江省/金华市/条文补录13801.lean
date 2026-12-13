import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第三条（节选）　“后陈经验”传承发展应当坚持中国共产党的领导，坚持政府指导，坚持依法自治，坚持村民参与。
适用语境与履行义务
-/
def check_57f679e08763_3 : Rule :=
  ⟨"“后陈经验”传承发展", "“后陈经验”传承发展", "", "坚持中国共产党的领导，坚持政府指导，坚持依法自治，坚持村民参与", .duty⟩
theorem rule_57f679e08763_3 (e : Evidence) :
    review check_57f679e08763_3 e = outcome check_57f679e08763_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_57f679e08763_3.context = .yes ∧ e.party check_57f679e08763_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57f679e08763_3.action = .yes ∧ qualification check_57f679e08763_3 e = .yes :=
  review_iff check_57f679e08763_3 e
example : tests check_57f679e08763_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当推行家庭病床与居家养老相结合。
适用语境与履行义务
-/
def check_1c4d12b4644d_26 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "推行家庭病床与居家养老相结合", .duty⟩
theorem rule_1c4d12b4644d_26 (e : Evidence) :
    review check_1c4d12b4644d_26 e = outcome check_1c4d12b4644d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c4d12b4644d_26.context = .yes ∧ e.party check_1c4d12b4644d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c4d12b4644d_26.action = .yes ∧ qualification check_1c4d12b4644d_26 e = .yes :=
  review_iff check_1c4d12b4644d_26 e
example : tests check_1c4d12b4644d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十七条（节选）　物业交付使用十五日前，建设单位应当在县级物业主管部门和居（村）委员会的监督指导下，邀请业主代表参加，与选聘的物业服务人完成物业共用部位、共用设施设备的承接查验，确认现场查验结果，签订物业承接查验协议。
适用语境与履行义务
-/
def check_9d30557dfcb1_27 : Rule :=
  ⟨"物业交付使用十五日前", "建设单位", "", "在县级物业主管部门和居（村）委员会的监督指导下，邀请业主代表参加，与选聘的物业服务人完成物业共用部位、共用设施设备的承接查验，确认现场查验结果，签订物业承接查验协议", .duty⟩
theorem rule_9d30557dfcb1_27 (e : Evidence) :
    review check_9d30557dfcb1_27 e = outcome check_9d30557dfcb1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d30557dfcb1_27.context = .yes ∧ e.party check_9d30557dfcb1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d30557dfcb1_27.action = .yes ∧ qualification check_9d30557dfcb1_27 e = .yes :=
  review_iff check_9d30557dfcb1_27 e
example : tests check_9d30557dfcb1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
