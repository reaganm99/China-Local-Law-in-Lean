import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第二十六条（节选）　本条例所称传统风貌建筑，是指传统村落中具有一定建成历史，能够反映一定时期历史文化内涵，体现传统风貌和地方特色，未被公布为文物保护单位、一般不可移动文物或者历史建筑的建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_67f62a34b363_26 : Rule :=
  ⟨"传统风貌建筑", "传统村落中具有一定建成历史，能够反映一定时期历史文化内涵，体现传统风貌和地方特色，未被公布为文物保护单位、一般不可移动文物或者历史建筑的建（构）筑物"⟩
theorem rule_67f62a34b363_26 (e : Review) :
    assess check_67f62a34b363_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67f62a34b363_26.term = .yes ∧
      ((e.description check_67f62a34b363_26.meaning = .yes ∧ e.usage check_67f62a34b363_26.term = .no) ∨
       (e.description check_67f62a34b363_26.meaning = .no ∧ e.usage check_67f62a34b363_26.term = .yes)) :=
  conflict_iff check_67f62a34b363_26 e
example : tests check_67f62a34b363_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
