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

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第七十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5da7cfe53458_76 (published day : Nat) := reached published day
theorem rule_5da7cfe53458_76 (published d later : Nat) (h : check_5da7cfe53458_76 published d) (le : d ≤ later) :
    check_5da7cfe53458_76 published later := reached_later h le
example : ¬ check_5da7cfe53458_76 20240229 20240228 := by
  unfold check_5da7cfe53458_76 reached
  decide
example : check_5da7cfe53458_76 20240229 20240229 ∧ check_5da7cfe53458_76 20240229 20240301 := by
  unfold check_5da7cfe53458_76 reached
  decide

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第二十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4be78726363f_21 := reached 20160701
theorem rule_4be78726363f_21 (d : Nat) (h : check_4be78726363f_21 d) (later : Nat) (le : d ≤ later) :
    check_4be78726363f_21 later := reached_later h le
example : ¬ check_4be78726363f_21 20160630 ∧ check_4be78726363f_21 20160701 := by
  unfold check_4be78726363f_21 reached
  decide

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十六条（节选）　本办法自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d49ce57f65e5_36 := reached 20190701
theorem rule_d49ce57f65e5_36 (d : Nat) (h : check_d49ce57f65e5_36 d) (later : Nat) (le : d ≤ later) :
    check_d49ce57f65e5_36 later := reached_later h le
example : ¬ check_d49ce57f65e5_36 20190630 ∧ check_d49ce57f65e5_36 20190701 := by
  unfold check_d49ce57f65e5_36 reached
  decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06d3b005f081_53 (published day : Nat) := reached published day
theorem rule_06d3b005f081_53 (published d later : Nat) (h : check_06d3b005f081_53 published d) (le : d ≤ later) :
    check_06d3b005f081_53 published later := reached_later h le
example : ¬ check_06d3b005f081_53 20240229 20240228 := by
  unfold check_06d3b005f081_53 reached
  decide
example : check_06d3b005f081_53 20240229 20240229 ∧ check_06d3b005f081_53 20240229 20240301 := by
  unfold check_06d3b005f081_53 reached
  decide

end LocalLaw.Supplement
