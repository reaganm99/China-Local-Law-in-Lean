import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强公共厕所建设工作，完善以公共财政为主导的环境卫生基础设施建设投融资机制，鼓励社会资金和社会力量参与公共厕所建设和管理。
并列三项任务
-/
def check_d944cdefc289_26 : Rule := ⟨"市、县（市、区）人民政府", "加强公共厕所建设工作", "完善以公共财政为主导的环境卫生基础设施建设投融资机制", ["鼓励社会资金和社会力量参与公共厕所建设和管理"]⟩
theorem rule_d944cdefc289_26 (x : Record) :
    review check_d944cdefc289_26 x = .missing ↔ gap check_d944cdefc289_26 x :=
  missing_iff check_d944cdefc289_26 x
example : tests check_d944cdefc289_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
