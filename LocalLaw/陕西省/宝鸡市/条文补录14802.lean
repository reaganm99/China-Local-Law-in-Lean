import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第二条（节选）　本条例所称餐厨废弃物是指从事餐饮服务、集体供餐、食品加工、屠宰加工等活动的单位和个人，在生产和经营过程中产生的食物残余、食品废料、过期食品、屠宰加工废料和废弃食用油脂等废弃物。
本法规术语与完整定义的双向比对
-/
def check_61bfda2ad365_2 : Rule :=
  ⟨"餐厨废弃物", "从事餐饮服务、集体供餐、食品加工、屠宰加工等活动的单位和个人，在生产和经营过程中产生的食物残余、食品废料、过期食品、屠宰加工废料和废弃食用油脂等废弃物"⟩
theorem rule_61bfda2ad365_2 (e : Review) :
    assess check_61bfda2ad365_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_61bfda2ad365_2.term = .yes ∧
      ((e.description check_61bfda2ad365_2.meaning = .yes ∧ e.usage check_61bfda2ad365_2.term = .no) ∨
       (e.description check_61bfda2ad365_2.meaning = .no ∧ e.usage check_61bfda2ad365_2.term = .yes)) :=
  conflict_iff check_61bfda2ad365_2 e
example : tests check_61bfda2ad365_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
