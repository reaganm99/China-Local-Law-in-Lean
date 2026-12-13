import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第七十条（节选）　本条例所称城市公共汽电车客运，是指在设区的市、县级人民政府确定的区域内使用符合国家标准的车辆和服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的一种客运方式。
本法规术语与完整定义的双向比对
-/
def check_58bf283e4050_70 : Rule :=
  ⟨"城市公共汽电车客运", "在设区的市、县级人民政府确定的区域内使用符合国家标准的车辆和服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的一种客运方式"⟩
theorem rule_58bf283e4050_70 (e : Review) :
    assess check_58bf283e4050_70 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_58bf283e4050_70.term = .yes ∧
      ((e.description check_58bf283e4050_70.meaning = .yes ∧ e.usage check_58bf283e4050_70.term = .no) ∨
       (e.description check_58bf283e4050_70.meaning = .no ∧ e.usage check_58bf283e4050_70.term = .yes)) :=
  conflict_iff check_58bf283e4050_70 e
example : tests check_58bf283e4050_70 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
