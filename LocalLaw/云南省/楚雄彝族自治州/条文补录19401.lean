import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十七条（节选）　河湖岸线开发利用区是指河势基本稳定、岸线利用条件较好，岸线开发利用对防洪安全、河势稳定、供水安全以及生态环境影响较小的岸段。
条内完整释义与用语一致性
-/
def check_bb2e60a752e5_17 : Rule :=
  ⟨"河湖岸线开发利用区", "河势基本稳定、岸线利用条件较好，岸线开发利用对防洪安全、河势稳定、供水安全以及生态环境影响较小的岸段"⟩
theorem rule_bb2e60a752e5_17 (e : Review) :
    assess check_bb2e60a752e5_17 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bb2e60a752e5_17.term = .yes ∧
      ((e.description check_bb2e60a752e5_17.meaning = .yes ∧ e.usage check_bb2e60a752e5_17.term = .no) ∨
       (e.description check_bb2e60a752e5_17.meaning = .no ∧ e.usage check_bb2e60a752e5_17.term = .yes)) :=
  conflict_iff check_bb2e60a752e5_17 e
example : tests check_bb2e60a752e5_17 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
