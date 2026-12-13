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

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第四十七条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fa7f10b09c5_47 := reached 20230301
theorem rule_4fa7f10b09c5_47 (d : Nat) (h : check_4fa7f10b09c5_47 d) (later : Nat) (le : d ≤ later) :
    check_4fa7f10b09c5_47 later := reached_later h le
example : ¬ check_4fa7f10b09c5_47 20230228 ∧ check_4fa7f10b09c5_47 20230301 := by
  unfold check_4fa7f10b09c5_47 reached
  decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第七十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2f8fe3a0bd9_77 := reached 20220101
theorem rule_b2f8fe3a0bd9_77 (d : Nat) (h : check_b2f8fe3a0bd9_77 d) (later : Nat) (le : d ≤ later) :
    check_b2f8fe3a0bd9_77 later := reached_later h le
example : ¬ check_b2f8fe3a0bd9_77 20211231 ∧ check_b2f8fe3a0bd9_77 20220101 := by
  unfold check_b2f8fe3a0bd9_77 reached
  decide

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第三十四条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2944538e56a_34 := reached 20161001
theorem rule_d2944538e56a_34 (d : Nat) (h : check_d2944538e56a_34 d) (later : Nat) (le : d ≤ later) :
    check_d2944538e56a_34 later := reached_later h le
example : ¬ check_d2944538e56a_34 20160930 ∧ check_d2944538e56a_34 20161001 := by
  unfold check_d2944538e56a_34 reached
  decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第七十条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cc0e546483a_70 := reached 20160501
theorem rule_3cc0e546483a_70 (d : Nat) (h : check_3cc0e546483a_70 d) (later : Nat) (le : d ≤ later) :
    check_3cc0e546483a_70 later := reached_later h le
example : ¬ check_3cc0e546483a_70 20160430 ∧ check_3cc0e546483a_70 20160501 := by
  unfold check_3cc0e546483a_70 reached
  decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28c886dec12c_55 := reached 20180301
theorem rule_28c886dec12c_55 (d : Nat) (h : check_28c886dec12c_55 d) (later : Nat) (le : d ≤ later) :
    check_28c886dec12c_55 later := reached_later h le
example : ¬ check_28c886dec12c_55 20180228 ∧ check_28c886dec12c_55 20180301 := by
  unfold check_28c886dec12c_55 reached
  decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第七十条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0919c8706069_70 := reached 20201201
theorem rule_0919c8706069_70 (d : Nat) (h : check_0919c8706069_70 d) (later : Nat) (le : d ≤ later) :
    check_0919c8706069_70 later := reached_later h le
example : ¬ check_0919c8706069_70 20201130 ∧ check_0919c8706069_70 20201201 := by
  unfold check_0919c8706069_70 reached
  decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第四十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cea6337b33b_42 := reached 20170301
theorem rule_7cea6337b33b_42 (d : Nat) (h : check_7cea6337b33b_42 d) (later : Nat) (le : d ≤ later) :
    check_7cea6337b33b_42 later := reached_later h le
example : ¬ check_7cea6337b33b_42 20170228 ∧ check_7cea6337b33b_42 20170301 := by
  unfold check_7cea6337b33b_42 reached
  decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第四十三条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f62efd9da1e_43 := reached 20260201
theorem rule_3f62efd9da1e_43 (d : Nat) (h : check_3f62efd9da1e_43 d) (later : Nat) (le : d ≤ later) :
    check_3f62efd9da1e_43 later := reached_later h le
example : ¬ check_3f62efd9da1e_43 20260131 ∧ check_3f62efd9da1e_43 20260201 := by
  unfold check_3f62efd9da1e_43 reached
  decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第五十二条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cee220edd7db_52 := reached 20190701
theorem rule_cee220edd7db_52 (d : Nat) (h : check_cee220edd7db_52 d) (later : Nat) (le : d ≤ later) :
    check_cee220edd7db_52 later := reached_later h le
example : ¬ check_cee220edd7db_52 20190630 ∧ check_cee220edd7db_52 20190701 := by
  unfold check_cee220edd7db_52 reached
  decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第五十三条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_823df23ae0bf_53 := reached 20190301
theorem rule_823df23ae0bf_53 (d : Nat) (h : check_823df23ae0bf_53 d) (later : Nat) (le : d ≤ later) :
    check_823df23ae0bf_53 later := reached_later h le
example : ¬ check_823df23ae0bf_53 20190228 ∧ check_823df23ae0bf_53 20190301 := by
  unfold check_823df23ae0bf_53 reached
  decide

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十六条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3e36e1a80fc_46 := reached 20211201
theorem rule_d3e36e1a80fc_46 (d : Nat) (h : check_d3e36e1a80fc_46 d) (later : Nat) (le : d ≤ later) :
    check_d3e36e1a80fc_46 later := reached_later h le
example : ¬ check_d3e36e1a80fc_46 20211130 ∧ check_d3e36e1a80fc_46 20211201 := by
  unfold check_d3e36e1a80fc_46 reached
  decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六十五条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f185a5f37f86_65 := reached 20230201
theorem rule_f185a5f37f86_65 (d : Nat) (h : check_f185a5f37f86_65 d) (later : Nat) (le : d ≤ later) :
    check_f185a5f37f86_65 later := reached_later h le
example : ¬ check_f185a5f37f86_65 20230131 ∧ check_f185a5f37f86_65 20230201 := by
  unfold check_f185a5f37f86_65 reached
  decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第四十条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7429da386683_40 := reached 20180501
theorem rule_7429da386683_40 (d : Nat) (h : check_7429da386683_40 d) (later : Nat) (le : d ≤ later) :
    check_7429da386683_40 later := reached_later h le
example : ¬ check_7429da386683_40 20180430 ∧ check_7429da386683_40 20180501 := by
  unfold check_7429da386683_40 reached
  decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第四十一条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5af94f86c7f5_41 := reached 20181201
theorem rule_5af94f86c7f5_41 (d : Nat) (h : check_5af94f86c7f5_41 d) (later : Nat) (le : d ≤ later) :
    check_5af94f86c7f5_41 later := reached_later h le
example : ¬ check_5af94f86c7f5_41 20181130 ∧ check_5af94f86c7f5_41 20181201 := by
  unfold check_5af94f86c7f5_41 reached
  decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第五十四条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10e8fa9cbdc0_54 := reached 20210301
theorem rule_10e8fa9cbdc0_54 (d : Nat) (h : check_10e8fa9cbdc0_54 d) (later : Nat) (le : d ≤ later) :
    check_10e8fa9cbdc0_54 later := reached_later h le
example : ¬ check_10e8fa9cbdc0_54 20210228 ∧ check_10e8fa9cbdc0_54 20210301 := by
  unfold check_10e8fa9cbdc0_54 reached
  decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四十四条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_621d53efe274_44 := reached 20190901
theorem rule_621d53efe274_44 (d : Nat) (h : check_621d53efe274_44 d) (later : Nat) (le : d ≤ later) :
    check_621d53efe274_44 later := reached_later h le
example : ¬ check_621d53efe274_44 20190831 ∧ check_621d53efe274_44 20190901 := by
  unfold check_621d53efe274_44 reached
  decide

end LocalLaw.Supplement
