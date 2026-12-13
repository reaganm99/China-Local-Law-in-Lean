import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第八条（节选）　除法律法规另有规定外，优质阳春砂生产基地及周边保护距离内，不得新建、改建、扩建影响阳春砂生产环境的建设项目。
另有规定例外核对
-/
def check_d2e7cee29fa4_8 : Rule :=
  ⟨"除", "法律法规另有规定", "外，优质阳春砂生产基地及周边保护距离内，不得新建、改建、扩建影响阳春砂生产环境的建设项目", .law, [.regulation], false⟩
theorem rule_d2e7cee29fa4_8 (e : Evidence) :
    review check_d2e7cee29fa4_8 e = branch check_d2e7cee29fa4_8 ↔ matched check_d2e7cee29fa4_8 e :=
  branch_iff check_d2e7cee29fa4_8 e
example : tests check_d2e7cee29fa4_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第三十条（节选）　除法律法规另有规定外，在本市行政区域内，地理标志产品产地范围外砂仁的保护发展工作，参照本条例执行。
另有规定例外核对
-/
def check_d2e7cee29fa4_30 : Rule :=
  ⟨"除", "法律法规另有规定", "外，在本市行政区域内，地理标志产品产地范围外砂仁的保护发展工作，参照本条例执行", .law, [.regulation], false⟩
theorem rule_d2e7cee29fa4_30 (e : Evidence) :
    review check_d2e7cee29fa4_30 e = branch check_d2e7cee29fa4_30 ↔ matched check_d2e7cee29fa4_30 e :=
  branch_iff check_d2e7cee29fa4_30 e
example : tests check_d2e7cee29fa4_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
