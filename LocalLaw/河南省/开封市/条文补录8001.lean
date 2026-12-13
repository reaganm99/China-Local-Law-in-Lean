import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十九条（节选）　除法律、法规另有规定外，市、县、区人民政府及其有关部门签发的电子证照应当向市电子证照库实时归集，确保数据完整、准确。
另有规定例外核对
-/
def check_d65569935e14_19 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市、县、区人民政府及其有关部门签发的电子证照应当向市电子证照库实时归集，确保数据完整、准确", .law, [.regulation], false⟩
theorem rule_d65569935e14_19 (e : Evidence) :
    review check_d65569935e14_19 e = branch check_d65569935e14_19 ↔ matched check_d65569935e14_19 e :=
  branch_iff check_d65569935e14_19 e
example : tests check_d65569935e14_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十八条（节选）　除法律、法规另有规定外，同一行政执法部门实施的多项涉企行政检查能够合并进行的，应当合并进行；
另有规定例外核对
-/
def check_d65569935e14_28 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同一行政执法部门实施的多项涉企行政检查能够合并进行的，应当合并进行", .law, [.regulation], false⟩
theorem rule_d65569935e14_28 (e : Evidence) :
    review check_d65569935e14_28 e = branch check_d65569935e14_28 ↔ matched check_d65569935e14_28 e :=
  branch_iff check_d65569935e14_28 e
example : tests check_d65569935e14_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
