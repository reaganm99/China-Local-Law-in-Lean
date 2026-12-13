import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第三十一条（节选）　本条例所称城市绿地是指城市建设用地范围内用于城市绿化的土地，包括公园绿地、广场用地、防护绿地和附属绿地。
地方文件明列术语与完整释义
-/
def check_3161adc50523_31 : Rule :=
  ⟨"城市绿地", "城市建设用地范围内用于城市绿化的土地，包括公园绿地、广场用地、防护绿地和附属绿地"⟩
theorem rule_3161adc50523_31 (e : Review) :
    assess check_3161adc50523_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3161adc50523_31.term = .yes ∧
      ((e.description check_3161adc50523_31.meaning = .yes ∧ e.usage check_3161adc50523_31.term = .no) ∨
       (e.description check_3161adc50523_31.meaning = .no ∧ e.usage check_3161adc50523_31.term = .yes)) :=
  conflict_iff check_3161adc50523_31 e
example : tests check_3161adc50523_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
