import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十二条（节选）　依照本条例，责令停产停业、吊销许可证或者执照、处以二万元以上罚款的，当事人有要求举行听证的权利。
明文权利的行使记录
-/
def check_e3da6f85d14c_32 : Rule :=
  ⟨"依照本条例，责令停产停业、吊销许可证或者执照、处以二万元以上罚款的", "当事人", "", "要求举行听证", .right⟩
theorem rule_e3da6f85d14c_32 (e : Evidence) :
    review check_e3da6f85d14c_32 e = outcome check_e3da6f85d14c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3da6f85d14c_32.context = .yes ∧ e.party check_e3da6f85d14c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3da6f85d14c_32.action = .yes ∧ qualification check_e3da6f85d14c_32 e = .yes :=
  review_iff check_e3da6f85d14c_32 e
example : tests check_e3da6f85d14c_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第七条（节选）　单位、组织和个人有依法使用和爱护市政公用设施的权利和义务，
明文权利的行使记录
-/
def check_791e915abcf8_7 : Rule :=
  ⟨"本条适用范围与共同条件", "单位、组织和个人", "", "依法使用和爱护市政公用设施", .right⟩
theorem rule_791e915abcf8_7 (e : Evidence) :
    review check_791e915abcf8_7 e = outcome check_791e915abcf8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_791e915abcf8_7.context = .yes ∧ e.party check_791e915abcf8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_791e915abcf8_7.action = .yes ∧ qualification check_791e915abcf8_7 e = .yes :=
  review_iff check_791e915abcf8_7 e
example : tests check_791e915abcf8_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十条（节选）　任何组织和个人都有依法保护延安革命旧址的义务，
明文义务的履行记录
-/
def check_d3a5f625d69f_10 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "依法保护延安革命旧址", .duty⟩
theorem rule_d3a5f625d69f_10 (e : Evidence) :
    review check_d3a5f625d69f_10 e = outcome check_d3a5f625d69f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3a5f625d69f_10.context = .yes ∧ e.party check_d3a5f625d69f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3a5f625d69f_10.action = .yes ∧ qualification check_d3a5f625d69f_10 e = .yes :=
  review_iff check_d3a5f625d69f_10 e
example : tests check_d3a5f625d69f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四十七条（节选）　依照本条例规定，对个人作出五千元以上、对单位作出三万元以上罚款处罚决定的，当事人有要求举行听证的权利。
明文权利的行使记录
-/
def check_47c4715ba7f8_47 : Rule :=
  ⟨"依照本条例规定，对个人作出五千元以上、对单位作出三万元以上罚款处罚决定的", "当事人", "", "要求举行听证", .right⟩
theorem rule_47c4715ba7f8_47 (e : Evidence) :
    review check_47c4715ba7f8_47 e = outcome check_47c4715ba7f8_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c4715ba7f8_47.context = .yes ∧ e.party check_47c4715ba7f8_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c4715ba7f8_47.action = .yes ∧ qualification check_47c4715ba7f8_47 e = .yes :=
  review_iff check_47c4715ba7f8_47 e
example : tests check_47c4715ba7f8_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十三条（节选）　消费者享有依法成立维护自身合法权益的社会组织的权利。
明文权利的行使记录
-/
def check_79513a30ca8f_13 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "依法成立维护自身合法权益的社会组织", .right⟩
theorem rule_79513a30ca8f_13 (e : Evidence) :
    review check_79513a30ca8f_13 e = outcome check_79513a30ca8f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_13.context = .yes ∧ e.party check_79513a30ca8f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_13.action = .yes ∧ qualification check_79513a30ca8f_13 e = .yes :=
  review_iff check_79513a30ca8f_13 e
example : tests check_79513a30ca8f_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十五条（节选）　消费者在购买、使用商品和接受服务时，享有个人信息依法得到保护的权利。
明文权利的行使记录
-/
def check_79513a30ca8f_15 : Rule :=
  ⟨"消费者在购买、使用商品和接受服务时，", "本分句依上下文确定的适用主体", "", "个人信息依法得到保护", .right⟩
theorem rule_79513a30ca8f_15 (e : Evidence) :
    review check_79513a30ca8f_15 e = outcome check_79513a30ca8f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_15.context = .yes ∧ e.party check_79513a30ca8f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_15.action = .yes ∧ qualification check_79513a30ca8f_15 e = .yes :=
  review_iff check_79513a30ca8f_15 e
example : tests check_79513a30ca8f_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
