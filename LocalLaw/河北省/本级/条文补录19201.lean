import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第十条（节选）　公民、法人和其他组织都有保护大运河文化遗产的义务。
明文义务的履行记录
-/
def check_c9a2d7f9d701_10 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "保护大运河文化遗产", .duty⟩
theorem rule_c9a2d7f9d701_10 (e : Evidence) :
    review check_c9a2d7f9d701_10 e = outcome check_c9a2d7f9d701_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9a2d7f9d701_10.context = .yes ∧ e.party check_c9a2d7f9d701_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9a2d7f9d701_10.action = .yes ∧ qualification check_c9a2d7f9d701_10 e = .yes :=
  review_iff check_c9a2d7f9d701_10 e
example : tests check_c9a2d7f9d701_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第六条（节选）　教师享有教师法和有关法律规定的权利，
明文权利的行使记录
-/
def check_63b1c111e238_6 : Rule :=
  ⟨"教师", "本分句依上下文确定的适用主体", "", "教师法和有关法律规定", .right⟩
theorem rule_63b1c111e238_6 (e : Evidence) :
    review check_63b1c111e238_6 e = outcome check_63b1c111e238_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b1c111e238_6.context = .yes ∧ e.party check_63b1c111e238_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b1c111e238_6.action = .yes ∧ qualification check_63b1c111e238_6 e = .yes :=
  review_iff check_63b1c111e238_6 e
example : tests check_63b1c111e238_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第六条（节选）　任何单位和个人，都有保护水利工程设施和参加防汛抢险的义务。
明文义务的履行记录
-/
def check_7c2b09fcee1e_6 : Rule :=
  ⟨"任何单位和个人，", "本分句依上下文确定的适用主体", "", "保护水利工程设施和参加防汛抢险", .duty⟩
theorem rule_7c2b09fcee1e_6 (e : Evidence) :
    review check_7c2b09fcee1e_6 e = outcome check_7c2b09fcee1e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c2b09fcee1e_6.context = .yes ∧ e.party check_7c2b09fcee1e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c2b09fcee1e_6.action = .yes ∧ qualification check_7c2b09fcee1e_6 e = .yes :=
  review_iff check_7c2b09fcee1e_6 e
example : tests check_7c2b09fcee1e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第八条（节选）　消费者在购买、使用商品或者接受服务时,享有人身、财产安全不受损害的权利，
明文权利的行使记录
-/
def check_e832468b6ebf_8 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时,", "本分句依上下文确定的适用主体", "", "人身、财产安全不受损害", .right⟩
theorem rule_e832468b6ebf_8 (e : Evidence) :
    review check_e832468b6ebf_8 e = outcome check_e832468b6ebf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e832468b6ebf_8.context = .yes ∧ e.party check_e832468b6ebf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e832468b6ebf_8.action = .yes ∧ qualification check_e832468b6ebf_8 e = .yes :=
  review_iff check_e832468b6ebf_8 e
example : tests check_e832468b6ebf_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第九条（节选）　消费者在购买、使用商品和接受服务时，享有人格尊严、民族风俗习惯得到尊重的权利，
明文权利的行使记录
-/
def check_e832468b6ebf_9 : Rule :=
  ⟨"消费者在购买、使用商品和接受服务时，", "本分句依上下文确定的适用主体", "", "人格尊严、民族风俗习惯得到尊重", .right⟩
theorem rule_e832468b6ebf_9 (e : Evidence) :
    review check_e832468b6ebf_9 e = outcome check_e832468b6ebf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e832468b6ebf_9.context = .yes ∧ e.party check_e832468b6ebf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e832468b6ebf_9.action = .yes ∧ qualification check_e832468b6ebf_9 e = .yes :=
  review_iff check_e832468b6ebf_9 e
example : tests check_e832468b6ebf_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十一条（节选）　老年人与配偶有互相扶养的义务。
明文义务的履行记录
-/
def check_278e2a2c3dd0_11 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "互相扶养", .duty⟩
theorem rule_278e2a2c3dd0_11 (e : Evidence) :
    review check_278e2a2c3dd0_11 e = outcome check_278e2a2c3dd0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_278e2a2c3dd0_11.context = .yes ∧ e.party check_278e2a2c3dd0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_278e2a2c3dd0_11.action = .yes ∧ qualification check_278e2a2c3dd0_11 e = .yes :=
  review_iff check_278e2a2c3dd0_11 e
example : tests check_278e2a2c3dd0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第八条（节选）　公民、法人和其他组织都有依法保护长城的义务。
明文义务的履行记录
-/
def check_ef59704e481b_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "依法保护长城", .duty⟩
theorem rule_ef59704e481b_8 (e : Evidence) :
    review check_ef59704e481b_8 e = outcome check_ef59704e481b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef59704e481b_8.context = .yes ∧ e.party check_ef59704e481b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef59704e481b_8.action = .yes ∧ qualification check_ef59704e481b_8 e = .yes :=
  review_iff check_ef59704e481b_8 e
example : tests check_ef59704e481b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
