import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第二十五条（节选）　市城乡建设部门依据相关技术规范在管廊及其周边区域划定安全保护范围和安全控制区，报经市人民政府批准后向社会公布，
报批后单项程序核对
-/
def check_fc1a75d9e9cf_25 : Rule := ⟨"市城乡建设部门依据相关技术规范在管廊及其周边区域划定安全保护范围和安全控制区，", "报经", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_fc1a75d9e9cf_25 (e : Evidence) : review check_fc1a75d9e9cf_25 e = .met ↔ inOrder check_fc1a75d9e9cf_25 e :=
  ordered_iff check_fc1a75d9e9cf_25 e
example : tests check_fc1a75d9e9cf_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十七条（节选）　市人民政府水行政主管部门负责制定全市的水量分配方案，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_87d5b40165a1_17 : Rule := ⟨"市人民政府水行政主管部门负责制定全市的水量分配方案，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_87d5b40165a1_17 (e : Evidence) : review check_87d5b40165a1_17 e = .met ↔ inOrder check_87d5b40165a1_17 e :=
  ordered_iff check_87d5b40165a1_17 e
example : tests check_87d5b40165a1_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第八条（节选）　市、县（区）人民政府水行政主管部门应当依据经济社会发展要求、水资源状况和上级节约用水规划，会同同级发展改革等有关部门编制节约用水规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_10aa276102e6_8 : Rule := ⟨"市、县（区）人民政府水行政主管部门应当依据经济社会发展要求、水资源状况和上级节约用水规划，会同同级发展改革等有关部门编制节约用水规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_10aa276102e6_8 (e : Evidence) : review check_10aa276102e6_8 e = .met ↔ inOrder check_10aa276102e6_8 e :=
  ordered_iff check_10aa276102e6_8 e
example : tests check_10aa276102e6_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
