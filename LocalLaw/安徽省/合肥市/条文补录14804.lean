import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第三条（节选）　本办法所称公务员转任，是指公务员在同一职务层次、不同职位之间进行的转换岗位任职。
本法规术语与完整定义的双向比对
-/
def check_0f53aeecd945_3 : Rule :=
  ⟨"公务员转任", "公务员在同一职务层次、不同职位之间进行的转换岗位任职"⟩
theorem rule_0f53aeecd945_3 (e : Review) :
    assess check_0f53aeecd945_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f53aeecd945_3.term = .yes ∧
      ((e.description check_0f53aeecd945_3.meaning = .yes ∧ e.usage check_0f53aeecd945_3.term = .no) ∨
       (e.description check_0f53aeecd945_3.meaning = .no ∧ e.usage check_0f53aeecd945_3.term = .yes)) :=
  conflict_iff check_0f53aeecd945_3 e
example : tests check_0f53aeecd945_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
