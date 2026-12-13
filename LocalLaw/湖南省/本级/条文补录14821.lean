import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者在志愿服务活动组织者的安排下自愿无偿服务社会和帮助他人的公益性行为。
本法规术语与完整定义的双向比对
-/
def check_5f2c037b88ce_3 : Rule :=
  ⟨"志愿服务", "志愿者在志愿服务活动组织者的安排下自愿无偿服务社会和帮助他人的公益性行为"⟩
theorem rule_5f2c037b88ce_3 (e : Review) :
    assess check_5f2c037b88ce_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5f2c037b88ce_3.term = .yes ∧
      ((e.description check_5f2c037b88ce_3.meaning = .yes ∧ e.usage check_5f2c037b88ce_3.term = .no) ∨
       (e.description check_5f2c037b88ce_3.meaning = .no ∧ e.usage check_5f2c037b88ce_3.term = .yes)) :=
  conflict_iff check_5f2c037b88ce_3 e
example : tests check_5f2c037b88ce_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
