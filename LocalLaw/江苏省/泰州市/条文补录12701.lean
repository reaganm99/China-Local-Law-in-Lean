import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第三条（节选）　本条例所称城市快速路，是指设有中央分隔带，全部或者部分采用立体交叉与控制出入，供车辆以较快速度行驶的道路、桥梁、隧道及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_1dec30e61c4c_3 : Rule :=
  ⟨"城市快速路", "设有中央分隔带，全部或者部分采用立体交叉与控制出入，供车辆以较快速度行驶的道路、桥梁、隧道及其附属设施"⟩
theorem rule_1dec30e61c4c_3 (e : Review) :
    assess check_1dec30e61c4c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1dec30e61c4c_3.term = .yes ∧
      ((e.description check_1dec30e61c4c_3.meaning = .yes ∧ e.usage check_1dec30e61c4c_3.term = .no) ∨
       (e.description check_1dec30e61c4c_3.meaning = .no ∧ e.usage check_1dec30e61c4c_3.term = .yes)) :=
  conflict_iff check_1dec30e61c4c_3 e
example : tests check_1dec30e61c4c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
