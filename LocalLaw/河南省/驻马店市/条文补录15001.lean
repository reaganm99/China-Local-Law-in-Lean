import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第四十四条（节选）　本条例所称绿线，是指城市各类绿地范围的控制线。
本法规术语与完整定义的双向比对
-/
def check_7b62e7946981_44 : Rule :=
  ⟨"绿线", "城市各类绿地范围的控制线"⟩
theorem rule_7b62e7946981_44 (e : Review) :
    assess check_7b62e7946981_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7b62e7946981_44.term = .yes ∧
      ((e.description check_7b62e7946981_44.meaning = .yes ∧ e.usage check_7b62e7946981_44.term = .no) ∨
       (e.description check_7b62e7946981_44.meaning = .no ∧ e.usage check_7b62e7946981_44.term = .yes)) :=
  conflict_iff check_7b62e7946981_44 e
example : tests check_7b62e7946981_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
