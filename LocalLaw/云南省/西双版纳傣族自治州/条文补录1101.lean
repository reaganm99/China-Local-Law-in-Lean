import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第七条（节选）　自治州、县（市）人民政府应当建立健全自然保护区生态保护补偿机制，落实生态保护补偿资金，促进生态环境建设。
并列三项任务
-/
def check_345e838f8ecd_7 : Rule := ⟨"自治州、县（市）人民政府", "建立健全自然保护区生态保护补偿机制", "落实生态保护补偿资金", ["促进生态环境建设"]⟩
theorem rule_345e838f8ecd_7 (x : Record) :
    review check_345e838f8ecd_7 x = .missing ↔ gap check_345e838f8ecd_7 x :=
  missing_iff check_345e838f8ecd_7 x
example : tests check_345e838f8ecd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
