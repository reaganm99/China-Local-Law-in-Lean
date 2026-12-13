import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第三条（节选）　本条例所称餐厨垃圾，是指从事食品加工、饮食服务、单位供餐、食品生产加工等活动的相关企业、公共机构或者个人（以下简称餐厨垃圾产生者），在生产经营活动中产生的食物残余、食品加工废料、废弃食用油脂、过期食品等废弃物。
地方用语在完整释义下的个案归类
-/
def check_e2ec6d5a174b_3 : Rule :=
  ⟨"餐厨垃圾", "从事食品加工、饮食服务、单位供餐、食品生产加工等活动的相关企业、公共机构或者个人（以下简称餐厨垃圾产生者），在生产经营活动中产生的食物残余、食品加工废料、废弃食用油脂、过期食品等废弃物"⟩
theorem rule_e2ec6d5a174b_3 (e : Review) :
    assess check_e2ec6d5a174b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2ec6d5a174b_3.term = .yes ∧
      ((e.description check_e2ec6d5a174b_3.meaning = .yes ∧ e.usage check_e2ec6d5a174b_3.term = .no) ∨
       (e.description check_e2ec6d5a174b_3.meaning = .no ∧ e.usage check_e2ec6d5a174b_3.term = .yes)) :=
  conflict_iff check_e2ec6d5a174b_3 e
example : tests check_e2ec6d5a174b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
