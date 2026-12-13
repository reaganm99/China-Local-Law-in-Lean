import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第二条（节选）　本条例所称餐厨垃圾，是指从事食品加工、餐饮服务、集体供餐活动的单位和个人（以下简称餐厨垃圾产生者）在餐饮经营活动过程中产生的食品加工废料、食物残余和废弃食用油脂等。
地方用语在完整释义下的个案归类
-/
def check_5d81d5b50af1_2 : Rule :=
  ⟨"餐厨垃圾", "从事食品加工、餐饮服务、集体供餐活动的单位和个人（以下简称餐厨垃圾产生者）在餐饮经营活动过程中产生的食品加工废料、食物残余和废弃食用油脂等"⟩
theorem rule_5d81d5b50af1_2 (e : Review) :
    assess check_5d81d5b50af1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d81d5b50af1_2.term = .yes ∧
      ((e.description check_5d81d5b50af1_2.meaning = .yes ∧ e.usage check_5d81d5b50af1_2.term = .no) ∨
       (e.description check_5d81d5b50af1_2.meaning = .no ∧ e.usage check_5d81d5b50af1_2.term = .yes)) :=
  conflict_iff check_5d81d5b50af1_2 e
example : tests check_5d81d5b50af1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
