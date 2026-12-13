import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十四条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会应当在各自工作范围内，利用维权服务热线、基层维权站点、网络媒体等，为反家庭暴力提供法律、婚姻、家庭、心理等方面的咨询帮助。
整句前提与履行义务
-/
def check_b1f945b5241f_14 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会", "工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会", "", "在各自工作范围内，利用维权服务热线、基层维权站点、网络媒体等，为反家庭暴力提供法律、婚姻、家庭、心理等方面的咨询帮助", .duty⟩
theorem rule_b1f945b5241f_14 (e : Evidence) :
    review check_b1f945b5241f_14 e = outcome check_b1f945b5241f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f945b5241f_14.context = .yes ∧ e.party check_b1f945b5241f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f945b5241f_14.action = .yes ∧ qualification check_b1f945b5241f_14 e = .yes :=
  review_iff check_b1f945b5241f_14 e
example : tests check_b1f945b5241f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十七条（节选）　除《中华人民共和国消费者权益保护法》第二十五条第一款规定的不适用无理由退货的商品外，其他根据商品性质不适用无理由退货的商品，经营者应当通过显著方式告知消费者，设置提示程序，供消费者在购买结算前确认。
整句前提与履行义务
-/
def check_5f56872ff003_27 : Rule :=
  ⟨"除《中华人民共和国消费者权益保护法》第二十五条第一款规定的不适用无理由退货的商品外，其他根据商品性质不适用无理由退货的商品", "经营者", "", "通过显著方式告知消费者，设置提示程序，供消费者在购买结算前确认", .duty⟩
theorem rule_5f56872ff003_27 (e : Evidence) :
    review check_5f56872ff003_27 e = outcome check_5f56872ff003_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f56872ff003_27.context = .yes ∧ e.party check_5f56872ff003_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f56872ff003_27.action = .yes ∧ qualification check_5f56872ff003_27 e = .yes :=
  review_iff check_5f56872ff003_27 e
example : tests check_5f56872ff003_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十七条（节选）　住房和城乡建设部门应当将公共场所、城镇社区、居民住宅区以及涉及国计民生重要设施的社会治安防范设施建设纳入建设规划，加强实施过程中的监管；
整句前提与履行义务
-/
def check_ee201675896d_27 : Rule :=
  ⟨"住房和城乡建设部门", "住房和城乡建设部门", "", "将公共场所、城镇社区、居民住宅区以及涉及国计民生重要设施的社会治安防范设施建设纳入建设规划，加强实施过程中的监管", .duty⟩
theorem rule_ee201675896d_27 (e : Evidence) :
    review check_ee201675896d_27 e = outcome check_ee201675896d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_27.context = .yes ∧ e.party check_ee201675896d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_27.action = .yes ∧ qualification check_ee201675896d_27 e = .yes :=
  review_iff check_ee201675896d_27 e
example : tests check_ee201675896d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
