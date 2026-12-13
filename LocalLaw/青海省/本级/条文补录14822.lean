import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第七条（节选）　本条例所称客运经营，是指用客车运送旅客，具有商业性质的道路旅客运输活动，包括班车（加班车）客运、包车客运、出租车客运和旅游客运。
本法规术语与完整定义的双向比对
-/
def check_2b44766a6920_7 : Rule :=
  ⟨"客运经营", "用客车运送旅客，具有商业性质的道路旅客运输活动，包括班车（加班车）客运、包车客运、出租车客运和旅游客运"⟩
theorem rule_2b44766a6920_7 (e : Review) :
    assess check_2b44766a6920_7 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2b44766a6920_7.term = .yes ∧
      ((e.description check_2b44766a6920_7.meaning = .yes ∧ e.usage check_2b44766a6920_7.term = .no) ∨
       (e.description check_2b44766a6920_7.meaning = .no ∧ e.usage check_2b44766a6920_7.term = .yes)) :=
  conflict_iff check_2b44766a6920_7 e
example : tests check_2b44766a6920_7 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
