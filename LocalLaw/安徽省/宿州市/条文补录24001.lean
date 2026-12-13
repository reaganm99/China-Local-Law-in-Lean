import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第三十八条（节选）　本条例所称城镇绿化设施，是指城镇绿地内的亭、台、楼、廊、假山、花坛、景石、雕塑、桥、广场、亮化照明设施、监控设施、音乐设施、道路、护栏、座椅、标识牌等园林建筑物、构筑物以及健身和服务设施等。
地方文件明列术语与完整释义
-/
def check_1f22c159645e_38 : Rule :=
  ⟨"城镇绿化设施", "城镇绿地内的亭、台、楼、廊、假山、花坛、景石、雕塑、桥、广场、亮化照明设施、监控设施、音乐设施、道路、护栏、座椅、标识牌等园林建筑物、构筑物以及健身和服务设施等"⟩
theorem rule_1f22c159645e_38 (e : Review) :
    assess check_1f22c159645e_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f22c159645e_38.term = .yes ∧
      ((e.description check_1f22c159645e_38.meaning = .yes ∧ e.usage check_1f22c159645e_38.term = .no) ∨
       (e.description check_1f22c159645e_38.meaning = .no ∧ e.usage check_1f22c159645e_38.term = .yes)) :=
  conflict_iff check_1f22c159645e_38 e
example : tests check_1f22c159645e_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
