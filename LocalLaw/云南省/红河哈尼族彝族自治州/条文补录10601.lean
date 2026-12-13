import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第三十二条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_9610556b394a_32 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_9610556b394a_32 (e : Evidence) :
    review check_9610556b394a_32 e = .recorded ↔ e.scope check_9610556b394a_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9610556b394a_32 e = .yes ∧ e.office check_9610556b394a_32.handling = .yes ∧
      e.action check_9610556b394a_32.handling = .yes :=
  recorded_iff check_9610556b394a_32 e
example : tests check_9610556b394a_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第三十六条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_9610556b394a_36 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_9610556b394a_36 (e : Evidence) :
    review check_9610556b394a_36 e = .recorded ↔ e.scope check_9610556b394a_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9610556b394a_36 e = .yes ∧ e.office check_9610556b394a_36.handling = .yes ∧
      e.action check_9610556b394a_36.handling = .yes :=
  recorded_iff check_9610556b394a_36 e
example : tests check_9610556b394a_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第四十二条（节选）　列入常务委员会会议议程的自治条例、单行条例，由民族外事侨务委员会和有关委员会依照本条例第三章第二节规定的常务委员会审议地方性法规案的程序开展有关工作。
明列事项的承办核对
-/
def check_9610556b394a_42 : Rule :=
  ⟨"列入常务委员会会议议程的自治条例、单行条例", .matter, "民族外事侨务委员会和有关委员会依照本条例第三章第二节规定的常务委员会审议地方性法规案的程序开展有关工作"⟩
theorem rule_9610556b394a_42 (e : Evidence) :
    review check_9610556b394a_42 e = .recorded ↔ e.scope check_9610556b394a_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9610556b394a_42 e = .yes ∧ e.office check_9610556b394a_42.handling = .yes ∧
      e.action check_9610556b394a_42.handling = .yes :=
  recorded_iff check_9610556b394a_42 e
example : tests check_9610556b394a_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
