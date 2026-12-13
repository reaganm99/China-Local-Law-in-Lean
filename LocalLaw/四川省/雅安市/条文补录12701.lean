import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二条（节选）　本条例所称村级河（湖）长制，是指在村（社区）确定村级河（湖）长，开展水域环境的巡查保护，参与、协助和监督水环境治理的工作机制。
本法规术语与完整定义的双向比对
-/
def check_8ed7f38ad01a_2 : Rule :=
  ⟨"村级河（湖）长制", "在村（社区）确定村级河（湖）长，开展水域环境的巡查保护，参与、协助和监督水环境治理的工作机制"⟩
theorem rule_8ed7f38ad01a_2 (e : Review) :
    assess check_8ed7f38ad01a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8ed7f38ad01a_2.term = .yes ∧
      ((e.description check_8ed7f38ad01a_2.meaning = .yes ∧ e.usage check_8ed7f38ad01a_2.term = .no) ∨
       (e.description check_8ed7f38ad01a_2.meaning = .no ∧ e.usage check_8ed7f38ad01a_2.term = .yes)) :=
  conflict_iff check_8ed7f38ad01a_2 e
example : tests check_8ed7f38ad01a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
