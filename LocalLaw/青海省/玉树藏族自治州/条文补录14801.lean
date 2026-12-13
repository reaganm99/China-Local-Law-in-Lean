import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二条（节选）　本条例所称无废城市，是指以绿色发展理念为引领，通过推动形成绿色生产方式和生活方式，持续推进固体废物源头减量和资源化利用，最大限度减少填埋量，将固体废物对环境的影响降至最低的城市发展模式。
本法规术语与完整定义的双向比对
-/
def check_6fea64d53765_2 : Rule :=
  ⟨"无废城市", "以绿色发展理念为引领，通过推动形成绿色生产方式和生活方式，持续推进固体废物源头减量和资源化利用，最大限度减少填埋量，将固体废物对环境的影响降至最低的城市发展模式"⟩
theorem rule_6fea64d53765_2 (e : Review) :
    assess check_6fea64d53765_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6fea64d53765_2.term = .yes ∧
      ((e.description check_6fea64d53765_2.meaning = .yes ∧ e.usage check_6fea64d53765_2.term = .no) ∨
       (e.description check_6fea64d53765_2.meaning = .no ∧ e.usage check_6fea64d53765_2.term = .yes)) :=
  conflict_iff check_6fea64d53765_2 e
example : tests check_6fea64d53765_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
