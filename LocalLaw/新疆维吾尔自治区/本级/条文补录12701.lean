import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三条（节选）　本条例所称矛盾纠纷多元化解，是指通过和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律、法规规定的其他途径，形成有机衔接、协调联动的工作机制，及时有效预防和化解矛盾纠纷。
本法规术语与完整定义的双向比对
-/
def check_ddd6bba47abd_3 : Rule :=
  ⟨"矛盾纠纷多元化解", "通过和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律、法规规定的其他途径，形成有机衔接、协调联动的工作机制，及时有效预防和化解矛盾纠纷"⟩
theorem rule_ddd6bba47abd_3 (e : Review) :
    assess check_ddd6bba47abd_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ddd6bba47abd_3.term = .yes ∧
      ((e.description check_ddd6bba47abd_3.meaning = .yes ∧ e.usage check_ddd6bba47abd_3.term = .no) ∨
       (e.description check_ddd6bba47abd_3.meaning = .no ∧ e.usage check_ddd6bba47abd_3.term = .yes)) :=
  conflict_iff check_ddd6bba47abd_3 e
example : tests check_ddd6bba47abd_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
