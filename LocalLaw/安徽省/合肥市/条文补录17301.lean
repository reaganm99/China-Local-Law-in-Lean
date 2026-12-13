import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第三条（节选）　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_e29b95f24a95_3 : Rule :=
  ⟨"生活垃圾", "在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_e29b95f24a95_3 (e : Review) :
    assess check_e29b95f24a95_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e29b95f24a95_3.term = .yes ∧
      ((e.description check_e29b95f24a95_3.meaning = .yes ∧ e.usage check_e29b95f24a95_3.term = .no) ∨
       (e.description check_e29b95f24a95_3.meaning = .no ∧ e.usage check_e29b95f24a95_3.term = .yes)) :=
  conflict_iff check_e29b95f24a95_3 e
example : tests check_e29b95f24a95_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指以公众易于理解、接受和参与的方式，普及科学技术知识、弘扬科学精神、传播科学思想、倡导科学方法的工作和活动。
地方用语在完整释义下的个案归类
-/
def check_b98b59b26b32_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "以公众易于理解、接受和参与的方式，普及科学技术知识、弘扬科学精神、传播科学思想、倡导科学方法的工作和活动"⟩
theorem rule_b98b59b26b32_2 (e : Review) :
    assess check_b98b59b26b32_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b98b59b26b32_2.term = .yes ∧
      ((e.description check_b98b59b26b32_2.meaning = .yes ∧ e.usage check_b98b59b26b32_2.term = .no) ∨
       (e.description check_b98b59b26b32_2.meaning = .no ∧ e.usage check_b98b59b26b32_2.term = .yes)) :=
  conflict_iff check_b98b59b26b32_2 e
example : tests check_b98b59b26b32_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
