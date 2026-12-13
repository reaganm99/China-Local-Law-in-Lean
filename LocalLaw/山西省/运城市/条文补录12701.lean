import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二条（节选）　本条例所称涑水河流域，是指涑水河干流及其支流汇水面积内的水域和陆域以及跨流域向涑水河补水的水源和输水工程沿线管理范围。
本法规术语与完整定义的双向比对
-/
def check_9e1b5bf1216a_2 : Rule :=
  ⟨"涑水河流域", "涑水河干流及其支流汇水面积内的水域和陆域以及跨流域向涑水河补水的水源和输水工程沿线管理范围"⟩
theorem rule_9e1b5bf1216a_2 (e : Review) :
    assess check_9e1b5bf1216a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e1b5bf1216a_2.term = .yes ∧
      ((e.description check_9e1b5bf1216a_2.meaning = .yes ∧ e.usage check_9e1b5bf1216a_2.term = .no) ∨
       (e.description check_9e1b5bf1216a_2.meaning = .no ∧ e.usage check_9e1b5bf1216a_2.term = .yes)) :=
  conflict_iff check_9e1b5bf1216a_2 e
example : tests check_9e1b5bf1216a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
