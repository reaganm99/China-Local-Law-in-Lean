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

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbf407120c28_67 (published day : Nat) := reached published day
theorem rule_bbf407120c28_67 (published d later : Nat) (h : check_bbf407120c28_67 published d) (le : d ≤ later) :
    check_bbf407120c28_67 published later := reached_later h le
example : ¬ check_bbf407120c28_67 20240229 20240228 := by
  unfold check_bbf407120c28_67 reached
  decide
example : check_bbf407120c28_67 20240229 20240229 ∧ check_bbf407120c28_67 20240229 20240301 := by
  unfold check_bbf407120c28_67 reached
  decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第五十九条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6fdfacb15a4_59 := reached 20220601
theorem rule_c6fdfacb15a4_59 (d : Nat) (h : check_c6fdfacb15a4_59 d) (later : Nat) (le : d ≤ later) :
    check_c6fdfacb15a4_59 later := reached_later h le
example : ¬ check_c6fdfacb15a4_59 20220531 ∧ check_c6fdfacb15a4_59 20220601 := by
  unfold check_c6fdfacb15a4_59 reached
  decide

end LocalLaw.Supplement
