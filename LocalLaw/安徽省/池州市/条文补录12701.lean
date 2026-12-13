import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第二条（节选）　本条例所称农村村民住房建设，是指农村村民申请宅基地新建住房或者对现有合法住房进行改建、扩建、重建。
本法规术语与完整定义的双向比对
-/
def check_ae117bee136b_2 : Rule :=
  ⟨"农村村民住房建设", "农村村民申请宅基地新建住房或者对现有合法住房进行改建、扩建、重建"⟩
theorem rule_ae117bee136b_2 (e : Review) :
    assess check_ae117bee136b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ae117bee136b_2.term = .yes ∧
      ((e.description check_ae117bee136b_2.meaning = .yes ∧ e.usage check_ae117bee136b_2.term = .no) ∨
       (e.description check_ae117bee136b_2.meaning = .no ∧ e.usage check_ae117bee136b_2.term = .yes)) :=
  conflict_iff check_ae117bee136b_2 e
example : tests check_ae117bee136b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二条（节选）　本条例所称的古建筑是指在本市行政区域内1949年以前的具有历史、艺术、科学价值，能够反映历史风貌和地方特色，并列入保护名录的各类建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_d8df5b731ae0_2 : Rule :=
  ⟨"古建筑", "在本市行政区域内1949年以前的具有历史、艺术、科学价值，能够反映历史风貌和地方特色，并列入保护名录的各类建筑物、构筑物"⟩
theorem rule_d8df5b731ae0_2 (e : Review) :
    assess check_d8df5b731ae0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d8df5b731ae0_2.term = .yes ∧
      ((e.description check_d8df5b731ae0_2.meaning = .yes ∧ e.usage check_d8df5b731ae0_2.term = .no) ∨
       (e.description check_d8df5b731ae0_2.meaning = .no ∧ e.usage check_d8df5b731ae0_2.term = .yes)) :=
  conflict_iff check_d8df5b731ae0_2 e
example : tests check_d8df5b731ae0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
