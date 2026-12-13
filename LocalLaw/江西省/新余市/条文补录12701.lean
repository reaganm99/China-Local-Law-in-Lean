import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十八条（节选）　本条例所称颐养之家设施，是指专门为居家老年人提供助餐、文体娱乐、日间照料和精神慰藉等公益性养老服务的房屋或者场所及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_0ea7872f2569_28 : Rule :=
  ⟨"颐养之家设施", "专门为居家老年人提供助餐、文体娱乐、日间照料和精神慰藉等公益性养老服务的房屋或者场所及其附属设施"⟩
theorem rule_0ea7872f2569_28 (e : Review) :
    assess check_0ea7872f2569_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ea7872f2569_28.term = .yes ∧
      ((e.description check_0ea7872f2569_28.meaning = .yes ∧ e.usage check_0ea7872f2569_28.term = .no) ∨
       (e.description check_0ea7872f2569_28.meaning = .no ∧ e.usage check_0ea7872f2569_28.term = .yes)) :=
  conflict_iff check_0ea7872f2569_28 e
example : tests check_0ea7872f2569_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
