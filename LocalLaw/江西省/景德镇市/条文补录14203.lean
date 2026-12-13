import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三条（节选）　本条例所称陶瓷文化，是指与景德镇陶瓷相关，具有历史、科学、社会和艺术价值的物质、非物质文化遗产及其他表现形式。
本法规术语与完整定义的双向比对
-/
def check_1b8a3df69929_3 : Rule :=
  ⟨"陶瓷文化", "与景德镇陶瓷相关，具有历史、科学、社会和艺术价值的物质、非物质文化遗产及其他表现形式"⟩
theorem rule_1b8a3df69929_3 (e : Review) :
    assess check_1b8a3df69929_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1b8a3df69929_3.term = .yes ∧
      ((e.description check_1b8a3df69929_3.meaning = .yes ∧ e.usage check_1b8a3df69929_3.term = .no) ∨
       (e.description check_1b8a3df69929_3.meaning = .no ∧ e.usage check_1b8a3df69929_3.term = .yes)) :=
  conflict_iff check_1b8a3df69929_3 e
example : tests check_1b8a3df69929_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
