import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第四十四条（节选）　本条例所称“当代人祭孔”，是指以当代的文化、习俗和理念祭祀孔子，对传统祭典进行传承发展，形成的具有当代特色的祭孔大典（南孔祭典）模式。
本法规术语与完整定义的双向比对
-/
def check_a7216d840af1_44 : Rule :=
  ⟨"“当代人祭孔”", "以当代的文化、习俗和理念祭祀孔子，对传统祭典进行传承发展，形成的具有当代特色的祭孔大典（南孔祭典）模式"⟩
theorem rule_a7216d840af1_44 (e : Review) :
    assess check_a7216d840af1_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a7216d840af1_44.term = .yes ∧
      ((e.description check_a7216d840af1_44.meaning = .yes ∧ e.usage check_a7216d840af1_44.term = .no) ∨
       (e.description check_a7216d840af1_44.meaning = .no ∧ e.usage check_a7216d840af1_44.term = .yes)) :=
  conflict_iff check_a7216d840af1_44 e
example : tests check_a7216d840af1_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
