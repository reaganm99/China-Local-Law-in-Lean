import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第八十条（节选）　本条例所称电力市场主体，是指电力生产企业、供电企业、售电公司、用户等通过市场化方式开展电力交易的主体。
本法规术语与完整定义的双向比对
-/
def check_db3c70e51283_80 : Rule :=
  ⟨"电力市场主体", "电力生产企业、供电企业、售电公司、用户等通过市场化方式开展电力交易的主体"⟩
theorem rule_db3c70e51283_80 (e : Review) :
    assess check_db3c70e51283_80 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db3c70e51283_80.term = .yes ∧
      ((e.description check_db3c70e51283_80.meaning = .yes ∧ e.usage check_db3c70e51283_80.term = .no) ∨
       (e.description check_db3c70e51283_80.meaning = .no ∧ e.usage check_db3c70e51283_80.term = .yes)) :=
  conflict_iff check_db3c70e51283_80 e
example : tests check_db3c70e51283_80 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
