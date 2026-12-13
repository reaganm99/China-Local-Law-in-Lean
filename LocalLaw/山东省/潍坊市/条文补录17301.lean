import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第五十二条（节选）　本条例所称公众聚集场所，是指学校、幼儿园、医院、机场、车站、客运码头、商场、体育场馆、展览馆、公园等场所。
地方用语在完整释义下的个案归类
-/
def check_fc4a37c559f5_52 : Rule :=
  ⟨"公众聚集场所", "学校、幼儿园、医院、机场、车站、客运码头、商场、体育场馆、展览馆、公园等场所"⟩
theorem rule_fc4a37c559f5_52 (e : Review) :
    assess check_fc4a37c559f5_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fc4a37c559f5_52.term = .yes ∧
      ((e.description check_fc4a37c559f5_52.meaning = .yes ∧ e.usage check_fc4a37c559f5_52.term = .no) ∨
       (e.description check_fc4a37c559f5_52.meaning = .no ∧ e.usage check_fc4a37c559f5_52.term = .yes)) :=
  conflict_iff check_fc4a37c559f5_52 e
example : tests check_fc4a37c559f5_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
