import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第三条（节选）　本条例所称12345政务服务便民热线（以下称热线），是指市人民政府设立的由12345电话及配套设置的移动客户端、网站、微信等媒介共同组成的专门受理热线事项的服务平台。
地方用语在完整释义下的个案归类
-/
def check_7cec47f9997d_3 : Rule :=
  ⟨"12345政务服务便民热线（以下称热线）", "市人民政府设立的由12345电话及配套设置的移动客户端、网站、微信等媒介共同组成的专门受理热线事项的服务平台"⟩
theorem rule_7cec47f9997d_3 (e : Review) :
    assess check_7cec47f9997d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7cec47f9997d_3.term = .yes ∧
      ((e.description check_7cec47f9997d_3.meaning = .yes ∧ e.usage check_7cec47f9997d_3.term = .no) ∨
       (e.description check_7cec47f9997d_3.meaning = .no ∧ e.usage check_7cec47f9997d_3.term = .yes)) :=
  conflict_iff check_7cec47f9997d_3 e
example : tests check_7cec47f9997d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
