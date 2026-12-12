import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第四条（节选）　自治州、吉木萨尔县人民政府应当加强北庭故城遗址的保护、管理和利用工作的领导，建立工作协调机制，研究解决工作中的重大问题。
并列三项任务
-/
def check_557ac8777303_4 : Rule := ⟨"自治州、吉木萨尔县人民政府", "加强北庭故城遗址的保护、管理和利用工作的领导", "建立工作协调机制", ["研究解决工作中的重大问题"]⟩
theorem rule_557ac8777303_4 (x : Record) :
    review check_557ac8777303_4 x = .missing ↔ gap check_557ac8777303_4 x :=
  missing_iff check_557ac8777303_4 x
example : tests check_557ac8777303_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十四条（节选）　天山天池风景名胜区范围内的村民委员会应当推动制定村规民约，引导村民共同维护天山天池风景名胜区的自然环境和营商环境。
并列两项任务
-/
def check_0ca042374963_24 : Rule := ⟨"天山天池风景名胜区范围内的村民委员会", "推动制定村规民约", "引导村民共同维护天山天池风景名胜区的自然环境和营商环境", []⟩
theorem rule_0ca042374963_24 (x : Record) :
    review check_0ca042374963_24 x = .missing ↔ gap check_0ca042374963_24 x :=
  missing_iff check_0ca042374963_24 x
example : tests check_0ca042374963_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
