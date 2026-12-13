import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第三条（节选）　本条例所称七彩丹霞，是指张掖国家地质公园总体规划内的彩色丘陵，其保护范围以张掖国家地质公园管理局设置的界标为界，位于东经99°59′30″-100°7′45″，北纬38°54′00″-38°58′40″，总面积54.797平方公里。
本法规术语与完整定义的双向比对
-/
def check_b7e42252e9a9_3 : Rule :=
  ⟨"七彩丹霞", "张掖国家地质公园总体规划内的彩色丘陵，其保护范围以张掖国家地质公园管理局设置的界标为界，位于东经99°59′30″-100°7′45″，北纬38°54′00″-38°58′40″，总面积54.797平方公里"⟩
theorem rule_b7e42252e9a9_3 (e : Review) :
    assess check_b7e42252e9a9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b7e42252e9a9_3.term = .yes ∧
      ((e.description check_b7e42252e9a9_3.meaning = .yes ∧ e.usage check_b7e42252e9a9_3.term = .no) ∨
       (e.description check_b7e42252e9a9_3.meaning = .no ∧ e.usage check_b7e42252e9a9_3.term = .yes)) :=
  conflict_iff check_b7e42252e9a9_3 e
example : tests check_b7e42252e9a9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
