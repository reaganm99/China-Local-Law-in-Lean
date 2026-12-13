import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十五条（节选）　本条例所称二次供水，是指因建筑物高度或者地理位置对水压要求超过城市公共供水管网服务压力的，将城市公共供水经过储存、加压后再向用户供给的供水方式。
本法规术语与完整定义的双向比对
-/
def check_331ac3496683_35 : Rule :=
  ⟨"二次供水", "因建筑物高度或者地理位置对水压要求超过城市公共供水管网服务压力的，将城市公共供水经过储存、加压后再向用户供给的供水方式"⟩
theorem rule_331ac3496683_35 (e : Review) :
    assess check_331ac3496683_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_331ac3496683_35.term = .yes ∧
      ((e.description check_331ac3496683_35.meaning = .yes ∧ e.usage check_331ac3496683_35.term = .no) ∨
       (e.description check_331ac3496683_35.meaning = .no ∧ e.usage check_331ac3496683_35.term = .yes)) :=
  conflict_iff check_331ac3496683_35 e
example : tests check_331ac3496683_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
