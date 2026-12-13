import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二条（节选）　本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_6e3f3fc1d996_2 : Rule :=
  ⟨"城市道路", "城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施"⟩
theorem rule_6e3f3fc1d996_2 (e : Review) :
    assess check_6e3f3fc1d996_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6e3f3fc1d996_2.term = .yes ∧
      ((e.description check_6e3f3fc1d996_2.meaning = .yes ∧ e.usage check_6e3f3fc1d996_2.term = .no) ∨
       (e.description check_6e3f3fc1d996_2.meaning = .no ∧ e.usage check_6e3f3fc1d996_2.term = .yes)) :=
  conflict_iff check_6e3f3fc1d996_2 e
example : tests check_6e3f3fc1d996_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
