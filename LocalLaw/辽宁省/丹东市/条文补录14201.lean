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

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第八十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ceb1fe453721_80 (published day : Nat) := reached published day
theorem rule_ceb1fe453721_80 (published d later : Nat) (h : check_ceb1fe453721_80 published d) (le : d ≤ later) :
    check_ceb1fe453721_80 published later := reached_later h le
example : ¬ check_ceb1fe453721_80 20240229 20240228 := by
  unfold check_ceb1fe453721_80 reached
  decide
example : check_ceb1fe453721_80 20240229 20240229 ∧ check_ceb1fe453721_80 20240229 20240301 := by
  unfold check_ceb1fe453721_80 reached
  decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62d3c5eccecc_70 (published day : Nat) := reached published day
theorem rule_62d3c5eccecc_70 (published d later : Nat) (h : check_62d3c5eccecc_70 published d) (le : d ≤ later) :
    check_62d3c5eccecc_70 published later := reached_later h le
example : ¬ check_62d3c5eccecc_70 20240229 20240228 := by
  unfold check_62d3c5eccecc_70 reached
  decide
example : check_62d3c5eccecc_70 20240229 20240229 ∧ check_62d3c5eccecc_70 20240229 20240301 := by
  unfold check_62d3c5eccecc_70 reached
  decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第三十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78f27b9850b9_36 := reached 20200501
theorem rule_78f27b9850b9_36 (d : Nat) (h : check_78f27b9850b9_36 d) (later : Nat) (le : d ≤ later) :
    check_78f27b9850b9_36 later := reached_later h le
example : ¬ check_78f27b9850b9_36 20200430 ∧ check_78f27b9850b9_36 20200501 := by
  unfold check_78f27b9850b9_36 reached
  decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第六十一条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afed4ad3c930_61 := reached 20191001
theorem rule_afed4ad3c930_61 (d : Nat) (h : check_afed4ad3c930_61 d) (later : Nat) (le : d ≤ later) :
    check_afed4ad3c930_61 later := reached_later h le
example : ¬ check_afed4ad3c930_61 20190930 ∧ check_afed4ad3c930_61 20191001 := by
  unfold check_afed4ad3c930_61 reached
  decide

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第二十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_402e035083e1_25 := reached 20170301
theorem rule_402e035083e1_25 (d : Nat) (h : check_402e035083e1_25 d) (later : Nat) (le : d ≤ later) :
    check_402e035083e1_25 later := reached_later h le
example : ¬ check_402e035083e1_25 20170228 ∧ check_402e035083e1_25 20170301 := by
  unfold check_402e035083e1_25 reached
  decide

end LocalLaw.Supplement
