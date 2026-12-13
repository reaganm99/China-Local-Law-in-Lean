import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十六条（节选）　本条例所称小广告，是指以营利为目的推销商品或者服务的小卡片、小传单等宣传品。
本法规术语与完整定义的双向比对
-/
def check_87aa5a181f3a_46 : Rule :=
  ⟨"小广告", "以营利为目的推销商品或者服务的小卡片、小传单等宣传品"⟩
theorem rule_87aa5a181f3a_46 (e : Review) :
    assess check_87aa5a181f3a_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_87aa5a181f3a_46.term = .yes ∧
      ((e.description check_87aa5a181f3a_46.meaning = .yes ∧ e.usage check_87aa5a181f3a_46.term = .no) ∨
       (e.description check_87aa5a181f3a_46.meaning = .no ∧ e.usage check_87aa5a181f3a_46.term = .yes)) :=
  conflict_iff check_87aa5a181f3a_46 e
example : tests check_87aa5a181f3a_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
