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

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第五十一条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5754e60f6ea6_51 := reached 20180501
theorem rule_5754e60f6ea6_51 (d : Nat) (h : check_5754e60f6ea6_51 d) (later : Nat) (le : d ≤ later) :
    check_5754e60f6ea6_51 later := reached_later h le
example : ¬ check_5754e60f6ea6_51 20180430 ∧ check_5754e60f6ea6_51 20180501 := by
  unfold check_5754e60f6ea6_51 reached
  decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第三十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9be2a5f6bec0_33 := reached 20171001
theorem rule_9be2a5f6bec0_33 (d : Nat) (h : check_9be2a5f6bec0_33 d) (later : Nat) (le : d ≤ later) :
    check_9be2a5f6bec0_33 later := reached_later h le
example : ¬ check_9be2a5f6bec0_33 20170930 ∧ check_9be2a5f6bec0_33 20171001 := by
  unfold check_9be2a5f6bec0_33 reached
  decide

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第二十三条（节选）　本规定自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb3c27fdc79d_23 := reached 20210101
theorem rule_cb3c27fdc79d_23 (d : Nat) (h : check_cb3c27fdc79d_23 d) (later : Nat) (le : d ≤ later) :
    check_cb3c27fdc79d_23 later := reached_later h le
example : ¬ check_cb3c27fdc79d_23 20201231 ∧ check_cb3c27fdc79d_23 20210101 := by
  unfold check_cb3c27fdc79d_23 reached
  decide

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第十二条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5d9c831fa02_12 := reached 20221101
theorem rule_e5d9c831fa02_12 (d : Nat) (h : check_e5d9c831fa02_12 d) (later : Nat) (le : d ≤ later) :
    check_e5d9c831fa02_12 later := reached_later h le
example : ¬ check_e5d9c831fa02_12 20221031 ∧ check_e5d9c831fa02_12 20221101 := by
  unfold check_e5d9c831fa02_12 reached
  decide

end LocalLaw.Supplement
