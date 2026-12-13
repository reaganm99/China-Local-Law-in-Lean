import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第六十三条（节选）　本条例中共享车辆是指互联网租赁自行车、互联网租赁电动自行车。
条内完整释义与用语一致性
-/
def check_5d7f81370d13_63 : Rule :=
  ⟨"本条例中共享车辆", "互联网租赁自行车、互联网租赁电动自行车"⟩
theorem rule_5d7f81370d13_63 (e : Review) :
    assess check_5d7f81370d13_63 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d7f81370d13_63.term = .yes ∧
      ((e.description check_5d7f81370d13_63.meaning = .yes ∧ e.usage check_5d7f81370d13_63.term = .no) ∨
       (e.description check_5d7f81370d13_63.meaning = .no ∧ e.usage check_5d7f81370d13_63.term = .yes)) :=
  conflict_iff check_5d7f81370d13_63 e
example : tests check_5d7f81370d13_63 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
