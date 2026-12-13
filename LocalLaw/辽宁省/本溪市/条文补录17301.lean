import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二条（节选）　本条例所称气象灾害，是指因暴雨、暴雪、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等气象原因造成的灾害。
地方用语在完整释义下的个案归类
-/
def check_85c3ef75d930_2 : Rule :=
  ⟨"气象灾害", "因暴雨、暴雪、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等气象原因造成的灾害"⟩
theorem rule_85c3ef75d930_2 (e : Review) :
    assess check_85c3ef75d930_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_85c3ef75d930_2.term = .yes ∧
      ((e.description check_85c3ef75d930_2.meaning = .yes ∧ e.usage check_85c3ef75d930_2.term = .no) ∨
       (e.description check_85c3ef75d930_2.meaning = .no ∧ e.usage check_85c3ef75d930_2.term = .yes)) :=
  conflict_iff check_85c3ef75d930_2 e
example : tests check_85c3ef75d930_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
