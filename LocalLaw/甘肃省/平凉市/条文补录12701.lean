import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第三条（节选）　本条例所称集中式饮用水水源地，是指具有一定取水规模、进入公用输水管网向城乡居民提供生活饮用水的地表水饮用水水源地和地下水饮用水水源地。
本法规术语与完整定义的双向比对
-/
def check_a55d12502045_3 : Rule :=
  ⟨"集中式饮用水水源地", "具有一定取水规模、进入公用输水管网向城乡居民提供生活饮用水的地表水饮用水水源地和地下水饮用水水源地"⟩
theorem rule_a55d12502045_3 (e : Review) :
    assess check_a55d12502045_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a55d12502045_3.term = .yes ∧
      ((e.description check_a55d12502045_3.meaning = .yes ∧ e.usage check_a55d12502045_3.term = .no) ∨
       (e.description check_a55d12502045_3.meaning = .no ∧ e.usage check_a55d12502045_3.term = .yes)) :=
  conflict_iff check_a55d12502045_3 e
example : tests check_a55d12502045_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
