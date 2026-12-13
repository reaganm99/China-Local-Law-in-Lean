import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第三十七条（节选）　本条例所称传统建筑，是指使用传统材料、具有传统形制、运用传统工艺建造、建成年代较远并且具有一定历史、艺术、科学价值，能够反映特定历史风貌和地方特色，列入传统村落保护发展规划保护的建筑物和构筑物。
本法规术语与完整定义的双向比对
-/
def check_e9ff96859dd0_37 : Rule :=
  ⟨"传统建筑", "使用传统材料、具有传统形制、运用传统工艺建造、建成年代较远并且具有一定历史、艺术、科学价值，能够反映特定历史风貌和地方特色，列入传统村落保护发展规划保护的建筑物和构筑物"⟩
theorem rule_e9ff96859dd0_37 (e : Review) :
    assess check_e9ff96859dd0_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e9ff96859dd0_37.term = .yes ∧
      ((e.description check_e9ff96859dd0_37.meaning = .yes ∧ e.usage check_e9ff96859dd0_37.term = .no) ∨
       (e.description check_e9ff96859dd0_37.meaning = .no ∧ e.usage check_e9ff96859dd0_37.term = .yes)) :=
  conflict_iff check_e9ff96859dd0_37 e
example : tests check_e9ff96859dd0_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
