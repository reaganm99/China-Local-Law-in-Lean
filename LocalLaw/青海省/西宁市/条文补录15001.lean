import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第六十条（节选）　本条例所称非道路移动机械，是指装配有发动机的移动机械和可运输的工业设备。
本法规术语与完整定义的双向比对
-/
def check_28e72d5853b2_60 : Rule :=
  ⟨"非道路移动机械", "装配有发动机的移动机械和可运输的工业设备"⟩
theorem rule_28e72d5853b2_60 (e : Review) :
    assess check_28e72d5853b2_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28e72d5853b2_60.term = .yes ∧
      ((e.description check_28e72d5853b2_60.meaning = .yes ∧ e.usage check_28e72d5853b2_60.term = .no) ∨
       (e.description check_28e72d5853b2_60.meaning = .no ∧ e.usage check_28e72d5853b2_60.term = .yes)) :=
  conflict_iff check_28e72d5853b2_60 e
example : tests check_28e72d5853b2_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
