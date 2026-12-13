import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第九条（节选）　计划的调整是指经市人民代表大会批准的国民经济和社会发展计划，在执行中因特殊情况需要对原批准计划中某些主要目标、重点项目和其他重要事项的部分变更。
条内完整释义与用语一致性
-/
def check_aec289d514b4_9 : Rule :=
  ⟨"计划的调整", "经市人民代表大会批准的国民经济和社会发展计划，在执行中因特殊情况需要对原批准计划中某些主要目标、重点项目和其他重要事项的部分变更"⟩
theorem rule_aec289d514b4_9 (e : Review) :
    assess check_aec289d514b4_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aec289d514b4_9.term = .yes ∧
      ((e.description check_aec289d514b4_9.meaning = .yes ∧ e.usage check_aec289d514b4_9.term = .no) ∨
       (e.description check_aec289d514b4_9.meaning = .no ∧ e.usage check_aec289d514b4_9.term = .yes)) :=
  conflict_iff check_aec289d514b4_9 e
example : tests check_aec289d514b4_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
