import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十二条（节选）　新村聚居点公共场地的用途、使用方式、收费事项和标准等应当经居民共同讨论决定或者居民管理公约约定。
适用语境与履行义务
-/
def check_4242d7f52e37_22 : Rule :=
  ⟨"新村聚居点公共场地的用途、使用方式、收费事项和标准等", "新村聚居点公共场地的用途、使用方式、收费事项和标准等", "", "经居民共同讨论决定或者居民管理公约约定", .duty⟩
theorem rule_4242d7f52e37_22 (e : Evidence) :
    review check_4242d7f52e37_22 e = outcome check_4242d7f52e37_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4242d7f52e37_22.context = .yes ∧ e.party check_4242d7f52e37_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4242d7f52e37_22.action = .yes ∧ qualification check_4242d7f52e37_22 e = .yes :=
  review_iff check_4242d7f52e37_22 e
example : tests check_4242d7f52e37_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第八条（节选）　基地内农业生产主体有权按照绿色（有机）农产品生产标准自主开展农业生产经营活动。
适用语境与行使权利
-/
def check_93b4615cd526_8 : Rule :=
  ⟨"基地内农业生产主体", "基地内农业生产主体", "", "按照绿色（有机）农产品生产标准自主开展农业生产经营活动", .right⟩
theorem rule_93b4615cd526_8 (e : Evidence) :
    review check_93b4615cd526_8 e = outcome check_93b4615cd526_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b4615cd526_8.context = .yes ∧ e.party check_93b4615cd526_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b4615cd526_8.action = .yes ∧ qualification check_93b4615cd526_8 e = .yes :=
  review_iff check_93b4615cd526_8 e
example : tests check_93b4615cd526_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十一条（节选）　县（区）人民政府应当采取措施，支持基地内农业固体废物回收以及资源化利用或者无害化处理。
适用语境与履行义务
-/
def check_93b4615cd526_11 : Rule :=
  ⟨"县（区）人民政府", "县（区）人民政府", "", "采取措施，支持基地内农业固体废物回收以及资源化利用或者无害化处理", .duty⟩
theorem rule_93b4615cd526_11 (e : Evidence) :
    review check_93b4615cd526_11 e = outcome check_93b4615cd526_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b4615cd526_11.context = .yes ∧ e.party check_93b4615cd526_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b4615cd526_11.action = .yes ∧ qualification check_93b4615cd526_11 e = .yes :=
  review_iff check_93b4615cd526_11 e
example : tests check_93b4615cd526_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
