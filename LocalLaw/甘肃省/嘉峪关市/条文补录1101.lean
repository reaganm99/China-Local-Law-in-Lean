import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第五十三条（节选）　住房和城乡建设主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准。
并列两项任务
-/
def check_7aabbf2f887c_53 : Rule := ⟨"住房和城乡建设主管部门", "发布住宅小区物业服务项目清单", "明确物业服务内容和标准", []⟩
theorem rule_7aabbf2f887c_53 (x : Record) :
    review check_7aabbf2f887c_53 x = .missing ↔ gap check_7aabbf2f887c_53 x :=
  missing_iff check_7aabbf2f887c_53 x
example : tests check_7aabbf2f887c_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
