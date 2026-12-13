import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十六条（节选）　涟江流域内县级以上人民政府应当采取措施降低用水消耗，推广节水型器具，鼓励中水回用，提高用水效率；
并列四项任务
-/
def check_045539edf29e_26 : Rule := ⟨"涟江流域内县级以上人民政府", "采取措施降低用水消耗", "推广节水型器具", ["鼓励中水回用", "提高用水效率"]⟩
theorem rule_045539edf29e_26 (x : Record) :
    review check_045539edf29e_26 x = .missing ↔ gap check_045539edf29e_26 x :=
  missing_iff check_045539edf29e_26 x
example : tests check_045539edf29e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
