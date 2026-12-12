import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第八条（节选）　市水务行政主管部门应会同城市规划等部门，按照城市总体规划编制城市供水专项规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_59caad0b5898_8 : Rule := ⟨"市水务行政主管部门应会同城市规划等部门，按照城市总体规划编制城市供水专项规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_59caad0b5898_8 (e : Evidence) : review check_59caad0b5898_8 e = .met ↔ inOrder check_59caad0b5898_8 e :=
  ordered_iff check_59caad0b5898_8 e
example : tests check_59caad0b5898_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第九条（节选）　市节约用水行政管理部门根据城市用水规划，制定城市年度用水计划，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_e2be91c522d3_9 : Rule := ⟨"市节约用水行政管理部门根据城市用水规划，制定城市年度用水计划，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_e2be91c522d3_9 (e : Evidence) : review check_e2be91c522d3_9 e = .met ↔ inOrder check_e2be91c522d3_9 e :=
  ordered_iff check_e2be91c522d3_9 e
example : tests check_e2be91c522d3_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第七条（节选）　市城市道路照明设施行政管理部门应会同有关部门组织编制城市道路照明设施建设规划，按程序报市人民政府批准后实施。
报批后单项程序核对
-/
def check_8486c41c8afe_7 : Rule := ⟨"市城市道路照明设施行政管理部门应会同有关部门组织编制城市道路照明设施建设规划，按程序", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_8486c41c8afe_7 (e : Evidence) : review check_8486c41c8afe_7 e = .met ↔ inOrder check_8486c41c8afe_7 e :=
  ordered_iff check_8486c41c8afe_7 e
example : tests check_8486c41c8afe_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第八条（节选）　市水行政部门编制的全市节约用水规划报市人民政府批准后实施。
报批后单项程序核对
-/
def check_6ecc7719b904_8 : Rule := ⟨"市水行政部门编制的全市节约用水规划", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_6ecc7719b904_8 (e : Evidence) : review check_6ecc7719b904_8 e = .met ↔ inOrder check_6ecc7719b904_8 e :=
  ordered_iff check_6ecc7719b904_8 e
example : tests check_6ecc7719b904_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
