import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第二十九条（节选）　本条例所称公共绿地，是指向公众开放的各类公益性公园绿地、街旁绿地、道路绿地、广场绿地、河道绿地等。
本法规术语与完整定义的双向比对
-/
def check_ef31bf28e3d3_29 : Rule :=
  ⟨"公共绿地", "向公众开放的各类公益性公园绿地、街旁绿地、道路绿地、广场绿地、河道绿地等"⟩
theorem rule_ef31bf28e3d3_29 (e : Review) :
    assess check_ef31bf28e3d3_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ef31bf28e3d3_29.term = .yes ∧
      ((e.description check_ef31bf28e3d3_29.meaning = .yes ∧ e.usage check_ef31bf28e3d3_29.term = .no) ∨
       (e.description check_ef31bf28e3d3_29.meaning = .no ∧ e.usage check_ef31bf28e3d3_29.term = .yes)) :=
  conflict_iff check_ef31bf28e3d3_29 e
example : tests check_ef31bf28e3d3_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第二条（节选）　本条例所称的社区治理，是指在中国共产党的领导下，按照“市管社区”管理体制要求，以构建多元共治、设施完善、服务便捷、活力充盈、和谐幸福的社会生活共同体为目标，通过体制机制改革创新，深化政府职能转变、加强基层群众自治、引导社会力量参与，推动自治、法治、德治、智治融合，实现社区共建共治共享的活动。
本法规术语与完整定义的双向比对
-/
def check_54ff592ae76a_2 : Rule :=
  ⟨"社区治理", "在中国共产党的领导下，按照“市管社区”管理体制要求，以构建多元共治、设施完善、服务便捷、活力充盈、和谐幸福的社会生活共同体为目标，通过体制机制改革创新，深化政府职能转变、加强基层群众自治、引导社会力量参与，推动自治、法治、德治、智治融合，实现社区共建共治共享的活动"⟩
theorem rule_54ff592ae76a_2 (e : Review) :
    assess check_54ff592ae76a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54ff592ae76a_2.term = .yes ∧
      ((e.description check_54ff592ae76a_2.meaning = .yes ∧ e.usage check_54ff592ae76a_2.term = .no) ∨
       (e.description check_54ff592ae76a_2.meaning = .no ∧ e.usage check_54ff592ae76a_2.term = .yes)) :=
  conflict_iff check_54ff592ae76a_2 e
example : tests check_54ff592ae76a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
