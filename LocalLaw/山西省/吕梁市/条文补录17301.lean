import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第二条（节选）　本条例所称横泉水库饮用水水源，是指在方山县境内北川河干流上建设的横泉水库集中式饮用水水源（以下简称水源），流域面积800平方公里。
地方用语在完整释义下的个案归类
-/
def check_d1f860fe7ac5_2 : Rule :=
  ⟨"横泉水库饮用水水源", "在方山县境内北川河干流上建设的横泉水库集中式饮用水水源（以下简称水源），流域面积800平方公里"⟩
theorem rule_d1f860fe7ac5_2 (e : Review) :
    assess check_d1f860fe7ac5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d1f860fe7ac5_2.term = .yes ∧
      ((e.description check_d1f860fe7ac5_2.meaning = .yes ∧ e.usage check_d1f860fe7ac5_2.term = .no) ∨
       (e.description check_d1f860fe7ac5_2.meaning = .no ∧ e.usage check_d1f860fe7ac5_2.term = .yes)) :=
  conflict_iff check_d1f860fe7ac5_2 e
example : tests check_d1f860fe7ac5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
