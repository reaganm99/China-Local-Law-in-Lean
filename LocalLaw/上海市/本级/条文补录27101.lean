import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十二条（节选）　护理站等医疗机构可以为有医疗护理需要的居家老年人，提供常见病、慢性病治疗护理等基本临床护理服务。
整句前提与选择办理
-/
def check_47edc0560861_22 : Rule :=
  ⟨"护理站等医疗机构", "护理站等医疗机构", "", "为有医疗护理需要的居家老年人，提供常见病、慢性病治疗护理等基本临床护理服务", .choice⟩
theorem rule_47edc0560861_22 (e : Evidence) :
    review check_47edc0560861_22 e = outcome check_47edc0560861_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_47edc0560861_22.context = .yes ∧ e.party check_47edc0560861_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47edc0560861_22.action = .yes ∧ qualification check_47edc0560861_22 e = .yes :=
  review_iff check_47edc0560861_22 e
example : tests check_47edc0560861_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十二条（节选）　生态环境、规划资源、农业农村、住房城乡建设管理、绿化市容、水务等部门应当及时将前款规定的信息上传土壤污染防治综合监管平台，并进行动态更新。
整句前提与履行义务
-/
def check_8b94bdea824c_42 : Rule :=
  ⟨"生态环境、规划资源、农业农村、住房城乡建设管理、绿化市容、水务等部门", "生态环境、规划资源、农业农村、住房城乡建设管理、绿化市容、水务等部门", "及时", "将前款规定的信息上传土壤污染防治综合监管平台，并进行动态更新", .duty⟩
theorem rule_8b94bdea824c_42 (e : Evidence) :
    review check_8b94bdea824c_42 e = outcome check_8b94bdea824c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b94bdea824c_42.context = .yes ∧ e.party check_8b94bdea824c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b94bdea824c_42.action = .yes ∧ qualification check_8b94bdea824c_42 e = .yes :=
  review_iff check_8b94bdea824c_42 e
example : tests check_8b94bdea824c_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十二条（节选）　不听劝阻，坚持携带危险物品进站的，轨道交通企业应当立即按照规定采取安全措施，并及时报告公安部门依法处理。
整句前提与履行义务
-/
def check_a0188ff8101d_32 : Rule :=
  ⟨"不听劝阻，坚持携带危险物品进站的", "轨道交通企业", "立即", "按照规定采取安全措施，并及时报告公安部门依法处理", .duty⟩
theorem rule_a0188ff8101d_32 (e : Evidence) :
    review check_a0188ff8101d_32 e = outcome check_a0188ff8101d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0188ff8101d_32.context = .yes ∧ e.party check_a0188ff8101d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0188ff8101d_32.action = .yes ∧ qualification check_a0188ff8101d_32 e = .yes :=
  review_iff check_a0188ff8101d_32 e
example : tests check_a0188ff8101d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
