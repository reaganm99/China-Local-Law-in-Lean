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

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第十三条（节选）　本规定自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_946038493011_13 (released day : Nat) := reached released day
theorem rule_946038493011_13 (released d later : Nat) (h : check_946038493011_13 released d) (le : d ≤ later) :
    check_946038493011_13 released later := reached_later h le
example : ¬ check_946038493011_13 20240229 20240228 := by
  unfold check_946038493011_13 reached
  decide
example : check_946038493011_13 20240229 20240229 ∧ check_946038493011_13 20240229 20240301 := by
  unfold check_946038493011_13 reached
  decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第四十二条（节选）　本办法自2020年5月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ba9e0822b7a_42 := reached 20200501
theorem rule_6ba9e0822b7a_42 (d : Nat) (h : check_6ba9e0822b7a_42 d) (later : Nat) (le : d ≤ later) :
    check_6ba9e0822b7a_42 later := reached_later h le
example : ¬ check_6ba9e0822b7a_42 20200430 ∧ check_6ba9e0822b7a_42 20200501 := by
  unfold check_6ba9e0822b7a_42 reached
  decide

end LocalLaw.Supplement
