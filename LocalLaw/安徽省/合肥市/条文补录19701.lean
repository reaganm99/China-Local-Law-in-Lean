import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十八条（节选）　业主、物业使用人装饰装修房屋，物业服务企业应当在开工前书面告知施工时间、施工期限、垃圾堆放和清运要求以及施工安全禁止行为等事项。
分句前提与独立义务核查
-/
def check_acefd529c497_28 : Rule :=
  ⟨"业主、物业使用人装饰装修房屋", "物业服务企业", "", "在开工前书面告知施工时间、施工期限、垃圾堆放和清运要求以及施工安全禁止行为等事项", .duty⟩
theorem rule_acefd529c497_28 (e : Evidence) :
    review check_acefd529c497_28 e = outcome check_acefd529c497_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_acefd529c497_28.context = .yes ∧ e.party check_acefd529c497_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acefd529c497_28.action = .yes ∧ qualification check_acefd529c497_28 e = .yes :=
  review_iff check_acefd529c497_28 e
example : tests check_acefd529c497_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第十条（节选）　重点管理区域不得饲养禁养犬，禁养犬名录由市公安机关会同市农业农村部门确定，并向社会公布。
分句前提与独立禁止事项核查
-/
def check_0ed234e1bec3_10 : Rule :=
  ⟨"重点管理区域", "本分句依上下文确定的适用主体", "", "饲养禁养犬", .ban⟩
theorem rule_0ed234e1bec3_10 (e : Evidence) :
    review check_0ed234e1bec3_10 e = outcome check_0ed234e1bec3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ed234e1bec3_10.context = .yes ∧ e.party check_0ed234e1bec3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ed234e1bec3_10.action = .yes ∧ qualification check_0ed234e1bec3_10 e = .yes :=
  review_iff check_0ed234e1bec3_10 e
example : tests check_0ed234e1bec3_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十四条（节选）　为了满足安全、环保、无障碍标准等要求，对于增设必要的楼梯、电梯、公共走廊、无障碍设施、风道、外墙保温等附属设施以及景观休息设施等情形，其新增建筑量可以不计入规划容积率。
分句前提与独立选择许可核查
-/
def check_efbf6f3cbffc_34 : Rule :=
  ⟨"为了满足安全、环保、无障碍标准等要求，对于增设必要的楼梯、电梯、公共走廊、无障碍设施、风道、外墙保温等附属设施以及景观休息设施等情形，其新增建筑量", "本分句依上下文确定的适用主体", "", "不计入规划容积率", .choice⟩
theorem rule_efbf6f3cbffc_34 (e : Evidence) :
    review check_efbf6f3cbffc_34 e = outcome check_efbf6f3cbffc_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_efbf6f3cbffc_34.context = .yes ∧ e.party check_efbf6f3cbffc_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efbf6f3cbffc_34.action = .yes ∧ qualification check_efbf6f3cbffc_34 e = .yes :=
  review_iff check_efbf6f3cbffc_34 e
example : tests check_efbf6f3cbffc_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
