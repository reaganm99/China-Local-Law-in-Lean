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

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第四十条（节选）　本办法自公布之日起施行，
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a7ff8c618e2_40 (published day : Nat) := reached published day
theorem rule_4a7ff8c618e2_40 (published d later : Nat) (h : check_4a7ff8c618e2_40 published d) (le : d ≤ later) :
    check_4a7ff8c618e2_40 published later := reached_later h le
example : ¬ check_4a7ff8c618e2_40 20240229 20240228 := by
  unfold check_4a7ff8c618e2_40 reached
  decide
example : check_4a7ff8c618e2_40 20240229 20240229 ∧ check_4a7ff8c618e2_40 20240229 20240301 := by
  unfold check_4a7ff8c618e2_40 reached
  decide

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十七条（节选）　本规定自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d20e7b2c661_27 (adopted day : Nat) := reached adopted day
theorem rule_1d20e7b2c661_27 (adopted d later : Nat) (h : check_1d20e7b2c661_27 adopted d) (le : d ≤ later) :
    check_1d20e7b2c661_27 adopted later := reached_later h le
example : ¬ check_1d20e7b2c661_27 20240229 20240228 := by
  unfold check_1d20e7b2c661_27 reached
  decide
example : check_1d20e7b2c661_27 20240229 20240229 ∧ check_1d20e7b2c661_27 20240229 20240301 := by
  unfold check_1d20e7b2c661_27 reached
  decide

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十八条（节选）　本规定自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65abac0ec069_28 (adopted day : Nat) := reached adopted day
theorem rule_65abac0ec069_28 (adopted d later : Nat) (h : check_65abac0ec069_28 adopted d) (le : d ≤ later) :
    check_65abac0ec069_28 adopted later := reached_later h le
example : ¬ check_65abac0ec069_28 20240229 20240228 := by
  unfold check_65abac0ec069_28 reached
  decide
example : check_65abac0ec069_28 20240229 20240229 ∧ check_65abac0ec069_28 20240229 20240301 := by
  unfold check_65abac0ec069_28 reached
  decide

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第二十条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2301ab315eea_20 (published day : Nat) := reached published day
theorem rule_2301ab315eea_20 (published d later : Nat) (h : check_2301ab315eea_20 published d) (le : d ≤ later) :
    check_2301ab315eea_20 published later := reached_later h le
example : ¬ check_2301ab315eea_20 20240229 20240228 := by
  unfold check_2301ab315eea_20 reached
  decide
example : check_2301ab315eea_20 20240229 20240229 ∧ check_2301ab315eea_20 20240229 20240301 := by
  unfold check_2301ab315eea_20 reached
  decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十九条（节选）　本办法自公布之日起施行，
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49adac10ca29_29 (published day : Nat) := reached published day
theorem rule_49adac10ca29_29 (published d later : Nat) (h : check_49adac10ca29_29 published d) (le : d ≤ later) :
    check_49adac10ca29_29 published later := reached_later h le
example : ¬ check_49adac10ca29_29 20240229 20240228 := by
  unfold check_49adac10ca29_29 reached
  decide
example : check_49adac10ca29_29 20240229 20240229 ∧ check_49adac10ca29_29 20240229 20240301 := by
  unfold check_49adac10ca29_29 reached
  decide

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第五十条（节选）　本条例自一九九七年十月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b963c3a0416f_50 := reached 19971001
theorem rule_b963c3a0416f_50 (d : Nat) (h : check_b963c3a0416f_50 d) (later : Nat) (le : d ≤ later) :
    check_b963c3a0416f_50 later := reached_later h le
example : ¬ check_b963c3a0416f_50 19970930 ∧ check_b963c3a0416f_50 19971001 := by
  unfold check_b963c3a0416f_50 reached
  decide

end LocalLaw.Supplement
