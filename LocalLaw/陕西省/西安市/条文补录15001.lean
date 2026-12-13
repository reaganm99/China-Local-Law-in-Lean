import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第五十条（节选）　本条例所称公园绿地，是指向社会公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地。
本法规术语与完整定义的双向比对
-/
def check_b6800c02fabb_50 : Rule :=
  ⟨"公园绿地", "向社会公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地"⟩
theorem rule_b6800c02fabb_50 (e : Review) :
    assess check_b6800c02fabb_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b6800c02fabb_50.term = .yes ∧
      ((e.description check_b6800c02fabb_50.meaning = .yes ∧ e.usage check_b6800c02fabb_50.term = .no) ∨
       (e.description check_b6800c02fabb_50.meaning = .no ∧ e.usage check_b6800c02fabb_50.term = .yes)) :=
  conflict_iff check_b6800c02fabb_50 e
example : tests check_b6800c02fabb_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
