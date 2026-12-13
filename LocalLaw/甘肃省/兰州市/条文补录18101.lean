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

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第四十四条（节选）　本办法自2012年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fa8fa7fea79_44 := reached 20120101
theorem rule_1fa8fa7fea79_44 (d : Nat) (h : check_1fa8fa7fea79_44 d) (later : Nat) (le : d ≤ later) :
    check_1fa8fa7fea79_44 later := reached_later h le
example : ¬ check_1fa8fa7fea79_44 20111231 ∧ check_1fa8fa7fea79_44 20120101 := by
  unfold check_1fa8fa7fea79_44 reached
  decide

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第十五条（节选）　本办法自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7995debe37b_15 (released day : Nat) := reached released day
theorem rule_b7995debe37b_15 (released d later : Nat) (h : check_b7995debe37b_15 released d) (le : d ≤ later) :
    check_b7995debe37b_15 released later := reached_later h le
example : ¬ check_b7995debe37b_15 20240229 20240228 := by
  unfold check_b7995debe37b_15 reached
  decide
example : check_b7995debe37b_15 20240229 20240229 ∧ check_b7995debe37b_15 20240229 20240301 := by
  unfold check_b7995debe37b_15 reached
  decide

end LocalLaw.Supplement
