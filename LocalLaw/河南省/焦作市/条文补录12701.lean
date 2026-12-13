import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二条（节选）　本条例所称国土空间规划，是指融合主体功能区规划、土地利用规划、城乡规划等空间规划，对本行政区域内国土空间开发保护在空间和时间上作出的安排，包括国土空间总体规划、详细规划和相关专项规划。
本法规术语与完整定义的双向比对
-/
def check_ad3f4c51018f_2 : Rule :=
  ⟨"国土空间规划", "融合主体功能区规划、土地利用规划、城乡规划等空间规划，对本行政区域内国土空间开发保护在空间和时间上作出的安排，包括国土空间总体规划、详细规划和相关专项规划"⟩
theorem rule_ad3f4c51018f_2 (e : Review) :
    assess check_ad3f4c51018f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ad3f4c51018f_2.term = .yes ∧
      ((e.description check_ad3f4c51018f_2.meaning = .yes ∧ e.usage check_ad3f4c51018f_2.term = .no) ∨
       (e.description check_ad3f4c51018f_2.meaning = .no ∧ e.usage check_ad3f4c51018f_2.term = .yes)) :=
  conflict_iff check_ad3f4c51018f_2 e
example : tests check_ad3f4c51018f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
