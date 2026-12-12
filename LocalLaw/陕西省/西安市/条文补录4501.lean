import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第四条（节选）　资源规划主管部门应当会同财政部门，根据国民经济和社会发展规划、土地利用总体规划、城市总体规划、产业政策和土地市场供需状况，科学合理地编制年度土地储备计划，报经同级人民政府批准后实施。
报批后单项程序核对
-/
def check_24c136789d16_4 : Rule := ⟨"资源规划主管部门应当会同财政部门，根据国民经济和社会发展规划、土地利用总体规划、城市总体规划、产业政策和土地市场供需状况，科学合理地编制年度土地储备计划，", "报经", "同级人民政府", .approval, .implement, none⟩
theorem rule_24c136789d16_4 (e : Evidence) : review check_24c136789d16_4 e = .met ↔ inOrder check_24c136789d16_4 e :=
  ordered_iff check_24c136789d16_4 e
example : tests check_24c136789d16_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十四条（节选）　市生态环境主管部门会同发改、水行政、城管、农业等部门，根据本市水污染物排放总量控制指标，制定水污染物排放总量分解方案和削减计划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_13c7196527c7_14 : Rule := ⟨"市生态环境主管部门会同发改、水行政、城管、农业等部门，根据本市水污染物排放总量控制指标，制定水污染物排放总量分解方案和削减计划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_13c7196527c7_14 (e : Evidence) : review check_13c7196527c7_14 e = .met ↔ inOrder check_13c7196527c7_14 e :=
  ordered_iff check_13c7196527c7_14 e
example : tests check_13c7196527c7_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十八条（节选）　在重点保护区、一般保护区的行政村，由镇人民政府、街道办事处组织编制实用性村庄规划，报相关区县人民政府批准后公布实施。
报批后两项程序核对
-/
def check_d3c2dd0ec7f5_68 : Rule := ⟨"在重点保护区、一般保护区的行政村，由镇人民政府、街道办事处组织编制实用性村庄规划，", "报", "相关区县人民政府", .approval, .publish, some .implement⟩
theorem rule_d3c2dd0ec7f5_68 (e : Evidence) : review check_d3c2dd0ec7f5_68 e = .met ↔ inOrder check_d3c2dd0ec7f5_68 e :=
  ordered_iff check_d3c2dd0ec7f5_68 e
example : tests check_d3c2dd0ec7f5_68 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
