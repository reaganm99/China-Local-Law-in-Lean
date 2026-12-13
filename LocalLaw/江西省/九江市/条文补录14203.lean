import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十三条（节选）　本条例所称电动车，是指以电力装置驱动的电动自行车、电动摩托车等二轮车辆以及三轮、四轮等低速电动车。
本法规术语与完整定义的双向比对
-/
def check_b8255bb92e67_23 : Rule :=
  ⟨"电动车", "以电力装置驱动的电动自行车、电动摩托车等二轮车辆以及三轮、四轮等低速电动车"⟩
theorem rule_b8255bb92e67_23 (e : Review) :
    assess check_b8255bb92e67_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b8255bb92e67_23.term = .yes ∧
      ((e.description check_b8255bb92e67_23.meaning = .yes ∧ e.usage check_b8255bb92e67_23.term = .no) ∨
       (e.description check_b8255bb92e67_23.meaning = .no ∧ e.usage check_b8255bb92e67_23.term = .yes)) :=
  conflict_iff check_b8255bb92e67_23 e
example : tests check_b8255bb92e67_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
