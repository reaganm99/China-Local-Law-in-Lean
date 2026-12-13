import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第三条（节选）　本条例所称黑山岩画，是指分布在本市黑山岩画保护区域内，由古代人类线刻、磨刻、凿刻、涂绘在岩石上，反映当时人类生产生活的符号、图画、文字等历史文化遗存。
本法规术语与完整定义的双向比对
-/
def check_15c215a38152_3 : Rule :=
  ⟨"黑山岩画", "分布在本市黑山岩画保护区域内，由古代人类线刻、磨刻、凿刻、涂绘在岩石上，反映当时人类生产生活的符号、图画、文字等历史文化遗存"⟩
theorem rule_15c215a38152_3 (e : Review) :
    assess check_15c215a38152_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_15c215a38152_3.term = .yes ∧
      ((e.description check_15c215a38152_3.meaning = .yes ∧ e.usage check_15c215a38152_3.term = .no) ∨
       (e.description check_15c215a38152_3.meaning = .no ∧ e.usage check_15c215a38152_3.term = .yes)) :=
  conflict_iff check_15c215a38152_3 e
example : tests check_15c215a38152_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
