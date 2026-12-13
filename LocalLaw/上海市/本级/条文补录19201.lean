import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二条（节选）　代表依法享有向市人民代表大会及其常务委员会提出对本市各方面工作的建议、批评和意见的权利。
明文权利的行使记录
-/
def check_51bcb0cf8e0a_2 : Rule :=
  ⟨"本条适用范围与共同条件", "代表", "", "向市人民代表大会及其常务委员会提出对本市各方面工作的建议、批评和意见", .right⟩
theorem rule_51bcb0cf8e0a_2 (e : Evidence) :
    review check_51bcb0cf8e0a_2 e = outcome check_51bcb0cf8e0a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_51bcb0cf8e0a_2.context = .yes ∧ e.party check_51bcb0cf8e0a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51bcb0cf8e0a_2.action = .yes ∧ qualification check_51bcb0cf8e0a_2 e = .yes :=
  review_iff check_51bcb0cf8e0a_2 e
example : tests check_51bcb0cf8e0a_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十七条（节选）　妇女依法享有生育子女的权利，
明文权利的行使记录
-/
def check_60170d42a2fb_57 : Rule :=
  ⟨"妇女", "本分句依上下文确定的适用主体", "", "生育子女", .right⟩
theorem rule_60170d42a2fb_57 (e : Evidence) :
    review check_60170d42a2fb_57 e = outcome check_60170d42a2fb_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_60170d42a2fb_57.context = .yes ∧ e.party check_60170d42a2fb_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60170d42a2fb_57.action = .yes ∧ qualification check_60170d42a2fb_57 e = .yes :=
  review_iff check_60170d42a2fb_57 e
example : tests check_60170d42a2fb_57 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第九条（节选）　用人单位中以工资收入为主要生活来源的劳动者，均有依法参加和组织工会的权利，
明文权利的行使记录
-/
def check_104aa92e6ec7_9 : Rule :=
  ⟨"用人单位中以工资收入为主要生活来源的劳动者，", "本分句依上下文确定的适用主体", "", "依法参加和组织工会", .right⟩
theorem rule_104aa92e6ec7_9 (e : Evidence) :
    review check_104aa92e6ec7_9 e = outcome check_104aa92e6ec7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_104aa92e6ec7_9.context = .yes ∧ e.party check_104aa92e6ec7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104aa92e6ec7_9.action = .yes ∧ qualification check_104aa92e6ec7_9 e = .yes :=
  review_iff check_104aa92e6ec7_9 e
example : tests check_104aa92e6ec7_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三条（节选）　凡具有本市常住户籍的公民，在规定的年龄内都有依法服兵役的义务。
明文义务的履行记录
-/
def check_881baf7c18cf_3 : Rule :=
  ⟨"凡具有本市常住户籍的公民，在规定的年龄内", "本分句依上下文确定的适用主体", "", "依法服兵役", .duty⟩
theorem rule_881baf7c18cf_3 (e : Evidence) :
    review check_881baf7c18cf_3 e = outcome check_881baf7c18cf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_3.context = .yes ∧ e.party check_881baf7c18cf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_3.action = .yes ∧ qualification check_881baf7c18cf_3 e = .yes :=
  review_iff check_881baf7c18cf_3 e
example : tests check_881baf7c18cf_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十四条（节选）　消费者在购买、使用商品或者接受服务时，享有人格尊严、民族风俗习惯得到尊重的权利，
明文权利的行使记录
-/
def check_f4f5dee5a30b_14 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，", "本分句依上下文确定的适用主体", "", "人格尊严、民族风俗习惯得到尊重", .right⟩
theorem rule_f4f5dee5a30b_14 (e : Evidence) :
    review check_f4f5dee5a30b_14 e = outcome check_f4f5dee5a30b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4f5dee5a30b_14.context = .yes ∧ e.party check_f4f5dee5a30b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4f5dee5a30b_14.action = .yes ∧ qualification check_f4f5dee5a30b_14 e = .yes :=
  review_iff check_f4f5dee5a30b_14 e
example : tests check_f4f5dee5a30b_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十六条（节选）　消费者享有依法成立维护自身合法权益的社会组织的权利。
明文权利的行使记录
-/
def check_f4f5dee5a30b_16 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "依法成立维护自身合法权益的社会组织", .right⟩
theorem rule_f4f5dee5a30b_16 (e : Evidence) :
    review check_f4f5dee5a30b_16 e = outcome check_f4f5dee5a30b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4f5dee5a30b_16.context = .yes ∧ e.party check_f4f5dee5a30b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4f5dee5a30b_16.action = .yes ∧ qualification check_f4f5dee5a30b_16 e = .yes :=
  review_iff check_f4f5dee5a30b_16 e
example : tests check_f4f5dee5a30b_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十四条（节选）　环境保护带内各单位负有不影响开发区环境质量的义务。
明文义务的履行记录
-/
def check_572b20767c6d_14 : Rule :=
  ⟨"本条适用范围与共同条件", "环境保护带内各单位", "", "不影响开发区环境质量", .duty⟩
theorem rule_572b20767c6d_14 (e : Evidence) :
    review check_572b20767c6d_14 e = outcome check_572b20767c6d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_572b20767c6d_14.context = .yes ∧ e.party check_572b20767c6d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_572b20767c6d_14.action = .yes ∧ qualification check_572b20767c6d_14 e = .yes :=
  review_iff check_572b20767c6d_14 e
example : tests check_572b20767c6d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
