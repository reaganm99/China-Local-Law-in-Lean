import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二条（节选）　残疾人是指在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
条内完整释义与用语一致性
-/
def check_b020486b7c59_2 : Rule :=
  ⟨"残疾人", "在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人"⟩
theorem rule_b020486b7c59_2 (e : Review) :
    assess check_b020486b7c59_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b020486b7c59_2.term = .yes ∧
      ((e.description check_b020486b7c59_2.meaning = .yes ∧ e.usage check_b020486b7c59_2.term = .no) ∨
       (e.description check_b020486b7c59_2.meaning = .no ∧ e.usage check_b020486b7c59_2.term = .yes)) :=
  conflict_iff check_b020486b7c59_2 e
example : tests check_b020486b7c59_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三条（节选）　水土流失是指由于自然因素或者人为活动造成的水土资源的破坏和损失。
条内完整释义与用语一致性
-/
def check_c36a0377ffda_3 : Rule :=
  ⟨"水土流失", "由于自然因素或者人为活动造成的水土资源的破坏和损失"⟩
theorem rule_c36a0377ffda_3 (e : Review) :
    assess check_c36a0377ffda_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c36a0377ffda_3.term = .yes ∧
      ((e.description check_c36a0377ffda_3.meaning = .yes ∧ e.usage check_c36a0377ffda_3.term = .no) ∨
       (e.description check_c36a0377ffda_3.meaning = .no ∧ e.usage check_c36a0377ffda_3.term = .yes)) :=
  conflict_iff check_c36a0377ffda_3 e
example : tests check_c36a0377ffda_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
