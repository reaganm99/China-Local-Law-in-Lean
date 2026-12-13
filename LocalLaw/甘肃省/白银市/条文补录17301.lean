import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十九条（节选）　本条例所称期间有关“日”的规定是指工作日，不含法定节假日。
地方用语在完整释义下的个案归类
-/
def check_e4ca6d605263_59 : Rule :=
  ⟨"期间有关“日”的规定", "工作日，不含法定节假日"⟩
theorem rule_e4ca6d605263_59 (e : Review) :
    assess check_e4ca6d605263_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4ca6d605263_59.term = .yes ∧
      ((e.description check_e4ca6d605263_59.meaning = .yes ∧ e.usage check_e4ca6d605263_59.term = .no) ∨
       (e.description check_e4ca6d605263_59.meaning = .no ∧ e.usage check_e4ca6d605263_59.term = .yes)) :=
  conflict_iff check_e4ca6d605263_59 e
example : tests check_e4ca6d605263_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
