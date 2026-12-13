import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三条（节选）　本条例所称朱子文化遗存，是指与南宋理学家朱熹有关的，以及与朱子文化的形成、发展和传播相关的，具有代表性的遗迹、遗物。
本法规术语与完整定义的双向比对
-/
def check_e2baa7a7ae66_3 : Rule :=
  ⟨"朱子文化遗存", "与南宋理学家朱熹有关的，以及与朱子文化的形成、发展和传播相关的，具有代表性的遗迹、遗物"⟩
theorem rule_e2baa7a7ae66_3 (e : Review) :
    assess check_e2baa7a7ae66_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2baa7a7ae66_3.term = .yes ∧
      ((e.description check_e2baa7a7ae66_3.meaning = .yes ∧ e.usage check_e2baa7a7ae66_3.term = .no) ∨
       (e.description check_e2baa7a7ae66_3.meaning = .no ∧ e.usage check_e2baa7a7ae66_3.term = .yes)) :=
  conflict_iff check_e2baa7a7ae66_3 e
example : tests check_e2baa7a7ae66_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
