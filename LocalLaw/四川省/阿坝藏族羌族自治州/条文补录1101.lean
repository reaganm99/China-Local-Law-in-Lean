import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十六条（节选）　自治州各级国家机关、人民团体、企事业单位和其他组织应当推广普及藏文计算机软件，提升办公自动化水平。
并列两项任务
-/
def check_13bff76714e9_26 : Rule := ⟨"自治州各级国家机关、人民团体、企事业单位和其他组织", "推广普及藏文计算机软件", "提升办公自动化水平", []⟩
theorem rule_13bff76714e9_26 (x : Record) :
    review check_13bff76714e9_26 x = .missing ↔ gap check_13bff76714e9_26 x :=
  missing_iff check_13bff76714e9_26 x
example : tests check_13bff76714e9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十二条（节选）　自治州、县（市）人民政府应当加强藏语言文字工作，明确承担藏语言文字工作职责的机构，配备藏语言文字工作人员。
并列三项任务
-/
def check_13bff76714e9_32 : Rule := ⟨"自治州、县（市）人民政府", "加强藏语言文字工作", "明确承担藏语言文字工作职责的机构", ["配备藏语言文字工作人员"]⟩
theorem rule_13bff76714e9_32 (x : Record) :
    review check_13bff76714e9_32 x = .missing ↔ gap check_13bff76714e9_32 x :=
  missing_iff check_13bff76714e9_32 x
example : tests check_13bff76714e9_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
