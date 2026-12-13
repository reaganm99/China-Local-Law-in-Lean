import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十四条（节选）　本条例所称计划生育特殊家庭，是指独生子女发生伤残或者死亡、未再生育或者收养子女的家庭。
本法规术语与完整定义的双向比对
-/
def check_9d9c457ca49c_74 : Rule :=
  ⟨"计划生育特殊家庭", "独生子女发生伤残或者死亡、未再生育或者收养子女的家庭"⟩
theorem rule_9d9c457ca49c_74 (e : Review) :
    assess check_9d9c457ca49c_74 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9d9c457ca49c_74.term = .yes ∧
      ((e.description check_9d9c457ca49c_74.meaning = .yes ∧ e.usage check_9d9c457ca49c_74.term = .no) ∨
       (e.description check_9d9c457ca49c_74.meaning = .no ∧ e.usage check_9d9c457ca49c_74.term = .yes)) :=
  conflict_iff check_9d9c457ca49c_74 e
example : tests check_9d9c457ca49c_74 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
