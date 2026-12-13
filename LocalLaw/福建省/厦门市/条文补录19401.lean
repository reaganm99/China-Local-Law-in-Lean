import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二条（节选）　本条例所称风景名胜资源系指具有观赏、文化或者科学价值的自然景物和人文景物及其所处环境的风土人情等。
条内完整释义与用语一致性
-/
def check_7f80dd1bf002_2 : Rule :=
  ⟨"风景名胜资源", "具有观赏、文化或者科学价值的自然景物和人文景物及其所处环境的风土人情等"⟩
theorem rule_7f80dd1bf002_2 (e : Review) :
    assess check_7f80dd1bf002_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7f80dd1bf002_2.term = .yes ∧
      ((e.description check_7f80dd1bf002_2.meaning = .yes ∧ e.usage check_7f80dd1bf002_2.term = .no) ∨
       (e.description check_7f80dd1bf002_2.meaning = .no ∧ e.usage check_7f80dd1bf002_2.term = .yes)) :=
  conflict_iff check_7f80dd1bf002_2 e
example : tests check_7f80dd1bf002_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
