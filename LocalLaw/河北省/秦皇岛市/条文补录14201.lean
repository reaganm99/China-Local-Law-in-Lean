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

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四十五条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a606ca755fe_45 := reached 20170601
theorem rule_3a606ca755fe_45 (d : Nat) (h : check_3a606ca755fe_45 d) (later : Nat) (le : d ≤ later) :
    check_3a606ca755fe_45 later := reached_later h le
example : ¬ check_3a606ca755fe_45 20170531 ∧ check_3a606ca755fe_45 20170601 := by
  unfold check_3a606ca755fe_45 reached
  decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第四十六条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0827efcffa1_46 := reached 20200601
theorem rule_f0827efcffa1_46 (d : Nat) (h : check_f0827efcffa1_46 d) (later : Nat) (le : d ≤ later) :
    check_f0827efcffa1_46 later := reached_later h le
example : ¬ check_f0827efcffa1_46 20200531 ∧ check_f0827efcffa1_46 20200601 := by
  unfold check_f0827efcffa1_46 reached
  decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十九条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc8a510eee99_69 := reached 20180701
theorem rule_cc8a510eee99_69 (d : Nat) (h : check_cc8a510eee99_69 d) (later : Nat) (le : d ≤ later) :
    check_cc8a510eee99_69 later := reached_later h le
example : ¬ check_cc8a510eee99_69 20180630 ∧ check_cc8a510eee99_69 20180701 := by
  unfold check_cc8a510eee99_69 reached
  decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第六十条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8187ee855d7d_60 := reached 20200601
theorem rule_8187ee855d7d_60 (d : Nat) (h : check_8187ee855d7d_60 d) (later : Nat) (le : d ≤ later) :
    check_8187ee855d7d_60 later := reached_later h le
example : ¬ check_8187ee855d7d_60 20200531 ∧ check_8187ee855d7d_60 20200601 := by
  unfold check_8187ee855d7d_60 reached
  decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第四十一条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c340d8a07de7_41 := reached 20230701
theorem rule_c340d8a07de7_41 (d : Nat) (h : check_c340d8a07de7_41 d) (later : Nat) (le : d ≤ later) :
    check_c340d8a07de7_41 later := reached_later h le
example : ¬ check_c340d8a07de7_41 20230630 ∧ check_c340d8a07de7_41 20230701 := by
  unfold check_c340d8a07de7_41 reached
  decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十七条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c815a808ddc9_67 := reached 20211001
theorem rule_c815a808ddc9_67 (d : Nat) (h : check_c815a808ddc9_67 d) (later : Nat) (le : d ≤ later) :
    check_c815a808ddc9_67 later := reached_later h le
example : ¬ check_c815a808ddc9_67 20210930 ∧ check_c815a808ddc9_67 20211001 := by
  unfold check_c815a808ddc9_67 reached
  decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第四十五条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56ab34e53f30_45 := reached 20190901
theorem rule_56ab34e53f30_45 (d : Nat) (h : check_56ab34e53f30_45 d) (later : Nat) (le : d ≤ later) :
    check_56ab34e53f30_45 later := reached_later h le
example : ¬ check_56ab34e53f30_45 20190831 ∧ check_56ab34e53f30_45 20190901 := by
  unfold check_56ab34e53f30_45 reached
  decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第八十二条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a896823fe225_82 := reached 20180701
theorem rule_a896823fe225_82 (d : Nat) (h : check_a896823fe225_82 d) (later : Nat) (le : d ≤ later) :
    check_a896823fe225_82 later := reached_later h le
example : ¬ check_a896823fe225_82 20180630 ∧ check_a896823fe225_82 20180701 := by
  unfold check_a896823fe225_82 reached
  decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十六条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c52397c7c526_36 := reached 20211101
theorem rule_c52397c7c526_36 (d : Nat) (h : check_c52397c7c526_36 d) (later : Nat) (le : d ≤ later) :
    check_c52397c7c526_36 later := reached_later h le
example : ¬ check_c52397c7c526_36 20211031 ∧ check_c52397c7c526_36 20211101 := by
  unfold check_c52397c7c526_36 reached
  decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第三十一条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9e49466a76d_31 := reached 20180901
theorem rule_c9e49466a76d_31 (d : Nat) (h : check_c9e49466a76d_31 d) (later : Nat) (le : d ≤ later) :
    check_c9e49466a76d_31 later := reached_later h le
example : ¬ check_c9e49466a76d_31 20180831 ∧ check_c9e49466a76d_31 20180901 := by
  unfold check_c9e49466a76d_31 reached
  decide

end LocalLaw.Supplement
