import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第二条（节选）　本条例所称畜禽养殖污染，是指畜禽养殖产生的粪便、污水、恶臭以及畜禽尸体等废弃物对生态环境造成的危害和破坏。
地方用语在完整释义下的个案归类
-/
def check_94e0c61a0ba0_2 : Rule :=
  ⟨"畜禽养殖污染", "畜禽养殖产生的粪便、污水、恶臭以及畜禽尸体等废弃物对生态环境造成的危害和破坏"⟩
theorem rule_94e0c61a0ba0_2 (e : Review) :
    assess check_94e0c61a0ba0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94e0c61a0ba0_2.term = .yes ∧
      ((e.description check_94e0c61a0ba0_2.meaning = .yes ∧ e.usage check_94e0c61a0ba0_2.term = .no) ∨
       (e.description check_94e0c61a0ba0_2.meaning = .no ∧ e.usage check_94e0c61a0ba0_2.term = .yes)) :=
  conflict_iff check_94e0c61a0ba0_2 e
example : tests check_94e0c61a0ba0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
