import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第三十条（节选）　本条例所称道路运输车辆是指道路旅客运输车辆、道路普通货物运输车辆、道路危险货物运输车辆，不包括总质量4500千克及以下普通货运车辆。
地方用语在完整释义下的个案归类
-/
def check_db33760e3529_30 : Rule :=
  ⟨"道路运输车辆", "道路旅客运输车辆、道路普通货物运输车辆、道路危险货物运输车辆，不包括总质量4500千克及以下普通货运车辆"⟩
theorem rule_db33760e3529_30 (e : Review) :
    assess check_db33760e3529_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db33760e3529_30.term = .yes ∧
      ((e.description check_db33760e3529_30.meaning = .yes ∧ e.usage check_db33760e3529_30.term = .no) ∨
       (e.description check_db33760e3529_30.meaning = .no ∧ e.usage check_db33760e3529_30.term = .yes)) :=
  conflict_iff check_db33760e3529_30 e
example : tests check_db33760e3529_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
