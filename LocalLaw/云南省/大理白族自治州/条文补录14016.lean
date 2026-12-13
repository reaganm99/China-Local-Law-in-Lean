import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第三条（节选）　本条例所称乡村清洁是指乡村垃圾、污水、废弃物等的收集处理和日常管理。
本法规术语与完整定义的双向比对
-/
def check_aa0fa60bb8b3_3 : Rule :=
  ⟨"乡村清洁", "乡村垃圾、污水、废弃物等的收集处理和日常管理"⟩
theorem rule_aa0fa60bb8b3_3 (e : Review) :
    assess check_aa0fa60bb8b3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aa0fa60bb8b3_3.term = .yes ∧
      ((e.description check_aa0fa60bb8b3_3.meaning = .yes ∧ e.usage check_aa0fa60bb8b3_3.term = .no) ∨
       (e.description check_aa0fa60bb8b3_3.meaning = .no ∧ e.usage check_aa0fa60bb8b3_3.term = .yes)) :=
  conflict_iff check_aa0fa60bb8b3_3 e
example : tests check_aa0fa60bb8b3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
