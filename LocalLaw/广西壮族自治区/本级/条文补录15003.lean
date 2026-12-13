import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零九条（节选）　本条例所称“共用部位”，是指根据法律、法规和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位，主要包括住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、架空层、避难层等。
本法规术语与完整定义的双向比对
-/
def check_d2c63f5fc350_109 : Rule :=
  ⟨"“共用部位”", "根据法律、法规和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位，主要包括住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、架空层、避难层等"⟩
theorem rule_d2c63f5fc350_109 (e : Review) :
    assess check_d2c63f5fc350_109 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2c63f5fc350_109.term = .yes ∧
      ((e.description check_d2c63f5fc350_109.meaning = .yes ∧ e.usage check_d2c63f5fc350_109.term = .no) ∨
       (e.description check_d2c63f5fc350_109.meaning = .no ∧ e.usage check_d2c63f5fc350_109.term = .yes)) :=
  conflict_iff check_d2c63f5fc350_109 e
example : tests check_d2c63f5fc350_109 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
