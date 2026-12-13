import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第四十三条（节选）　本条例所称房屋，是指土地上的房屋等建筑物及构筑物。
本法规术语与完整定义的双向比对
-/
def check_0b7d940cc60a_43 : Rule :=
  ⟨"房屋", "土地上的房屋等建筑物及构筑物"⟩
theorem rule_0b7d940cc60a_43 (e : Review) :
    assess check_0b7d940cc60a_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0b7d940cc60a_43.term = .yes ∧
      ((e.description check_0b7d940cc60a_43.meaning = .yes ∧ e.usage check_0b7d940cc60a_43.term = .no) ∨
       (e.description check_0b7d940cc60a_43.meaning = .no ∧ e.usage check_0b7d940cc60a_43.term = .yes)) :=
  conflict_iff check_0b7d940cc60a_43 e
example : tests check_0b7d940cc60a_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
