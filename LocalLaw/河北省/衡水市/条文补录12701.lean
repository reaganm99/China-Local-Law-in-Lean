import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十九条（节选）　本条例所称失能老年人，是指按照国家规定的老年人能力评估标准评估认定的生活不能自理或者不能完全自理的老年人，包含失智老年人。
本法规术语与完整定义的双向比对
-/
def check_43f60a68e5f4_49 : Rule :=
  ⟨"失能老年人", "按照国家规定的老年人能力评估标准评估认定的生活不能自理或者不能完全自理的老年人，包含失智老年人"⟩
theorem rule_43f60a68e5f4_49 (e : Review) :
    assess check_43f60a68e5f4_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_43f60a68e5f4_49.term = .yes ∧
      ((e.description check_43f60a68e5f4_49.meaning = .yes ∧ e.usage check_43f60a68e5f4_49.term = .no) ∨
       (e.description check_43f60a68e5f4_49.meaning = .no ∧ e.usage check_43f60a68e5f4_49.term = .yes)) :=
  conflict_iff check_43f60a68e5f4_49 e
example : tests check_43f60a68e5f4_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
