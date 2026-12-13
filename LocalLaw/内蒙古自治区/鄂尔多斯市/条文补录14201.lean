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

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第三十四条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d45f46b5e009_34 := reached 20230301
theorem rule_d45f46b5e009_34 (d : Nat) (h : check_d45f46b5e009_34 d) (later : Nat) (le : d ≤ later) :
    check_d45f46b5e009_34 later := reached_later h le
example : ¬ check_d45f46b5e009_34 20230228 ∧ check_d45f46b5e009_34 20230301 := by
  unfold check_d45f46b5e009_34 reached
  decide

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第三十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b76a7efce8a9_30 := reached 20210301
theorem rule_b76a7efce8a9_30 (d : Nat) (h : check_b76a7efce8a9_30 d) (later : Nat) (le : d ≤ later) :
    check_b76a7efce8a9_30 later := reached_later h le
example : ¬ check_b76a7efce8a9_30 20210228 ∧ check_b76a7efce8a9_30 20210301 := by
  unfold check_b76a7efce8a9_30 reached
  decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七十四条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a8ce6c14dde_74 := reached 20160701
theorem rule_9a8ce6c14dde_74 (d : Nat) (h : check_9a8ce6c14dde_74 d) (later : Nat) (le : d ≤ later) :
    check_9a8ce6c14dde_74 later := reached_later h le
example : ¬ check_9a8ce6c14dde_74 20160630 ∧ check_9a8ce6c14dde_74 20160701 := by
  unfold check_9a8ce6c14dde_74 reached
  decide

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第六十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f28d338bd12_63 := reached 20210101
theorem rule_9f28d338bd12_63 (d : Nat) (h : check_9f28d338bd12_63 d) (later : Nat) (le : d ≤ later) :
    check_9f28d338bd12_63 later := reached_later h le
example : ¬ check_9f28d338bd12_63 20201231 ∧ check_9f28d338bd12_63 20210101 := by
  unfold check_9f28d338bd12_63 reached
  decide

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第五十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a31f5ffe9b1_51 := reached 20190101
theorem rule_1a31f5ffe9b1_51 (d : Nat) (h : check_1a31f5ffe9b1_51 d) (later : Nat) (le : d ≤ later) :
    check_1a31f5ffe9b1_51 later := reached_later h le
example : ¬ check_1a31f5ffe9b1_51 20181231 ∧ check_1a31f5ffe9b1_51 20190101 := by
  unfold check_1a31f5ffe9b1_51 reached
  decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第四十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e45be31b32d_42 := reached 20180101
theorem rule_0e45be31b32d_42 (d : Nat) (h : check_0e45be31b32d_42 d) (later : Nat) (le : d ≤ later) :
    check_0e45be31b32d_42 later := reached_later h le
example : ¬ check_0e45be31b32d_42 20171231 ∧ check_0e45be31b32d_42 20180101 := by
  unfold check_0e45be31b32d_42 reached
  decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第六十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b092dfed780c_61 := reached 20200101
theorem rule_b092dfed780c_61 (d : Nat) (h : check_b092dfed780c_61 d) (later : Nat) (le : d ≤ later) :
    check_b092dfed780c_61 later := reached_later h le
example : ¬ check_b092dfed780c_61 20191231 ∧ check_b092dfed780c_61 20200101 := by
  unfold check_b092dfed780c_61 reached
  decide

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第三十一条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f22cbfba19cb_31 := reached 20230701
theorem rule_f22cbfba19cb_31 (d : Nat) (h : check_f22cbfba19cb_31 d) (later : Nat) (le : d ≤ later) :
    check_f22cbfba19cb_31 later := reached_later h le
example : ¬ check_f22cbfba19cb_31 20230630 ∧ check_f22cbfba19cb_31 20230701 := by
  unfold check_f22cbfba19cb_31 reached
  decide

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第四十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e673c210492_45 := reached 20220301
theorem rule_6e673c210492_45 (d : Nat) (h : check_6e673c210492_45 d) (later : Nat) (le : d ≤ later) :
    check_6e673c210492_45 later := reached_later h le
example : ¬ check_6e673c210492_45 20220228 ∧ check_6e673c210492_45 20220301 := by
  unfold check_6e673c210492_45 reached
  decide

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第四十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23258f84f155_44 := reached 20200301
theorem rule_23258f84f155_44 (d : Nat) (h : check_23258f84f155_44 d) (later : Nat) (le : d ≤ later) :
    check_23258f84f155_44 later := reached_later h le
example : ¬ check_23258f84f155_44 20200229 ∧ check_23258f84f155_44 20200301 := by
  unfold check_23258f84f155_44 reached
  decide

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第三十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_031a5ec38e46_35 := reached 20220101
theorem rule_031a5ec38e46_35 (d : Nat) (h : check_031a5ec38e46_35 d) (later : Nat) (le : d ≤ later) :
    check_031a5ec38e46_35 later := reached_later h le
example : ¬ check_031a5ec38e46_35 20211231 ∧ check_031a5ec38e46_35 20220101 := by
  unfold check_031a5ec38e46_35 reached
  decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acf0f3999ed2_59 := reached 20170101
theorem rule_acf0f3999ed2_59 (d : Nat) (h : check_acf0f3999ed2_59 d) (later : Nat) (le : d ≤ later) :
    check_acf0f3999ed2_59 later := reached_later h le
example : ¬ check_acf0f3999ed2_59 20161231 ∧ check_acf0f3999ed2_59 20170101 := by
  unfold check_acf0f3999ed2_59 reached
  decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第五十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7071c553e9c2_53 := reached 20220501
theorem rule_7071c553e9c2_53 (d : Nat) (h : check_7071c553e9c2_53 d) (later : Nat) (le : d ≤ later) :
    check_7071c553e9c2_53 later := reached_later h le
example : ¬ check_7071c553e9c2_53 20220430 ∧ check_7071c553e9c2_53 20220501 := by
  unfold check_7071c553e9c2_53 reached
  decide

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四十六条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a2dd4f781f3_46 := reached 20201001
theorem rule_4a2dd4f781f3_46 (d : Nat) (h : check_4a2dd4f781f3_46 d) (later : Nat) (le : d ≤ later) :
    check_4a2dd4f781f3_46 later := reached_later h le
example : ¬ check_4a2dd4f781f3_46 20200930 ∧ check_4a2dd4f781f3_46 20201001 := by
  unfold check_4a2dd4f781f3_46 reached
  decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第三十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97982fe04933_35 := reached 20200101
theorem rule_97982fe04933_35 (d : Nat) (h : check_97982fe04933_35 d) (later : Nat) (le : d ≤ later) :
    check_97982fe04933_35 later := reached_later h le
example : ¬ check_97982fe04933_35 20191231 ∧ check_97982fe04933_35 20200101 := by
  unfold check_97982fe04933_35 reached
  decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第四十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_149fc2916d13_41 := reached 20230301
theorem rule_149fc2916d13_41 (d : Nat) (h : check_149fc2916d13_41 d) (later : Nat) (le : d ≤ later) :
    check_149fc2916d13_41 later := reached_later h le
example : ¬ check_149fc2916d13_41 20230228 ∧ check_149fc2916d13_41 20230301 := by
  unfold check_149fc2916d13_41 reached
  decide

end LocalLaw.Supplement
