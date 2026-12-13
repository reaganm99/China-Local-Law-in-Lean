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

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十六条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48e279dddc45_56 := reached 20231101
theorem rule_48e279dddc45_56 (d : Nat) (h : check_48e279dddc45_56 d) (later : Nat) (le : d ≤ later) :
    check_48e279dddc45_56 later := reached_later h le
example : ¬ check_48e279dddc45_56 20231031 ∧ check_48e279dddc45_56 20231101 := by
  unfold check_48e279dddc45_56 reached
  decide

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第七十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d40e41838301_70 := reached 20160701
theorem rule_d40e41838301_70 (d : Nat) (h : check_d40e41838301_70 d) (later : Nat) (le : d ≤ later) :
    check_d40e41838301_70 later := reached_later h le
example : ¬ check_d40e41838301_70 20160630 ∧ check_d40e41838301_70 20160701 := by
  unfold check_d40e41838301_70 reached
  decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第四十九条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08783636acd4_49 := reached 20190301
theorem rule_08783636acd4_49 (d : Nat) (h : check_08783636acd4_49 d) (later : Nat) (le : d ≤ later) :
    check_08783636acd4_49 later := reached_later h le
example : ¬ check_08783636acd4_49 20190228 ∧ check_08783636acd4_49 20190301 := by
  unfold check_08783636acd4_49 reached
  decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第三十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_846b11b91c01_33 := reached 20171001
theorem rule_846b11b91c01_33 (d : Nat) (h : check_846b11b91c01_33 d) (later : Nat) (le : d ≤ later) :
    check_846b11b91c01_33 later := reached_later h le
example : ¬ check_846b11b91c01_33 20170930 ∧ check_846b11b91c01_33 20171001 := by
  unfold check_846b11b91c01_33 reached
  decide

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第十八条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdd9be111385_18 := reached 20220301
theorem rule_fdd9be111385_18 (d : Nat) (h : check_fdd9be111385_18 d) (later : Nat) (le : d ≤ later) :
    check_fdd9be111385_18 later := reached_later h le
example : ¬ check_fdd9be111385_18 20220228 ∧ check_fdd9be111385_18 20220301 := by
  unfold check_fdd9be111385_18 reached
  decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三十六条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53f7e8d3f7b3_36 := reached 20200601
theorem rule_53f7e8d3f7b3_36 (d : Nat) (h : check_53f7e8d3f7b3_36 d) (later : Nat) (le : d ≤ later) :
    check_53f7e8d3f7b3_36 later := reached_later h le
example : ¬ check_53f7e8d3f7b3_36 20200531 ∧ check_53f7e8d3f7b3_36 20200601 := by
  unfold check_53f7e8d3f7b3_36 reached
  decide

end LocalLaw.Supplement
