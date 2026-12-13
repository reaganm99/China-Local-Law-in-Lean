import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二条（节选）　本条例所称气象灾害，是指暴雨、暴雪、干旱、雷电、大雾、霾、寒潮、低温、高温、连阴雨、冰雹、大风、霜冻和冰冻等所造成的灾害。
地方用语在完整释义下的个案归类
-/
def check_3245bf218c37_2 : Rule :=
  ⟨"气象灾害", "暴雨、暴雪、干旱、雷电、大雾、霾、寒潮、低温、高温、连阴雨、冰雹、大风、霜冻和冰冻等所造成的灾害"⟩
theorem rule_3245bf218c37_2 (e : Review) :
    assess check_3245bf218c37_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3245bf218c37_2.term = .yes ∧
      ((e.description check_3245bf218c37_2.meaning = .yes ∧ e.usage check_3245bf218c37_2.term = .no) ∨
       (e.description check_3245bf218c37_2.meaning = .no ∧ e.usage check_3245bf218c37_2.term = .yes)) :=
  conflict_iff check_3245bf218c37_2 e
example : tests check_3245bf218c37_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
