import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十五条（节选）　本条例所称城市供水，是指城市公共供水、自建设施供水和二次供水。
本法规术语与完整定义的双向比对
-/
def check_7b8391d0e3f8_65 : Rule :=
  ⟨"城市供水", "城市公共供水、自建设施供水和二次供水"⟩
theorem rule_7b8391d0e3f8_65 (e : Review) :
    assess check_7b8391d0e3f8_65 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7b8391d0e3f8_65.term = .yes ∧
      ((e.description check_7b8391d0e3f8_65.meaning = .yes ∧ e.usage check_7b8391d0e3f8_65.term = .no) ∨
       (e.description check_7b8391d0e3f8_65.meaning = .no ∧ e.usage check_7b8391d0e3f8_65.term = .yes)) :=
  conflict_iff check_7b8391d0e3f8_65 e
example : tests check_7b8391d0e3f8_65 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
