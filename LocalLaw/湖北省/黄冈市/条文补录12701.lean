import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三十五条（节选）　本条例所称涉库的县是指罗田县、英山县和浠水县。
本法规术语与完整定义的双向比对
-/
def check_4d5783b3d225_35 : Rule :=
  ⟨"涉库的县", "罗田县、英山县和浠水县"⟩
theorem rule_4d5783b3d225_35 (e : Review) :
    assess check_4d5783b3d225_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d5783b3d225_35.term = .yes ∧
      ((e.description check_4d5783b3d225_35.meaning = .yes ∧ e.usage check_4d5783b3d225_35.term = .no) ∨
       (e.description check_4d5783b3d225_35.meaning = .no ∧ e.usage check_4d5783b3d225_35.term = .yes)) :=
  conflict_iff check_4d5783b3d225_35 e
example : tests check_4d5783b3d225_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
