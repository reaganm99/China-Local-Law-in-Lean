import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二条（节选）　本条例所称红旗渠是指总干渠、一干渠、二干渠、三干渠及其附属建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_b7491f1d1ecf_2 : Rule :=
  ⟨"红旗渠", "总干渠、一干渠、二干渠、三干渠及其附属建筑物、构筑物"⟩
theorem rule_b7491f1d1ecf_2 (e : Review) :
    assess check_b7491f1d1ecf_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b7491f1d1ecf_2.term = .yes ∧
      ((e.description check_b7491f1d1ecf_2.meaning = .yes ∧ e.usage check_b7491f1d1ecf_2.term = .no) ∨
       (e.description check_b7491f1d1ecf_2.meaning = .no ∧ e.usage check_b7491f1d1ecf_2.term = .yes)) :=
  conflict_iff check_b7491f1d1ecf_2 e
example : tests check_b7491f1d1ecf_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
