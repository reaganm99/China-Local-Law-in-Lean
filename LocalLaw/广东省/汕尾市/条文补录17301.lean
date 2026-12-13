import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三条（节选）　本条例所称红色资源，是指新民主主义革命时期，在海陆丰革命老区传播马克思列宁主义和中国共产党领导人民进行革命斗争留存下来的旧址、遗址、遗迹、文献资料和可移动实物，以及与新民主主义革命有关的纪念设施。
地方用语在完整释义下的个案归类
-/
def check_af3e5da15d36_3 : Rule :=
  ⟨"红色资源", "新民主主义革命时期，在海陆丰革命老区传播马克思列宁主义和中国共产党领导人民进行革命斗争留存下来的旧址、遗址、遗迹、文献资料和可移动实物，以及与新民主主义革命有关的纪念设施"⟩
theorem rule_af3e5da15d36_3 (e : Review) :
    assess check_af3e5da15d36_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_af3e5da15d36_3.term = .yes ∧
      ((e.description check_af3e5da15d36_3.meaning = .yes ∧ e.usage check_af3e5da15d36_3.term = .no) ∨
       (e.description check_af3e5da15d36_3.meaning = .no ∧ e.usage check_af3e5da15d36_3.term = .yes)) :=
  conflict_iff check_af3e5da15d36_3 e
example : tests check_af3e5da15d36_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
