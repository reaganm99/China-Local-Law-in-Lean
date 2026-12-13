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

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cdc6358b6c6_45 := reached 20230301
theorem rule_7cdc6358b6c6_45 (d : Nat) (h : check_7cdc6358b6c6_45 d) (later : Nat) (le : d ≤ later) :
    check_7cdc6358b6c6_45 later := reached_later h le
example : ¬ check_7cdc6358b6c6_45 20230228 ∧ check_7cdc6358b6c6_45 20230301 := by
  unfold check_7cdc6358b6c6_45 reached
  decide

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二十六条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c9fa7fb8606_26 := reached 20220601
theorem rule_0c9fa7fb8606_26 (d : Nat) (h : check_0c9fa7fb8606_26 d) (later : Nat) (le : d ≤ later) :
    check_0c9fa7fb8606_26 later := reached_later h le
example : ¬ check_0c9fa7fb8606_26 20220531 ∧ check_0c9fa7fb8606_26 20220601 := by
  unfold check_0c9fa7fb8606_26 reached
  decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第五十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_574d7433afa3_59 := reached 20170701
theorem rule_574d7433afa3_59 (d : Nat) (h : check_574d7433afa3_59 d) (later : Nat) (le : d ≤ later) :
    check_574d7433afa3_59 later := reached_later h le
example : ¬ check_574d7433afa3_59 20170630 ∧ check_574d7433afa3_59 20170701 := by
  unfold check_574d7433afa3_59 reached
  decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第四十四条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1477b432ceba_44 := reached 20180901
theorem rule_1477b432ceba_44 (d : Nat) (h : check_1477b432ceba_44 d) (later : Nat) (le : d ≤ later) :
    check_1477b432ceba_44 later := reached_later h le
example : ¬ check_1477b432ceba_44 20180831 ∧ check_1477b432ceba_44 20180901 := by
  unfold check_1477b432ceba_44 reached
  decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第三十二条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd76dc0af5b4_32 := reached 20221001
theorem rule_fd76dc0af5b4_32 (d : Nat) (h : check_fd76dc0af5b4_32 d) (later : Nat) (le : d ≤ later) :
    check_fd76dc0af5b4_32 later := reached_later h le
example : ¬ check_fd76dc0af5b4_32 20220930 ∧ check_fd76dc0af5b4_32 20221001 := by
  unfold check_fd76dc0af5b4_32 reached
  decide

end LocalLaw.Supplement
