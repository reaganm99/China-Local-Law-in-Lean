import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第四条（节选）　城市少数民族公民和其他公民一样，享有宪法和法律规定的权利，
明文权利的行使记录
-/
def check_ffe702c5e8ef_4 : Rule :=
  ⟨"城市少数民族公民和其他公民一样，", "本分句依上下文确定的适用主体", "", "宪法和法律规定", .right⟩
theorem rule_ffe702c5e8ef_4 (e : Evidence) :
    review check_ffe702c5e8ef_4 e = outcome check_ffe702c5e8ef_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffe702c5e8ef_4.context = .yes ∧ e.party check_ffe702c5e8ef_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffe702c5e8ef_4.action = .yes ∧ qualification check_ffe702c5e8ef_4 e = .yes :=
  review_iff check_ffe702c5e8ef_4 e
example : tests check_ffe702c5e8ef_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十条（节选）　消费者购买、使用商品和接受服务时，享有其人格尊严、民族风俗习惯得到尊重的权利。
明文权利的行使记录
-/
def check_5f56872ff003_10 : Rule :=
  ⟨"消费者购买、使用商品和接受服务时，", "本分句依上下文确定的适用主体", "", "其人格尊严、民族风俗习惯得到尊重", .right⟩
theorem rule_5f56872ff003_10 (e : Evidence) :
    review check_5f56872ff003_10 e = outcome check_5f56872ff003_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f56872ff003_10.context = .yes ∧ e.party check_5f56872ff003_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f56872ff003_10.action = .yes ∧ qualification check_5f56872ff003_10 e = .yes :=
  review_iff check_5f56872ff003_10 e
example : tests check_5f56872ff003_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十八条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_73a0691bbe17_18 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_73a0691bbe17_18 (e : Evidence) :
    review check_73a0691bbe17_18 e = outcome check_73a0691bbe17_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_73a0691bbe17_18.context = .yes ∧ e.party check_73a0691bbe17_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73a0691bbe17_18.action = .yes ∧ qualification check_73a0691bbe17_18 e = .yes :=
  review_iff check_73a0691bbe17_18 e
example : tests check_73a0691bbe17_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
