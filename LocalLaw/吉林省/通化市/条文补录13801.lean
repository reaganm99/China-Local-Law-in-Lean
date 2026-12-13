import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十二条（节选）　基地应当设置相应标识。
适用语境与履行义务
-/
def check_85df2b7f3237_12 : Rule :=
  ⟨"基地", "基地", "", "设置相应标识", .duty⟩
theorem rule_85df2b7f3237_12 (e : Evidence) :
    review check_85df2b7f3237_12 e = outcome check_85df2b7f3237_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_85df2b7f3237_12.context = .yes ∧ e.party check_85df2b7f3237_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85df2b7f3237_12.action = .yes ∧ qualification check_85df2b7f3237_12 e = .yes :=
  review_iff check_85df2b7f3237_12 e
example : tests check_85df2b7f3237_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十四条（节选）　任何单位和个人发现走失、流浪犬只，可以送至犬只留检场所或者报告城市管理行政执法部门。
适用语境与选择办理
-/
def check_d1a1f976935f_24 : Rule :=
  ⟨"任何单位和个人发现走失、流浪犬只", "任何单位和个人发现走失、流浪犬只", "", "送至犬只留检场所或者报告城市管理行政执法部门", .choice⟩
theorem rule_d1a1f976935f_24 (e : Evidence) :
    review check_d1a1f976935f_24 e = outcome check_d1a1f976935f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a1f976935f_24.context = .yes ∧ e.party check_d1a1f976935f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a1f976935f_24.action = .yes ∧ qualification check_d1a1f976935f_24 e = .yes :=
  review_iff check_d1a1f976935f_24 e
example : tests check_d1a1f976935f_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十条（节选）　市、县两级人民政府应当将智慧社区纳入“数字通化”建设，运用互联网、物联网、大数据、人工智能等现代信息技术，提升社区治理数字化、智能化水平。
适用语境与履行义务
-/
def check_4c18786bd49a_10 : Rule :=
  ⟨"市、县两级人民政府", "市、县两级人民政府", "", "将智慧社区纳入“数字通化”建设，运用互联网、物联网、大数据、人工智能等现代信息技术，提升社区治理数字化、智能化水平", .duty⟩
theorem rule_4c18786bd49a_10 (e : Evidence) :
    review check_4c18786bd49a_10 e = outcome check_4c18786bd49a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c18786bd49a_10.context = .yes ∧ e.party check_4c18786bd49a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c18786bd49a_10.action = .yes ∧ qualification check_4c18786bd49a_10 e = .yes :=
  review_iff check_4c18786bd49a_10 e
example : tests check_4c18786bd49a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十四条（节选）　市、县两级人民政府有关部门、街道办事处、社区居民委员会以及驻社区单位等应当共建互补，加强社区环境综合治理，做好环境绿化、垃圾分类等工作，美化社区人居环境。
适用语境与履行义务
-/
def check_4c18786bd49a_24 : Rule :=
  ⟨"市、县两级人民政府有关部门、街道办事处、社区居民委员会以及驻社区单位等", "市、县两级人民政府有关部门、街道办事处、社区居民委员会以及驻社区单位等", "", "共建互补，加强社区环境综合治理，做好环境绿化、垃圾分类等工作，美化社区人居环境", .duty⟩
theorem rule_4c18786bd49a_24 (e : Evidence) :
    review check_4c18786bd49a_24 e = outcome check_4c18786bd49a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c18786bd49a_24.context = .yes ∧ e.party check_4c18786bd49a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c18786bd49a_24.action = .yes ∧ qualification check_4c18786bd49a_24 e = .yes :=
  review_iff check_4c18786bd49a_24 e
example : tests check_4c18786bd49a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十九条（节选）　县（市、区）人民政府应当在社区设立公共服务窗口，为居民提供服务。
适用语境与履行义务
-/
def check_4c18786bd49a_29 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "在社区设立公共服务窗口，为居民提供服务", .duty⟩
theorem rule_4c18786bd49a_29 (e : Evidence) :
    review check_4c18786bd49a_29 e = outcome check_4c18786bd49a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c18786bd49a_29.context = .yes ∧ e.party check_4c18786bd49a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c18786bd49a_29.action = .yes ∧ qualification check_4c18786bd49a_29 e = .yes :=
  review_iff check_4c18786bd49a_29 e
example : tests check_4c18786bd49a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
