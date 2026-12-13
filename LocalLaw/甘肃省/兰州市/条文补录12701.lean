import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第二条（节选）　本条例所称非道路移动机械，是指不在道路上行驶的以汽油或者柴油为燃料的工程机械。
本法规术语与完整定义的双向比对
-/
def check_cb1297de6897_2 : Rule :=
  ⟨"非道路移动机械", "不在道路上行驶的以汽油或者柴油为燃料的工程机械"⟩
theorem rule_cb1297de6897_2 (e : Review) :
    assess check_cb1297de6897_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cb1297de6897_2.term = .yes ∧
      ((e.description check_cb1297de6897_2.meaning = .yes ∧ e.usage check_cb1297de6897_2.term = .no) ∨
       (e.description check_cb1297de6897_2.meaning = .no ∧ e.usage check_cb1297de6897_2.term = .yes)) :=
  conflict_iff check_cb1297de6897_2 e
example : tests check_cb1297de6897_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第三十四条（节选）　本规定所称共享自行车，是指经营者以互联网技术为依托构建服务平台，为用户提供分时租赁服务的营运性自行车（含人力自行车和电动自行车）。
本法规术语与完整定义的双向比对
-/
def check_8e6dd975685d_34 : Rule :=
  ⟨"共享自行车", "经营者以互联网技术为依托构建服务平台，为用户提供分时租赁服务的营运性自行车（含人力自行车和电动自行车）"⟩
theorem rule_8e6dd975685d_34 (e : Review) :
    assess check_8e6dd975685d_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8e6dd975685d_34.term = .yes ∧
      ((e.description check_8e6dd975685d_34.meaning = .yes ∧ e.usage check_8e6dd975685d_34.term = .no) ∨
       (e.description check_8e6dd975685d_34.meaning = .no ∧ e.usage check_8e6dd975685d_34.term = .yes)) :=
  conflict_iff check_8e6dd975685d_34 e
example : tests check_8e6dd975685d_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十五条（节选）　本条例所称兰州牛肉拉面注册商标，是指经国家知识产权局商标局核准，兰州牛肉拉面行业协会持有的以“”图形作为标志的商品和服务商标。
本法规术语与完整定义的双向比对
-/
def check_738d7c8bed5c_45 : Rule :=
  ⟨"兰州牛肉拉面注册商标", "经国家知识产权局商标局核准，兰州牛肉拉面行业协会持有的以“”图形作为标志的商品和服务商标"⟩
theorem rule_738d7c8bed5c_45 (e : Review) :
    assess check_738d7c8bed5c_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_738d7c8bed5c_45.term = .yes ∧
      ((e.description check_738d7c8bed5c_45.meaning = .yes ∧ e.usage check_738d7c8bed5c_45.term = .no) ∨
       (e.description check_738d7c8bed5c_45.meaning = .no ∧ e.usage check_738d7c8bed5c_45.term = .yes)) :=
  conflict_iff check_738d7c8bed5c_45 e
example : tests check_738d7c8bed5c_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
