import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第二条（节选）　本条例所称乡村清洁，是指乡村生活垃圾和其他废弃物的投放、清扫、收集、转运、处理以及污水收集、处理等活动。
本法规术语与完整定义的双向比对
-/
def check_c0b764f00d2f_2 : Rule :=
  ⟨"乡村清洁", "乡村生活垃圾和其他废弃物的投放、清扫、收集、转运、处理以及污水收集、处理等活动"⟩
theorem rule_c0b764f00d2f_2 (e : Review) :
    assess check_c0b764f00d2f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c0b764f00d2f_2.term = .yes ∧
      ((e.description check_c0b764f00d2f_2.meaning = .yes ∧ e.usage check_c0b764f00d2f_2.term = .no) ∨
       (e.description check_c0b764f00d2f_2.meaning = .no ∧ e.usage check_c0b764f00d2f_2.term = .yes)) :=
  conflict_iff check_c0b764f00d2f_2 e
example : tests check_c0b764f00d2f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
