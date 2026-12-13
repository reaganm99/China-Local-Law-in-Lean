import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第三条（节选）　本条例所称餐厨废弃物，是指居民日常生活以外的餐厨废弃物产生单位在餐饮服务、集体供餐、食品生产加工等活动中产生的饮食剩余物、食品加工废料、过期食品和废弃食用油脂等废弃物。
本法规术语与完整定义的双向比对
-/
def check_da97ba154304_3 : Rule :=
  ⟨"餐厨废弃物", "居民日常生活以外的餐厨废弃物产生单位在餐饮服务、集体供餐、食品生产加工等活动中产生的饮食剩余物、食品加工废料、过期食品和废弃食用油脂等废弃物"⟩
theorem rule_da97ba154304_3 (e : Review) :
    assess check_da97ba154304_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_da97ba154304_3.term = .yes ∧
      ((e.description check_da97ba154304_3.meaning = .yes ∧ e.usage check_da97ba154304_3.term = .no) ∨
       (e.description check_da97ba154304_3.meaning = .no ∧ e.usage check_da97ba154304_3.term = .yes)) :=
  conflict_iff check_da97ba154304_3 e
example : tests check_da97ba154304_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
