import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十九条（节选）　本条例所称历史建筑，是指经市、区（县）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_982e49a788dd_29 : Rule :=
  ⟨"历史建筑", "经市、区（县）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物"⟩
theorem rule_982e49a788dd_29 (e : Review) :
    assess check_982e49a788dd_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_982e49a788dd_29.term = .yes ∧
      ((e.description check_982e49a788dd_29.meaning = .yes ∧ e.usage check_982e49a788dd_29.term = .no) ∨
       (e.description check_982e49a788dd_29.meaning = .no ∧ e.usage check_982e49a788dd_29.term = .yes)) :=
  conflict_iff check_982e49a788dd_29 e
example : tests check_982e49a788dd_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
