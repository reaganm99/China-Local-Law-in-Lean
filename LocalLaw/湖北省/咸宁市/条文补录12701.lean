import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三条（节选）　本条例所称古民居，是指建于1911年以前，具有地域文化特色和历史、艺术、科学价值的民宅，以及祠堂、牌坊、亭、台、楼、阁等建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_d2cb3a6c9dc7_3 : Rule :=
  ⟨"古民居", "建于1911年以前，具有地域文化特色和历史、艺术、科学价值的民宅，以及祠堂、牌坊、亭、台、楼、阁等建筑物、构筑物"⟩
theorem rule_d2cb3a6c9dc7_3 (e : Review) :
    assess check_d2cb3a6c9dc7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2cb3a6c9dc7_3.term = .yes ∧
      ((e.description check_d2cb3a6c9dc7_3.meaning = .yes ∧ e.usage check_d2cb3a6c9dc7_3.term = .no) ∨
       (e.description check_d2cb3a6c9dc7_3.meaning = .no ∧ e.usage check_d2cb3a6c9dc7_3.term = .yes)) :=
  conflict_iff check_d2cb3a6c9dc7_3 e
example : tests check_d2cb3a6c9dc7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第三条（节选）　本条例所称城区山体，是指市、县（市）城市规划区内的自然山脉和山地。
本法规术语与完整定义的双向比对
-/
def check_a8a6ce332521_3 : Rule :=
  ⟨"城区山体", "市、县（市）城市规划区内的自然山脉和山地"⟩
theorem rule_a8a6ce332521_3 (e : Review) :
    assess check_a8a6ce332521_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a8a6ce332521_3.term = .yes ∧
      ((e.description check_a8a6ce332521_3.meaning = .yes ∧ e.usage check_a8a6ce332521_3.term = .no) ∨
       (e.description check_a8a6ce332521_3.meaning = .no ∧ e.usage check_a8a6ce332521_3.term = .yes)) :=
  conflict_iff check_a8a6ce332521_3 e
example : tests check_a8a6ce332521_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
