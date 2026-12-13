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

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f87f02e04862_29 (published day : Nat) := reached published day
theorem rule_f87f02e04862_29 (published d later : Nat) (h : check_f87f02e04862_29 published d) (le : d ≤ later) :
    check_f87f02e04862_29 published later := reached_later h le
example : ¬ check_f87f02e04862_29 20240229 20240228 := by
  unfold check_f87f02e04862_29 reached
  decide
example : check_f87f02e04862_29 20240229 20240229 ∧ check_f87f02e04862_29 20240229 20240301 := by
  unfold check_f87f02e04862_29 reached
  decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第五十三条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15b3136bd09d_53 := reached 20210801
theorem rule_15b3136bd09d_53 (d : Nat) (h : check_15b3136bd09d_53 d) (later : Nat) (le : d ≤ later) :
    check_15b3136bd09d_53 later := reached_later h le
example : ¬ check_15b3136bd09d_53 20210731 ∧ check_15b3136bd09d_53 20210801 := by
  unfold check_15b3136bd09d_53 reached
  decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b74a5cc24ea3_86 (published day : Nat) := reached published day
theorem rule_b74a5cc24ea3_86 (published d later : Nat) (h : check_b74a5cc24ea3_86 published d) (le : d ≤ later) :
    check_b74a5cc24ea3_86 published later := reached_later h le
example : ¬ check_b74a5cc24ea3_86 20240229 20240228 := by
  unfold check_b74a5cc24ea3_86 reached
  decide
example : check_b74a5cc24ea3_86 20240229 20240229 ∧ check_b74a5cc24ea3_86 20240229 20240301 := by
  unfold check_b74a5cc24ea3_86 reached
  decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第七十一条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0af3265117b0_71 := reached 20200301
theorem rule_0af3265117b0_71 (d : Nat) (h : check_0af3265117b0_71 d) (later : Nat) (le : d ≤ later) :
    check_0af3265117b0_71 later := reached_later h le
example : ¬ check_0af3265117b0_71 20200229 ∧ check_0af3265117b0_71 20200301 := by
  unfold check_0af3265117b0_71 reached
  decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第三十三条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61bfda2ad365_33 := reached 20170401
theorem rule_61bfda2ad365_33 (d : Nat) (h : check_61bfda2ad365_33 d) (later : Nat) (le : d ≤ later) :
    check_61bfda2ad365_33 later := reached_later h le
example : ¬ check_61bfda2ad365_33 20170331 ∧ check_61bfda2ad365_33 20170401 := by
  unfold check_61bfda2ad365_33 reached
  decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第四十一条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fac70c1f092_41 := reached 20180801
theorem rule_5fac70c1f092_41 (d : Nat) (h : check_5fac70c1f092_41 d) (later : Nat) (le : d ≤ later) :
    check_5fac70c1f092_41 later := reached_later h le
example : ¬ check_5fac70c1f092_41 20180731 ∧ check_5fac70c1f092_41 20180801 := by
  unfold check_5fac70c1f092_41 reached
  decide

end LocalLaw.Supplement
