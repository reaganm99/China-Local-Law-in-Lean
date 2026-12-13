import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第三条（节选）　本条例所称工艺美术，是指技艺精湛，以传统或者新兴工艺、技艺流程创作、制作和生产的，具有鲜明的地方特色，享有较高声誉的手工艺品种和技艺。
本法规术语与完整定义的双向比对
-/
def check_bf899bf67042_3 : Rule :=
  ⟨"工艺美术", "技艺精湛，以传统或者新兴工艺、技艺流程创作、制作和生产的，具有鲜明的地方特色，享有较高声誉的手工艺品种和技艺"⟩
theorem rule_bf899bf67042_3 (e : Review) :
    assess check_bf899bf67042_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bf899bf67042_3.term = .yes ∧
      ((e.description check_bf899bf67042_3.meaning = .yes ∧ e.usage check_bf899bf67042_3.term = .no) ∨
       (e.description check_bf899bf67042_3.meaning = .no ∧ e.usage check_bf899bf67042_3.term = .yes)) :=
  conflict_iff check_bf899bf67042_3 e
example : tests check_bf899bf67042_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第三条（节选）　本条例所称畲族文化是指具有畲族特色的历史、文学、艺术、科学价值的文化形式、形态。
本法规术语与完整定义的双向比对
-/
def check_87f4c2b0d161_3 : Rule :=
  ⟨"畲族文化", "具有畲族特色的历史、文学、艺术、科学价值的文化形式、形态"⟩
theorem rule_87f4c2b0d161_3 (e : Review) :
    assess check_87f4c2b0d161_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_87f4c2b0d161_3.term = .yes ∧
      ((e.description check_87f4c2b0d161_3.meaning = .yes ∧ e.usage check_87f4c2b0d161_3.term = .no) ∨
       (e.description check_87f4c2b0d161_3.meaning = .no ∧ e.usage check_87f4c2b0d161_3.term = .yes)) :=
  conflict_iff check_87f4c2b0d161_3 e
example : tests check_87f4c2b0d161_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
