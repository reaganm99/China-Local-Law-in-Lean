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

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第七十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8ecf7dec67f_70 := reached 20160701
theorem rule_a8ecf7dec67f_70 (d : Nat) (h : check_a8ecf7dec67f_70 d) (later : Nat) (le : d ≤ later) :
    check_a8ecf7dec67f_70 later := reached_later h le
example : ¬ check_a8ecf7dec67f_70 20160630 ∧ check_a8ecf7dec67f_70 20160701 := by
  unfold check_a8ecf7dec67f_70 reached
  decide

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第十六条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_148dcd7dba67_16 := reached 20220301
theorem rule_148dcd7dba67_16 (d : Nat) (h : check_148dcd7dba67_16 d) (later : Nat) (le : d ≤ later) :
    check_148dcd7dba67_16 later := reached_later h le
example : ¬ check_148dcd7dba67_16 20220228 ∧ check_148dcd7dba67_16 20220301 := by
  unfold check_148dcd7dba67_16 reached
  decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第五十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a49dbf7bc2f6_52 := reached 20170301
theorem rule_a49dbf7bc2f6_52 (d : Nat) (h : check_a49dbf7bc2f6_52 d) (later : Nat) (le : d ≤ later) :
    check_a49dbf7bc2f6_52 later := reached_later h le
example : ¬ check_a49dbf7bc2f6_52 20170228 ∧ check_a49dbf7bc2f6_52 20170301 := by
  unfold check_a49dbf7bc2f6_52 reached
  decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第四十二条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b81ffa0b4bf9_42 := reached 20250301
theorem rule_b81ffa0b4bf9_42 (d : Nat) (h : check_b81ffa0b4bf9_42 d) (later : Nat) (le : d ≤ later) :
    check_b81ffa0b4bf9_42 later := reached_later h le
example : ¬ check_b81ffa0b4bf9_42 20250228 ∧ check_b81ffa0b4bf9_42 20250301 := by
  unfold check_b81ffa0b4bf9_42 reached
  decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第二十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85a8039595e2_27 := reached 20200301
theorem rule_85a8039595e2_27 (d : Nat) (h : check_85a8039595e2_27 d) (later : Nat) (le : d ≤ later) :
    check_85a8039595e2_27 later := reached_later h le
example : ¬ check_85a8039595e2_27 20200229 ∧ check_85a8039595e2_27 20200301 := by
  unfold check_85a8039595e2_27 reached
  decide

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第二十四条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aaaf00b61ab1_24 := reached 20221101
theorem rule_aaaf00b61ab1_24 (d : Nat) (h : check_aaaf00b61ab1_24 d) (later : Nat) (le : d ≤ later) :
    check_aaaf00b61ab1_24 later := reached_later h le
example : ¬ check_aaaf00b61ab1_24 20221031 ∧ check_aaaf00b61ab1_24 20221101 := by
  unfold check_aaaf00b61ab1_24 reached
  decide

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第二十二条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fc27101db85_22 := reached 20230301
theorem rule_9fc27101db85_22 (d : Nat) (h : check_9fc27101db85_22 d) (later : Nat) (le : d ≤ later) :
    check_9fc27101db85_22 later := reached_later h le
example : ¬ check_9fc27101db85_22 20230228 ∧ check_9fc27101db85_22 20230301 := by
  unfold check_9fc27101db85_22 reached
  decide

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第十八条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b0ce4593f62_18 := reached 20180701
theorem rule_8b0ce4593f62_18 (d : Nat) (h : check_8b0ce4593f62_18 d) (later : Nat) (le : d ≤ later) :
    check_8b0ce4593f62_18 later := reached_later h le
example : ¬ check_8b0ce4593f62_18 20180630 ∧ check_8b0ce4593f62_18 20180701 := by
  unfold check_8b0ce4593f62_18 reached
  decide

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79a6c54cd685_16 := reached 20210301
theorem rule_79a6c54cd685_16 (d : Nat) (h : check_79a6c54cd685_16 d) (later : Nat) (le : d ≤ later) :
    check_79a6c54cd685_16 later := reached_later h le
example : ¬ check_79a6c54cd685_16 20210228 ∧ check_79a6c54cd685_16 20210301 := by
  unfold check_79a6c54cd685_16 reached
  decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第二十三条（节选）　本条例自2019年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66e3dd7090ab_23 := reached 20190401
theorem rule_66e3dd7090ab_23 (d : Nat) (h : check_66e3dd7090ab_23 d) (later : Nat) (le : d ≤ later) :
    check_66e3dd7090ab_23 later := reached_later h le
example : ¬ check_66e3dd7090ab_23 20190331 ∧ check_66e3dd7090ab_23 20190401 := by
  unfold check_66e3dd7090ab_23 reached
  decide

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十七条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93acefba464f_17 := reached 20210701
theorem rule_93acefba464f_17 (d : Nat) (h : check_93acefba464f_17 d) (later : Nat) (le : d ≤ later) :
    check_93acefba464f_17 later := reached_later h le
example : ¬ check_93acefba464f_17 20210630 ∧ check_93acefba464f_17 20210701 := by
  unfold check_93acefba464f_17 reached
  decide

end LocalLaw.Supplement
