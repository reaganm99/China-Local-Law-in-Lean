import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指采用公众易于理解、接受和参与的方式，普及科学技术知识，传播科学思想，弘扬科学精神，倡导科学方法，推广科学技术应用的活动。
地方用语在完整释义下的个案归类
-/
def check_c61c8de13d92_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解、接受和参与的方式，普及科学技术知识，传播科学思想，弘扬科学精神，倡导科学方法，推广科学技术应用的活动"⟩
theorem rule_c61c8de13d92_2 (e : Review) :
    assess check_c61c8de13d92_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c61c8de13d92_2.term = .yes ∧
      ((e.description check_c61c8de13d92_2.meaning = .yes ∧ e.usage check_c61c8de13d92_2.term = .no) ∨
       (e.description check_c61c8de13d92_2.meaning = .no ∧ e.usage check_c61c8de13d92_2.term = .yes)) :=
  conflict_iff check_c61c8de13d92_2 e
example : tests check_c61c8de13d92_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
