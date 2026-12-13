import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第二条（节选）　本条例所称樟树港辣椒是指以湘阴县樟树镇入选湖南省种质资源库的辣椒品种为种源，按照樟树港辣椒种植生产技术规程，在樟树港辣椒产区种植和生产，椒果呈羊角形、果表有纵棱和皱褶，符合软糯清香等特征的辣椒。
本法规术语与完整定义的双向比对
-/
def check_fffe3d2c5382_2 : Rule :=
  ⟨"樟树港辣椒", "以湘阴县樟树镇入选湖南省种质资源库的辣椒品种为种源，按照樟树港辣椒种植生产技术规程，在樟树港辣椒产区种植和生产，椒果呈羊角形、果表有纵棱和皱褶，符合软糯清香等特征的辣椒"⟩
theorem rule_fffe3d2c5382_2 (e : Review) :
    assess check_fffe3d2c5382_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fffe3d2c5382_2.term = .yes ∧
      ((e.description check_fffe3d2c5382_2.meaning = .yes ∧ e.usage check_fffe3d2c5382_2.term = .no) ∨
       (e.description check_fffe3d2c5382_2.meaning = .no ∧ e.usage check_fffe3d2c5382_2.term = .yes)) :=
  conflict_iff check_fffe3d2c5382_2 e
example : tests check_fffe3d2c5382_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
