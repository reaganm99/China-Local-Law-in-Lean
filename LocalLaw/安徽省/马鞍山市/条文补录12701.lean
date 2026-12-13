import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第三条（节选）　本条例所称健康影响评估，是指对拟出台的重大政策、拟决策的重大工程项目可能产生的健康影响进行分析评估，提出预防或者减轻不良健康影响的对策和措施的方法与制度。
本法规术语与完整定义的双向比对
-/
def check_7ec458a6a509_3 : Rule :=
  ⟨"健康影响评估", "对拟出台的重大政策、拟决策的重大工程项目可能产生的健康影响进行分析评估，提出预防或者减轻不良健康影响的对策和措施的方法与制度"⟩
theorem rule_7ec458a6a509_3 (e : Review) :
    assess check_7ec458a6a509_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7ec458a6a509_3.term = .yes ∧
      ((e.description check_7ec458a6a509_3.meaning = .yes ∧ e.usage check_7ec458a6a509_3.term = .no) ∨
       (e.description check_7ec458a6a509_3.meaning = .no ∧ e.usage check_7ec458a6a509_3.term = .yes)) :=
  conflict_iff check_7ec458a6a509_3 e
example : tests check_7ec458a6a509_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
