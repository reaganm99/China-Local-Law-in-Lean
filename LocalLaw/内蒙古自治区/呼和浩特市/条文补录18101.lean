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

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十六条（节选）　本条例自2005年9月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc7e751185bc_36 := reached 20050901
theorem rule_fc7e751185bc_36 (d : Nat) (h : check_fc7e751185bc_36 d) (later : Nat) (le : d ≤ later) :
    check_fc7e751185bc_36 later := reached_later h le
example : ¬ check_fc7e751185bc_36 20050831 ∧ check_fc7e751185bc_36 20050901 := by
  unfold check_fc7e751185bc_36 reached
  decide

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第三十二条（节选）　本办法自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_267bdf562330_32 (released day : Nat) := reached released day
theorem rule_267bdf562330_32 (released d later : Nat) (h : check_267bdf562330_32 released d) (le : d ≤ later) :
    check_267bdf562330_32 released later := reached_later h le
example : ¬ check_267bdf562330_32 20240229 20240228 := by
  unfold check_267bdf562330_32 reached
  decide
example : check_267bdf562330_32 20240229 20240229 ∧ check_267bdf562330_32 20240229 20240301 := by
  unfold check_267bdf562330_32 reached
  decide

end LocalLaw.Supplement
