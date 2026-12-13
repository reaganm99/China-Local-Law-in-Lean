import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三十九条（节选）　本条例所称海岸线，是指平均大潮高潮时水陆分界的痕迹线。
本法规术语与完整定义的双向比对
-/
def check_dde4cba85065_39 : Rule :=
  ⟨"海岸线", "平均大潮高潮时水陆分界的痕迹线"⟩
theorem rule_dde4cba85065_39 (e : Review) :
    assess check_dde4cba85065_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dde4cba85065_39.term = .yes ∧
      ((e.description check_dde4cba85065_39.meaning = .yes ∧ e.usage check_dde4cba85065_39.term = .no) ∨
       (e.description check_dde4cba85065_39.meaning = .no ∧ e.usage check_dde4cba85065_39.term = .yes)) :=
  conflict_iff check_dde4cba85065_39 e
example : tests check_dde4cba85065_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
