import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第四十条（节选）　（二）附属绿地，是指建设用地中公园绿地之外各类用地中的附属绿化用地，包括居住用地、公共设施用地、工业用地、仓储用地、对外交通用地、道路广场用地、市政设施用地和特殊用地中的绿地；
地方文件明列术语与完整释义
-/
def check_29311054c9b5_40 : Rule :=
  ⟨"附属绿地", "建设用地中公园绿地之外各类用地中的附属绿化用地，包括居住用地、公共设施用地、工业用地、仓储用地、对外交通用地、道路广场用地、市政设施用地和特殊用地中的绿地"⟩
theorem rule_29311054c9b5_40 (e : Review) :
    assess check_29311054c9b5_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29311054c9b5_40.term = .yes ∧
      ((e.description check_29311054c9b5_40.meaning = .yes ∧ e.usage check_29311054c9b5_40.term = .no) ∨
       (e.description check_29311054c9b5_40.meaning = .no ∧ e.usage check_29311054c9b5_40.term = .yes)) :=
  conflict_iff check_29311054c9b5_40 e
example : tests check_29311054c9b5_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
