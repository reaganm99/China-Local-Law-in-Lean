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

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第二十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3c4a32e9515_22 := reached 20190101
theorem rule_f3c4a32e9515_22 (d : Nat) (h : check_f3c4a32e9515_22 d) (later : Nat) (le : d ≤ later) :
    check_f3c4a32e9515_22 later := reached_later h le
example : ¬ check_f3c4a32e9515_22 20181231 ∧ check_f3c4a32e9515_22 20190101 := by
  unfold check_f3c4a32e9515_22 reached
  decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第七十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84393de6381b_71 := reached 20160701
theorem rule_84393de6381b_71 (d : Nat) (h : check_84393de6381b_71 d) (later : Nat) (le : d ≤ later) :
    check_84393de6381b_71 later := reached_later h le
example : ¬ check_84393de6381b_71 20160630 ∧ check_84393de6381b_71 20160701 := by
  unfold check_84393de6381b_71 reached
  decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第三十七条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3802efd37c2e_37 := reached 20201001
theorem rule_3802efd37c2e_37 (d : Nat) (h : check_3802efd37c2e_37 d) (later : Nat) (le : d ≤ later) :
    check_3802efd37c2e_37 later := reached_later h le
example : ¬ check_3802efd37c2e_37 20200930 ∧ check_3802efd37c2e_37 20201001 := by
  unfold check_3802efd37c2e_37 reached
  decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第五十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b3e344dd748_50 := reached 20170301
theorem rule_9b3e344dd748_50 (d : Nat) (h : check_9b3e344dd748_50 d) (later : Nat) (le : d ≤ later) :
    check_9b3e344dd748_50 later := reached_later h le
example : ¬ check_9b3e344dd748_50 20170228 ∧ check_9b3e344dd748_50 20170301 := by
  unfold check_9b3e344dd748_50 reached
  decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_716b915a4f5e_37 := reached 20220101
theorem rule_716b915a4f5e_37 (d : Nat) (h : check_716b915a4f5e_37 d) (later : Nat) (le : d ≤ later) :
    check_716b915a4f5e_37 later := reached_later h le
example : ¬ check_716b915a4f5e_37 20211231 ∧ check_716b915a4f5e_37 20220101 := by
  unfold check_716b915a4f5e_37 reached
  decide

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41f11edd2e60_39 := reached 20200101
theorem rule_41f11edd2e60_39 (d : Nat) (h : check_41f11edd2e60_39 d) (later : Nat) (le : d ≤ later) :
    check_41f11edd2e60_39 later := reached_later h le
example : ¬ check_41f11edd2e60_39 20191231 ∧ check_41f11edd2e60_39 20200101 := by
  unfold check_41f11edd2e60_39 reached
  decide

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第四十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f609c299a580_43 := reached 20210301
theorem rule_f609c299a580_43 (d : Nat) (h : check_f609c299a580_43 d) (later : Nat) (le : d ≤ later) :
    check_f609c299a580_43 later := reached_later h le
example : ¬ check_f609c299a580_43 20210228 ∧ check_f609c299a580_43 20210301 := by
  unfold check_f609c299a580_43 reached
  decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第三十四条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e6a442b04a8_34 := reached 20200601
theorem rule_0e6a442b04a8_34 (d : Nat) (h : check_0e6a442b04a8_34 d) (later : Nat) (le : d ≤ later) :
    check_0e6a442b04a8_34 later := reached_later h le
example : ¬ check_0e6a442b04a8_34 20200531 ∧ check_0e6a442b04a8_34 20200601 := by
  unfold check_0e6a442b04a8_34 reached
  decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_091e3df74af0_29 := reached 20220101
theorem rule_091e3df74af0_29 (d : Nat) (h : check_091e3df74af0_29 d) (later : Nat) (le : d ≤ later) :
    check_091e3df74af0_29 later := reached_later h le
example : ¬ check_091e3df74af0_29 20211231 ∧ check_091e3df74af0_29 20220101 := by
  unfold check_091e3df74af0_29 reached
  decide

end LocalLaw.Supplement
