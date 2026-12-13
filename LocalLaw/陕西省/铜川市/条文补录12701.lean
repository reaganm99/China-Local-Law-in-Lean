import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第三条（节选）　本条例所称饮用水水源地，是指用于或者规划用于城乡居民生活饮用的河流、水库、水井、水窖等地表水、地下水的取水水域和密切相关的陆域。
本法规术语与完整定义的双向比对
-/
def check_7cbd50ff406f_3 : Rule :=
  ⟨"饮用水水源地", "用于或者规划用于城乡居民生活饮用的河流、水库、水井、水窖等地表水、地下水的取水水域和密切相关的陆域"⟩
theorem rule_7cbd50ff406f_3 (e : Review) :
    assess check_7cbd50ff406f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7cbd50ff406f_3.term = .yes ∧
      ((e.description check_7cbd50ff406f_3.meaning = .yes ∧ e.usage check_7cbd50ff406f_3.term = .no) ∨
       (e.description check_7cbd50ff406f_3.meaning = .no ∧ e.usage check_7cbd50ff406f_3.term = .yes)) :=
  conflict_iff check_7cbd50ff406f_3 e
example : tests check_7cbd50ff406f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
