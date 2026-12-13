import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十六条（节选）　除抢险救灾等确有必要的情形外，志愿服务组织应当避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的志愿服务活动。
整句前提与履行义务
-/
def check_9a8640773da2_26 : Rule :=
  ⟨"除抢险救灾等确有必要的情形外", "志愿服务组织", "", "避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的志愿服务活动", .duty⟩
theorem rule_9a8640773da2_26 (e : Evidence) :
    review check_9a8640773da2_26 e = outcome check_9a8640773da2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a8640773da2_26.context = .yes ∧ e.party check_9a8640773da2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a8640773da2_26.action = .yes ∧ qualification check_9a8640773da2_26 e = .yes :=
  review_iff check_9a8640773da2_26 e
example : tests check_9a8640773da2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十条（节选）　大中城市的人民政府和有关组织、部门应当建立军、警、民治安联防体系，开展巡逻守卫、护厂护院、护路、维护秩序等治安防范工作，增强社会防范和控制体系。
整句前提与履行义务
-/
def check_ef23a25d815c_20 : Rule :=
  ⟨"大中城市的人民政府和有关组织、部门", "大中城市的人民政府和有关组织、部门", "", "建立军、警、民治安联防体系，开展巡逻守卫、护厂护院、护路、维护秩序等治安防范工作，增强社会防范和控制体系", .duty⟩
theorem rule_ef23a25d815c_20 (e : Evidence) :
    review check_ef23a25d815c_20 e = outcome check_ef23a25d815c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef23a25d815c_20.context = .yes ∧ e.party check_ef23a25d815c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef23a25d815c_20.action = .yes ∧ qualification check_ef23a25d815c_20 e = .yes :=
  review_iff check_ef23a25d815c_20 e
example : tests check_ef23a25d815c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
