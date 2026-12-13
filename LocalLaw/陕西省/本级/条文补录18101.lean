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

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第二十一条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91fc532e592d_21 (published day : Nat) := reached published day
theorem rule_91fc532e592d_21 (published d later : Nat) (h : check_91fc532e592d_21 published d) (le : d ≤ later) :
    check_91fc532e592d_21 published later := reached_later h le
example : ¬ check_91fc532e592d_21 20240229 20240228 := by
  unfold check_91fc532e592d_21 reached
  decide
example : check_91fc532e592d_21 20240229 20240229 ∧ check_91fc532e592d_21 20240229 20240301 := by
  unfold check_91fc532e592d_21 reached
  decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十九条（节选）　本规则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52d9ef2a5f71_59 (adopted day : Nat) := reached adopted day
theorem rule_52d9ef2a5f71_59 (adopted d later : Nat) (h : check_52d9ef2a5f71_59 adopted d) (le : d ≤ later) :
    check_52d9ef2a5f71_59 adopted later := reached_later h le
example : ¬ check_52d9ef2a5f71_59 20240229 20240228 := by
  unfold check_52d9ef2a5f71_59 reached
  decide
example : check_52d9ef2a5f71_59 20240229 20240229 ∧ check_52d9ef2a5f71_59 20240229 20240301 := by
  unfold check_52d9ef2a5f71_59 reached
  decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第四十五条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66410aa3f088_45 := reached 20141001
theorem rule_66410aa3f088_45 (d : Nat) (h : check_66410aa3f088_45 d) (later : Nat) (le : d ≤ later) :
    check_66410aa3f088_45 later := reached_later h le
example : ¬ check_66410aa3f088_45 20140930 ∧ check_66410aa3f088_45 20141001 := by
  unfold check_66410aa3f088_45 reached
  decide

end LocalLaw.Supplement
