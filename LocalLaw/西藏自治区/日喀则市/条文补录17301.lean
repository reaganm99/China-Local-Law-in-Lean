import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第二条（节选）　本规定所称城市公园，是指城市内具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括综合公园、专类公园、主题公园、口袋公园、广场等。
地方用语在完整释义下的个案归类
-/
def check_59fb2faa2dd2_2 : Rule :=
  ⟨"城市公园", "城市内具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括综合公园、专类公园、主题公园、口袋公园、广场等"⟩
theorem rule_59fb2faa2dd2_2 (e : Review) :
    assess check_59fb2faa2dd2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_59fb2faa2dd2_2.term = .yes ∧
      ((e.description check_59fb2faa2dd2_2.meaning = .yes ∧ e.usage check_59fb2faa2dd2_2.term = .no) ∨
       (e.description check_59fb2faa2dd2_2.meaning = .no ∧ e.usage check_59fb2faa2dd2_2.term = .yes)) :=
  conflict_iff check_59fb2faa2dd2_2 e
example : tests check_59fb2faa2dd2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
