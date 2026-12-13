import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第三十一条（节选）　本条例所称的“羊单位”是指牲畜的计算单位。
地方用语在完整释义下的个案归类
-/
def check_d2b66277f2e8_31 : Rule :=
  ⟨"“羊单位”", "牲畜的计算单位"⟩
theorem rule_d2b66277f2e8_31 (e : Review) :
    assess check_d2b66277f2e8_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2b66277f2e8_31.term = .yes ∧
      ((e.description check_d2b66277f2e8_31.meaning = .yes ∧ e.usage check_d2b66277f2e8_31.term = .no) ∨
       (e.description check_d2b66277f2e8_31.meaning = .no ∧ e.usage check_d2b66277f2e8_31.term = .yes)) :=
  conflict_iff check_d2b66277f2e8_31 e
example : tests check_d2b66277f2e8_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
