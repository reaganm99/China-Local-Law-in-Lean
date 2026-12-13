import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三条（节选）　本条例所称饮用水水源地，是指用于城乡居民生活的地表和地下取水水域以及与之密切相关的陆域，包括集中式饮用水水源地和分散式饮用水水源地。
本法规术语与完整定义的双向比对
-/
def check_83f1837a87aa_3 : Rule :=
  ⟨"饮用水水源地", "用于城乡居民生活的地表和地下取水水域以及与之密切相关的陆域，包括集中式饮用水水源地和分散式饮用水水源地"⟩
theorem rule_83f1837a87aa_3 (e : Review) :
    assess check_83f1837a87aa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83f1837a87aa_3.term = .yes ∧
      ((e.description check_83f1837a87aa_3.meaning = .yes ∧ e.usage check_83f1837a87aa_3.term = .no) ∨
       (e.description check_83f1837a87aa_3.meaning = .no ∧ e.usage check_83f1837a87aa_3.term = .yes)) :=
  conflict_iff check_83f1837a87aa_3 e
example : tests check_83f1837a87aa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
