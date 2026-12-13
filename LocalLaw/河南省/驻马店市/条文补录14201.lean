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

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第二十条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31768060d934_20 := reached 20250101
theorem rule_31768060d934_20 (d : Nat) (h : check_31768060d934_20 d) (later : Nat) (le : d ≤ later) :
    check_31768060d934_20 later := reached_later h le
example : ¬ check_31768060d934_20 20241231 ∧ check_31768060d934_20 20250101 := by
  unfold check_31768060d934_20 reached
  decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十九条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_065526bfbc6a_49 := reached 20230901
theorem rule_065526bfbc6a_49 (d : Nat) (h : check_065526bfbc6a_49 d) (later : Nat) (le : d ≤ later) :
    check_065526bfbc6a_49 later := reached_later h le
example : ¬ check_065526bfbc6a_49 20230831 ∧ check_065526bfbc6a_49 20230901 := by
  unfold check_065526bfbc6a_49 reached
  decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第六十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e0584873b33_62 := reached 20180101
theorem rule_6e0584873b33_62 (d : Nat) (h : check_6e0584873b33_62 d) (later : Nat) (le : d ≤ later) :
    check_6e0584873b33_62 later := reached_later h le
example : ¬ check_6e0584873b33_62 20171231 ∧ check_6e0584873b33_62 20180101 := by
  unfold check_6e0584873b33_62 reached
  decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第四十五条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b62e7946981_45 := reached 20180801
theorem rule_7b62e7946981_45 (d : Nat) (h : check_7b62e7946981_45 d) (later : Nat) (le : d ≤ later) :
    check_7b62e7946981_45 later := reached_later h le
example : ¬ check_7b62e7946981_45 20180731 ∧ check_7b62e7946981_45 20180801 := by
  unfold check_7b62e7946981_45 reached
  decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第四十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_814908832c88_43 := reached 20200301
theorem rule_814908832c88_43 (d : Nat) (h : check_814908832c88_43 d) (later : Nat) (le : d ≤ later) :
    check_814908832c88_43 later := reached_later h le
example : ¬ check_814908832c88_43 20200229 ∧ check_814908832c88_43 20200301 := by
  unfold check_814908832c88_43 reached
  decide

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第三十四条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5feb71f4ca71_34 := reached 20190901
theorem rule_5feb71f4ca71_34 (d : Nat) (h : check_5feb71f4ca71_34 d) (later : Nat) (le : d ≤ later) :
    check_5feb71f4ca71_34 later := reached_later h le
example : ¬ check_5feb71f4ca71_34 20190831 ∧ check_5feb71f4ca71_34 20190901 := by
  unfold check_5feb71f4ca71_34 reached
  decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第四十四条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a125f218c58_44 := reached 20200901
theorem rule_7a125f218c58_44 (d : Nat) (h : check_7a125f218c58_44 d) (later : Nat) (le : d ≤ later) :
    check_7a125f218c58_44 later := reached_later h le
example : ¬ check_7a125f218c58_44 20200831 ∧ check_7a125f218c58_44 20200901 := by
  unfold check_7a125f218c58_44 reached
  decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第三十八条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21aab0de83b8_38 := reached 20170901
theorem rule_21aab0de83b8_38 (d : Nat) (h : check_21aab0de83b8_38 d) (later : Nat) (le : d ≤ later) :
    check_21aab0de83b8_38 later := reached_later h le
example : ¬ check_21aab0de83b8_38 20170831 ∧ check_21aab0de83b8_38 20170901 := by
  unfold check_21aab0de83b8_38 reached
  decide

end LocalLaw.Supplement
