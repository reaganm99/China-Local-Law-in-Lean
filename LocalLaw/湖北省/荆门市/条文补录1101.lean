import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十五条（节选）　市人民政府应当组织住房、规划、城乡建设、市场监督管理等有关部门，编制既有住宅加装电梯工作指引和技术规范。
并列两项任务
-/
def check_4f107cc1857d_25 : Rule := ⟨"市人民政府", "组织住房、规划、城乡建设、市场监督管理等有关部门", "编制既有住宅加装电梯工作指引和技术规范", []⟩
theorem rule_4f107cc1857d_25 (x : Record) :
    review check_4f107cc1857d_25 x = .missing ↔ gap check_4f107cc1857d_25 x :=
  missing_iff check_4f107cc1857d_25 x
example : tests check_4f107cc1857d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十八条（节选）　县级以上人民政府应当加大财政投入，统筹相关资金用于沮漳河流域保护；
并列两项任务
-/
def check_ba0116bd5c90_48 : Rule := ⟨"县级以上人民政府", "加大财政投入", "统筹相关资金用于沮漳河流域保护", []⟩
theorem rule_ba0116bd5c90_48 (x : Record) :
    review check_ba0116bd5c90_48 x = .missing ↔ gap check_ba0116bd5c90_48 x :=
  missing_iff check_ba0116bd5c90_48 x
example : tests check_ba0116bd5c90_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十九条（节选）　县级以上人民政府应当组织生态环境、水行政等部门，定期开展沮漳河流域水环境风险调查评估和安全隐患排查；
并列两项任务
-/
def check_ba0116bd5c90_49 : Rule := ⟨"县级以上人民政府", "组织生态环境、水行政等部门", "定期开展沮漳河流域水环境风险调查评估和安全隐患排查", []⟩
theorem rule_ba0116bd5c90_49 (x : Record) :
    review check_ba0116bd5c90_49 x = .missing ↔ gap check_ba0116bd5c90_49 x :=
  missing_iff check_ba0116bd5c90_49 x
example : tests check_ba0116bd5c90_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
