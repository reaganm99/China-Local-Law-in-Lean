import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三条（节选）　本条例所称公园，是指向公众开放，以游憩为主要功能，兼具改善生态、美化环境、科普教育和防灾避险等功能，具有良好园林景观和一定服务设施的场所，包括综合公园、社区公园、专类公园和游园等。
本法规术语与完整定义的双向比对
-/
def check_d3134a3c0314_3 : Rule :=
  ⟨"公园", "向公众开放，以游憩为主要功能，兼具改善生态、美化环境、科普教育和防灾避险等功能，具有良好园林景观和一定服务设施的场所，包括综合公园、社区公园、专类公园和游园等"⟩
theorem rule_d3134a3c0314_3 (e : Review) :
    assess check_d3134a3c0314_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d3134a3c0314_3.term = .yes ∧
      ((e.description check_d3134a3c0314_3.meaning = .yes ∧ e.usage check_d3134a3c0314_3.term = .no) ∨
       (e.description check_d3134a3c0314_3.meaning = .no ∧ e.usage check_d3134a3c0314_3.term = .yes)) :=
  conflict_iff check_d3134a3c0314_3 e
example : tests check_d3134a3c0314_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
