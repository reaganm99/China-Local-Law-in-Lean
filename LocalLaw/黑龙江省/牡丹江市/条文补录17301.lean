import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第三条（节选）　本条例所称红色文化遗存，是指中国共产党团结带领各族人民进行新民主主义革命所留存的，具有重要纪念意义、教育意义或者史料价值的旧址、遗址、文献资料和实物，以及与新民主主义革命有关的纪念设施。
地方用语在完整释义下的个案归类
-/
def check_a2f0d393d55a_3 : Rule :=
  ⟨"红色文化遗存", "中国共产党团结带领各族人民进行新民主主义革命所留存的，具有重要纪念意义、教育意义或者史料价值的旧址、遗址、文献资料和实物，以及与新民主主义革命有关的纪念设施"⟩
theorem rule_a2f0d393d55a_3 (e : Review) :
    assess check_a2f0d393d55a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a2f0d393d55a_3.term = .yes ∧
      ((e.description check_a2f0d393d55a_3.meaning = .yes ∧ e.usage check_a2f0d393d55a_3.term = .no) ∨
       (e.description check_a2f0d393d55a_3.meaning = .no ∧ e.usage check_a2f0d393d55a_3.term = .yes)) :=
  conflict_iff check_a2f0d393d55a_3 e
example : tests check_a2f0d393d55a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
