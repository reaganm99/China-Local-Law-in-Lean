import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第三条（节选）　本条例所称海岸带是指海洋与陆地交汇地带，包括海岸线向陆地侧延伸的滨海陆地和向海洋侧延伸的近岸海域。
本法规术语与完整定义的双向比对
-/
def check_305e53522c2a_3 : Rule :=
  ⟨"海岸带", "海洋与陆地交汇地带，包括海岸线向陆地侧延伸的滨海陆地和向海洋侧延伸的近岸海域"⟩
theorem rule_305e53522c2a_3 (e : Review) :
    assess check_305e53522c2a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_305e53522c2a_3.term = .yes ∧
      ((e.description check_305e53522c2a_3.meaning = .yes ∧ e.usage check_305e53522c2a_3.term = .no) ∨
       (e.description check_305e53522c2a_3.meaning = .no ∧ e.usage check_305e53522c2a_3.term = .yes)) :=
  conflict_iff check_305e53522c2a_3 e
example : tests check_305e53522c2a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
