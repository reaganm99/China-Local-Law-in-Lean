import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十八条（节选）　本条例所称养老服务设施，是指专为老年人提供生活照料、康复护理、文体娱乐、精神慰藉、短期托养、紧急救援等服务的房屋、场地。
地方用语在完整释义下的个案归类
-/
def check_640fdb30557a_48 : Rule :=
  ⟨"养老服务设施", "专为老年人提供生活照料、康复护理、文体娱乐、精神慰藉、短期托养、紧急救援等服务的房屋、场地"⟩
theorem rule_640fdb30557a_48 (e : Review) :
    assess check_640fdb30557a_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_640fdb30557a_48.term = .yes ∧
      ((e.description check_640fdb30557a_48.meaning = .yes ∧ e.usage check_640fdb30557a_48.term = .no) ∨
       (e.description check_640fdb30557a_48.meaning = .no ∧ e.usage check_640fdb30557a_48.term = .yes)) :=
  conflict_iff check_640fdb30557a_48 e
example : tests check_640fdb30557a_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
