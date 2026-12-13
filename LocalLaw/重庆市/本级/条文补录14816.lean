import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三条（节选）　本条例所称土地房屋权属登记，是指土地房屋登记机构依当事人申请或者依职权对集体土地所有权、土地使用权、房屋所有权、地役权、土地房屋抵押权等依法可以登记的土地房屋权利或者事项在不动产登记簿上予以记载的行为。
本法规术语与完整定义的双向比对
-/
def check_093e81c0475a_3 : Rule :=
  ⟨"土地房屋权属登记", "土地房屋登记机构依当事人申请或者依职权对集体土地所有权、土地使用权、房屋所有权、地役权、土地房屋抵押权等依法可以登记的土地房屋权利或者事项在不动产登记簿上予以记载的行为"⟩
theorem rule_093e81c0475a_3 (e : Review) :
    assess check_093e81c0475a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_093e81c0475a_3.term = .yes ∧
      ((e.description check_093e81c0475a_3.meaning = .yes ∧ e.usage check_093e81c0475a_3.term = .no) ∨
       (e.description check_093e81c0475a_3.meaning = .no ∧ e.usage check_093e81c0475a_3.term = .yes)) :=
  conflict_iff check_093e81c0475a_3 e
example : tests check_093e81c0475a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
