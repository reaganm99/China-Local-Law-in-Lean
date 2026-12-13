import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十六条（节选）　除法律法规另有规定外，在平遥县行政区域内未按照地理标志产品平遥牛肉国家标准生产的牛肉类酱卤肉制品的保护和发展工作，参照本条例执行。
另有规定例外核对
-/
def check_57375bba726f_26 : Rule :=
  ⟨"除", "法律法规另有规定", "外，在平遥县行政区域内未按照地理标志产品平遥牛肉国家标准生产的牛肉类酱卤肉制品的保护和发展工作，参照本条例执行", .law, [.regulation], false⟩
theorem rule_57375bba726f_26 (e : Evidence) :
    review check_57375bba726f_26 e = branch check_57375bba726f_26 ↔ matched check_57375bba726f_26 e :=
  branch_iff check_57375bba726f_26 e
example : tests check_57375bba726f_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
