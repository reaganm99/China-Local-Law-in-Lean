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

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十六条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ec78885903d_76 := reached 20160401
theorem rule_7ec78885903d_76 (d : Nat) (h : check_7ec78885903d_76 d) (later : Nat) (le : d ≤ later) :
    check_7ec78885903d_76 later := reached_later h le
example : ¬ check_7ec78885903d_76 20160331 ∧ check_7ec78885903d_76 20160401 := by
  unfold check_7ec78885903d_76 reached
  decide

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第二十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50c6c4896d6c_20 := reached 20220501
theorem rule_50c6c4896d6c_20 (d : Nat) (h : check_50c6c4896d6c_20 d) (later : Nat) (le : d ≤ later) :
    check_50c6c4896d6c_20 later := reached_later h le
example : ¬ check_50c6c4896d6c_20 20220430 ∧ check_50c6c4896d6c_20 20220501 := by
  unfold check_50c6c4896d6c_20 reached
  decide

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第四十一条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_833ce8ac83b0_41 := reached 20210501
theorem rule_833ce8ac83b0_41 (d : Nat) (h : check_833ce8ac83b0_41 d) (later : Nat) (le : d ≤ later) :
    check_833ce8ac83b0_41 later := reached_later h le
example : ¬ check_833ce8ac83b0_41 20210430 ∧ check_833ce8ac83b0_41 20210501 := by
  unfold check_833ce8ac83b0_41 reached
  decide

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第三十三条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e609d94b809c_33 := reached 20230501
theorem rule_e609d94b809c_33 (d : Nat) (h : check_e609d94b809c_33 d) (later : Nat) (le : d ≤ later) :
    check_e609d94b809c_33 later := reached_later h le
example : ¬ check_e609d94b809c_33 20230430 ∧ check_e609d94b809c_33 20230501 := by
  unfold check_e609d94b809c_33 reached
  decide

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十八条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94e0c61a0ba0_18 := reached 20230501
theorem rule_94e0c61a0ba0_18 (d : Nat) (h : check_94e0c61a0ba0_18 d) (later : Nat) (le : d ≤ later) :
    check_94e0c61a0ba0_18 later := reached_later h le
example : ¬ check_94e0c61a0ba0_18 20230430 ∧ check_94e0c61a0ba0_18 20230501 := by
  unfold check_94e0c61a0ba0_18 reached
  decide

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二十四条（节选）　本条例自2019年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09a088c37066_24 := reached 20190501
theorem rule_09a088c37066_24 (d : Nat) (h : check_09a088c37066_24 d) (later : Nat) (le : d ≤ later) :
    check_09a088c37066_24 later := reached_later h le
example : ¬ check_09a088c37066_24 20190430 ∧ check_09a088c37066_24 20190501 := by
  unfold check_09a088c37066_24 reached
  decide

end LocalLaw.Supplement
