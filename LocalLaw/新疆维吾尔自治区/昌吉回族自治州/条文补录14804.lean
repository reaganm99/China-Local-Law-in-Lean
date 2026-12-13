import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第三条（节选）　本条例所称的优质农产品，是指通过国家绿色食品认证、有机农产品认证、农产品地理标志登记，或开展良好农业规范认证和农产品全程质量控制技术体系试点的，从种植业、林果业等获得的初级食用农产品。
本法规术语与完整定义的双向比对
-/
def check_bc943311556c_3 : Rule :=
  ⟨"优质农产品", "通过国家绿色食品认证、有机农产品认证、农产品地理标志登记，或开展良好农业规范认证和农产品全程质量控制技术体系试点的，从种植业、林果业等获得的初级食用农产品"⟩
theorem rule_bc943311556c_3 (e : Review) :
    assess check_bc943311556c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc943311556c_3.term = .yes ∧
      ((e.description check_bc943311556c_3.meaning = .yes ∧ e.usage check_bc943311556c_3.term = .no) ∨
       (e.description check_bc943311556c_3.meaning = .no ∧ e.usage check_bc943311556c_3.term = .yes)) :=
  conflict_iff check_bc943311556c_3 e
example : tests check_bc943311556c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
