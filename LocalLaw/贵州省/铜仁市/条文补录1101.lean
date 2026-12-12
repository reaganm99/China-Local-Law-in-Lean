import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第十八条（节选）　县、乡级人民政府和梵净山管理机构应当建立毗邻区域联防联控机制，加强森林防火宣传，完善火情监测预警体系，实行森林防火网格化管理。
并列四项任务
-/
def check_8ecb6571db9f_18 : Rule := ⟨"县、乡级人民政府和梵净山管理机构", "建立毗邻区域联防联控机制", "加强森林防火宣传", ["完善火情监测预警体系", "实行森林防火网格化管理"]⟩
theorem rule_8ecb6571db9f_18 (x : Record) :
    review check_8ecb6571db9f_18 x = .missing ↔ gap check_8ecb6571db9f_18 x :=
  missing_iff check_8ecb6571db9f_18 x
example : tests check_8ecb6571db9f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第三十三条（节选）　县、乡级人民政府应当加强梵净山乡村旅游经营者经营活动的监督管理，引导使用电能、液化气、沼气等清洁能源。
并列两项任务
-/
def check_8ecb6571db9f_33 : Rule := ⟨"县、乡级人民政府", "加强梵净山乡村旅游经营者经营活动的监督管理", "引导使用电能、液化气、沼气等清洁能源", []⟩
theorem rule_8ecb6571db9f_33 (x : Record) :
    review check_8ecb6571db9f_33 x = .missing ↔ gap check_8ecb6571db9f_33 x :=
  missing_iff check_8ecb6571db9f_33 x
example : tests check_8ecb6571db9f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第四条（节选）　市人民政府应当加强对非物质文化遗产保护工作的组织领导，完善体制机制和政策保障；
并列两项任务
-/
def check_98f66b22d8a6_4 : Rule := ⟨"市人民政府", "加强对非物质文化遗产保护工作的组织领导", "完善体制机制和政策保障", []⟩
theorem rule_98f66b22d8a6_4 (x : Record) :
    review check_98f66b22d8a6_4 x = .missing ↔ gap check_98f66b22d8a6_4 x :=
  missing_iff check_98f66b22d8a6_4 x
example : tests check_98f66b22d8a6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第六条（节选）　市、县级人民政府文化主管部门应当建立本级非物质文化遗产保护工作专家参与机制，组织专家参与非物质文化遗产调查、论证、评审、认定和研究等工作。
并列两项任务
-/
def check_98f66b22d8a6_6 : Rule := ⟨"市、县级人民政府文化主管部门", "建立本级非物质文化遗产保护工作专家参与机制", "组织专家参与非物质文化遗产调查、论证、评审、认定和研究等工作", []⟩
theorem rule_98f66b22d8a6_6 (x : Record) :
    review check_98f66b22d8a6_6 x = .missing ↔ gap check_98f66b22d8a6_6 x :=
  missing_iff check_98f66b22d8a6_6 x
example : tests check_98f66b22d8a6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
