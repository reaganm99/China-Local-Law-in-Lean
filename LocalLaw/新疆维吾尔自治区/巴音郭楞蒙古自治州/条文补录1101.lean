import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第九条（节选）　自治州人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_995ca5643240_9 : Rule := ⟨"自治州人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_995ca5643240_9 (x : Record) :
    review check_995ca5643240_9 x = .missing ↔ gap check_995ca5643240_9 x :=
  missing_iff check_995ca5643240_9 x
example : tests check_995ca5643240_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十二条（节选）　博斯腾湖周边县人民政府、焉耆垦区团（镇）及其相关部门应当采取措施，建立健全水生态保护和修复长效机制，加强日常维护管理，促进水生态功能的保护和修复，提高水体自然净化能力。
并列五项任务
-/
def check_a6f8fc744702_12 : Rule := ⟨"博斯腾湖周边县人民政府、焉耆垦区团（镇）及其相关部门", "采取措施", "建立健全水生态保护和修复长效机制", ["加强日常维护管理", "促进水生态功能的保护和修复", "提高水体自然净化能力"]⟩
theorem rule_a6f8fc744702_12 (x : Record) :
    review check_a6f8fc744702_12 x = .missing ↔ gap check_a6f8fc744702_12 x :=
  missing_iff check_a6f8fc744702_12 x
example : tests check_a6f8fc744702_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
