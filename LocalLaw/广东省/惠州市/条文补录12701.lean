import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第四十条（节选）　本条例所称历史城区，是指惠州西湖风景名胜区核心保护区、桥东片区、桥西片区，其中桥东片区主要为东江、东平大道以西、东湖西路以北及西枝江围合部分，桥西片区主要为惠州大桥、东江、南坛路以及南门路围合部分。
本法规术语与完整定义的双向比对
-/
def check_635bac02ae35_40 : Rule :=
  ⟨"历史城区", "惠州西湖风景名胜区核心保护区、桥东片区、桥西片区，其中桥东片区主要为东江、东平大道以西、东湖西路以北及西枝江围合部分，桥西片区主要为惠州大桥、东江、南坛路以及南门路围合部分"⟩
theorem rule_635bac02ae35_40 (e : Review) :
    assess check_635bac02ae35_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_635bac02ae35_40.term = .yes ∧
      ((e.description check_635bac02ae35_40.meaning = .yes ∧ e.usage check_635bac02ae35_40.term = .no) ∨
       (e.description check_635bac02ae35_40.meaning = .no ∧ e.usage check_635bac02ae35_40.term = .yes)) :=
  conflict_iff check_635bac02ae35_40 e
example : tests check_635bac02ae35_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
