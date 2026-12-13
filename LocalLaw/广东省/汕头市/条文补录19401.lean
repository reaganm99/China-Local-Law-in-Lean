import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十七条（节选）　非中心城区是指澄海区、潮阳区、潮南区、南澳县。
条内完整释义与用语一致性
-/
def check_efe8b96558f0_57 : Rule :=
  ⟨"非中心城区", "澄海区、潮阳区、潮南区、南澳县"⟩
theorem rule_efe8b96558f0_57 (e : Review) :
    assess check_efe8b96558f0_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_efe8b96558f0_57.term = .yes ∧
      ((e.description check_efe8b96558f0_57.meaning = .yes ∧ e.usage check_efe8b96558f0_57.term = .no) ∨
       (e.description check_efe8b96558f0_57.meaning = .no ∧ e.usage check_efe8b96558f0_57.term = .yes)) :=
  conflict_iff check_efe8b96558f0_57 e
example : tests check_efe8b96558f0_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
