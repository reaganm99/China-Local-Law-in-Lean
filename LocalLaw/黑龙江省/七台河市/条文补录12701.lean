import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二条（节选）　本条例所称城市公园，是指具有良好园林景观和较完善设施，以游憩为主，兼具生态、美化、防灾、健身、文化娱乐和科普教育为主要功能并向公众开放的场所，包括综合公园、专类公园和具有公园性质的广场等。
本法规术语与完整定义的双向比对
-/
def check_8541475737e4_2 : Rule :=
  ⟨"城市公园", "具有良好园林景观和较完善设施，以游憩为主，兼具生态、美化、防灾、健身、文化娱乐和科普教育为主要功能并向公众开放的场所，包括综合公园、专类公园和具有公园性质的广场等"⟩
theorem rule_8541475737e4_2 (e : Review) :
    assess check_8541475737e4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8541475737e4_2.term = .yes ∧
      ((e.description check_8541475737e4_2.meaning = .yes ∧ e.usage check_8541475737e4_2.term = .no) ∨
       (e.description check_8541475737e4_2.meaning = .no ∧ e.usage check_8541475737e4_2.term = .yes)) :=
  conflict_iff check_8541475737e4_2 e
example : tests check_8541475737e4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第三条（节选）　本条例所称祭祀是指对逝者进行的追悼、悼念、追思等活动。
本法规术语与完整定义的双向比对
-/
def check_5e45bb5eadd5_3 : Rule :=
  ⟨"祭祀", "对逝者进行的追悼、悼念、追思等活动"⟩
theorem rule_5e45bb5eadd5_3 (e : Review) :
    assess check_5e45bb5eadd5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5e45bb5eadd5_3.term = .yes ∧
      ((e.description check_5e45bb5eadd5_3.meaning = .yes ∧ e.usage check_5e45bb5eadd5_3.term = .no) ∨
       (e.description check_5e45bb5eadd5_3.meaning = .no ∧ e.usage check_5e45bb5eadd5_3.term = .yes)) :=
  conflict_iff check_5e45bb5eadd5_3 e
example : tests check_5e45bb5eadd5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
