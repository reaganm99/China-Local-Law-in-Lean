import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第二条（节选）　本条例所称城市桥梁，是指市区内城市道路中的跨越水域或者陆域供车辆、行人通行的跨江河桥、立交桥、高架桥、人行天桥等建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_96d06283357f_2 : Rule :=
  ⟨"城市桥梁", "市区内城市道路中的跨越水域或者陆域供车辆、行人通行的跨江河桥、立交桥、高架桥、人行天桥等建（构）筑物"⟩
theorem rule_96d06283357f_2 (e : Review) :
    assess check_96d06283357f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_96d06283357f_2.term = .yes ∧
      ((e.description check_96d06283357f_2.meaning = .yes ∧ e.usage check_96d06283357f_2.term = .no) ∨
       (e.description check_96d06283357f_2.meaning = .no ∧ e.usage check_96d06283357f_2.term = .yes)) :=
  conflict_iff check_96d06283357f_2 e
example : tests check_96d06283357f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
