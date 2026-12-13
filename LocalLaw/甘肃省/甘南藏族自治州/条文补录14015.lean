import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、公共产品、文化活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_0d34c929c5ad_2 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、公共产品、文化活动以及其他相关服务"⟩
theorem rule_0d34c929c5ad_2 (e : Review) :
    assess check_0d34c929c5ad_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0d34c929c5ad_2.term = .yes ∧
      ((e.description check_0d34c929c5ad_2.meaning = .yes ∧ e.usage check_0d34c929c5ad_2.term = .no) ∨
       (e.description check_0d34c929c5ad_2.meaning = .no ∧ e.usage check_0d34c929c5ad_2.term = .yes)) :=
  conflict_iff check_0d34c929c5ad_2 e
example : tests check_0d34c929c5ad_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二条（节选）　本条例所称洮河流域，是指自治州行政区域内洮河干流、支流、湖泊、水库的集水区域所涉及的碌曲、夏河、合作、卓尼、临潭县（市）级行政区域。
本法规术语与完整定义的双向比对
-/
def check_276f5d20afaa_2 : Rule :=
  ⟨"洮河流域", "自治州行政区域内洮河干流、支流、湖泊、水库的集水区域所涉及的碌曲、夏河、合作、卓尼、临潭县（市）级行政区域"⟩
theorem rule_276f5d20afaa_2 (e : Review) :
    assess check_276f5d20afaa_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_276f5d20afaa_2.term = .yes ∧
      ((e.description check_276f5d20afaa_2.meaning = .yes ∧ e.usage check_276f5d20afaa_2.term = .no) ∨
       (e.description check_276f5d20afaa_2.meaning = .no ∧ e.usage check_276f5d20afaa_2.term = .yes)) :=
  conflict_iff check_276f5d20afaa_2 e
example : tests check_276f5d20afaa_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
