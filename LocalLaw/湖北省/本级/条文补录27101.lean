import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十条（节选）　幼儿园、学校等教育机构应当将反家庭暴力教育纳入法治教育、安全教育的重要内容，提高儿童、学生的反家庭暴力意识和自我保护能力，并通过家校共建活动，向其父母或者其他监护人普及反家庭暴力法律和家庭教育知识。
整句前提与履行义务
-/
def check_6a402c77fa88_10 : Rule :=
  ⟨"幼儿园、学校等教育机构", "幼儿园、学校等教育机构", "", "将反家庭暴力教育纳入法治教育、安全教育的重要内容，提高儿童、学生的反家庭暴力意识和自我保护能力，并通过家校共建活动，向其父母或者其他监护人普及反家庭暴力法律和家庭教育知识", .duty⟩
theorem rule_6a402c77fa88_10 (e : Evidence) :
    review check_6a402c77fa88_10 e = outcome check_6a402c77fa88_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_10.context = .yes ∧ e.party check_6a402c77fa88_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_10.action = .yes ∧ qualification check_6a402c77fa88_10 e = .yes :=
  review_iff check_6a402c77fa88_10 e
example : tests check_6a402c77fa88_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十六条（节选）　用人单位应当将反家庭暴力纳入员工行为规范，及时做好本单位人员家庭矛盾的调解、化解工作；
整句前提与履行义务
-/
def check_6a402c77fa88_16 : Rule :=
  ⟨"用人单位", "用人单位", "", "将反家庭暴力纳入员工行为规范，及时做好本单位人员家庭矛盾的调解、化解工作", .duty⟩
theorem rule_6a402c77fa88_16 (e : Evidence) :
    review check_6a402c77fa88_16 e = outcome check_6a402c77fa88_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_16.context = .yes ∧ e.party check_6a402c77fa88_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_16.action = .yes ∧ qualification check_6a402c77fa88_16 e = .yes :=
  review_iff check_6a402c77fa88_16 e
example : tests check_6a402c77fa88_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十七条（节选）　农场、林场、养殖场、监狱、劳教场所、驻鄂部队所属单位的查灭钉螺工作以及航运、铁道、公路等用地范围内的查灭钉螺工作，根据属地管理原则，按照所在地卫生主管部门的统一部署和要求，由其经营管理者承担完成，上述单位的上级主管部门应当督促其经营管理者认真履行血防义务。
整句前提与履行义务
-/
def check_3a961b5359b9_17 : Rule :=
  ⟨"农场、林场、养殖场、监狱、劳教场所、驻鄂部队所属单位的查灭钉螺工作以及航运、铁道、公路等用地范围内的查灭钉螺工作，根据属地管理原则，按照所在地卫生主管部门的统一部署和要求，由其经营管理者承担完成", "上述单位的上级主管部门", "", "督促其经营管理者认真履行血防义务", .duty⟩
theorem rule_3a961b5359b9_17 (e : Evidence) :
    review check_3a961b5359b9_17 e = outcome check_3a961b5359b9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a961b5359b9_17.context = .yes ∧ e.party check_3a961b5359b9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a961b5359b9_17.action = .yes ∧ qualification check_3a961b5359b9_17 e = .yes :=
  review_iff check_3a961b5359b9_17 e
example : tests check_3a961b5359b9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
