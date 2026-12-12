import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第十二条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排。
拟列入年度立法计划的立法项目，应当开展立法项目评估。根据立法项目评估情况，提出年度立法计划草案。
有下列情形之一的，不予列入年度立法计划：
（一）不属于自治州立法权限的；
（二）立法时机不成熟的；
（三）拟设定的主要内容不符合广大人民群众切身利益的；
（四）有其他重大原因可能影响立法项目完成的。
任一情形 · 「有下列情形之一的，不予列入年度立法计划：」
-/
def check_820c4fada633_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_820c4fada633_12 (x1 x2 x3 x4 : Bool) :
    check_820c4fada633_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_820c4fada633_12, and_assoc]
example : (check_820c4fada633_12 false false false false, check_820c4fada633_12 false false false true, check_820c4fada633_12 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
