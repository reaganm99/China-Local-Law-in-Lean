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

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第六十二条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_176346ce7c47_62 := reached 20130101
theorem rule_176346ce7c47_62 (d : Nat) (h : check_176346ce7c47_62 d) (later : Nat) (le : d ≤ later) :
    check_176346ce7c47_62 later := reached_later h le
example : ¬ check_176346ce7c47_62 20121231 ∧ check_176346ce7c47_62 20130101 := by
  unfold check_176346ce7c47_62 reached
  decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第四十一条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee0d4604dfa3_41 := reached 20040301
theorem rule_ee0d4604dfa3_41 (d : Nat) (h : check_ee0d4604dfa3_41 d) (later : Nat) (le : d ≤ later) :
    check_ee0d4604dfa3_41 later := reached_later h le
example : ¬ check_ee0d4604dfa3_41 20040229 ∧ check_ee0d4604dfa3_41 20040301 := by
  unfold check_ee0d4604dfa3_41 reached
  decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第五十四条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95bd2cc527c3_54 := reached 20180501
theorem rule_95bd2cc527c3_54 (d : Nat) (h : check_95bd2cc527c3_54 d) (later : Nat) (le : d ≤ later) :
    check_95bd2cc527c3_54 later := reached_later h le
example : ¬ check_95bd2cc527c3_54 20180430 ∧ check_95bd2cc527c3_54 20180501 := by
  unfold check_95bd2cc527c3_54 reached
  decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第二十七条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5ad06b48b6d_27 := reached 20220901
theorem rule_b5ad06b48b6d_27 (d : Nat) (h : check_b5ad06b48b6d_27 d) (later : Nat) (le : d ≤ later) :
    check_b5ad06b48b6d_27 later := reached_later h le
example : ¬ check_b5ad06b48b6d_27 20220831 ∧ check_b5ad06b48b6d_27 20220901 := by
  unfold check_b5ad06b48b6d_27 reached
  decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第六十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c29499afb362_63 := reached 20200101
theorem rule_c29499afb362_63 (d : Nat) (h : check_c29499afb362_63 d) (later : Nat) (le : d ≤ later) :
    check_c29499afb362_63 later := reached_later h le
example : ¬ check_c29499afb362_63 20191231 ∧ check_c29499afb362_63 20200101 := by
  unfold check_c29499afb362_63 reached
  decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第六十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6386d3bf255_62 := reached 20121001
theorem rule_a6386d3bf255_62 (d : Nat) (h : check_a6386d3bf255_62 d) (later : Nat) (le : d ≤ later) :
    check_a6386d3bf255_62 later := reached_later h le
example : ¬ check_a6386d3bf255_62 20120930 ∧ check_a6386d3bf255_62 20121001 := by
  unfold check_a6386d3bf255_62 reached
  decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第五十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b1bd60fbc4c_59 := reached 20260101
theorem rule_1b1bd60fbc4c_59 (d : Nat) (h : check_1b1bd60fbc4c_59 d) (later : Nat) (le : d ≤ later) :
    check_1b1bd60fbc4c_59 later := reached_later h le
example : ¬ check_1b1bd60fbc4c_59 20251231 ∧ check_1b1bd60fbc4c_59 20260101 := by
  unfold check_1b1bd60fbc4c_59 reached
  decide

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第三十一条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b9720f8ac2b_31 := reached 20040201
theorem rule_9b9720f8ac2b_31 (d : Nat) (h : check_9b9720f8ac2b_31 d) (later : Nat) (le : d ≤ later) :
    check_9b9720f8ac2b_31 later := reached_later h le
example : ¬ check_9b9720f8ac2b_31 20040131 ∧ check_9b9720f8ac2b_31 20040201 := by
  unfold check_9b9720f8ac2b_31 reached
  decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第七十五条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_298c3d502484_75 := reached 20161001
theorem rule_298c3d502484_75 (d : Nat) (h : check_298c3d502484_75 d) (later : Nat) (le : d ≤ later) :
    check_298c3d502484_75 later := reached_later h le
example : ¬ check_298c3d502484_75 20160930 ∧ check_298c3d502484_75 20161001 := by
  unfold check_298c3d502484_75 reached
  decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十八条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bdfdbe77caf_58 := reached 20111201
theorem rule_1bdfdbe77caf_58 (d : Nat) (h : check_1bdfdbe77caf_58 d) (later : Nat) (le : d ≤ later) :
    check_1bdfdbe77caf_58 later := reached_later h le
example : ¬ check_1bdfdbe77caf_58 20111130 ∧ check_1bdfdbe77caf_58 20111201 := by
  unfold check_1bdfdbe77caf_58 reached
  decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第五十三条（节选）　本条例自2015年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84aaa05e14de_53 := reached 20150201
theorem rule_84aaa05e14de_53 (d : Nat) (h : check_84aaa05e14de_53 d) (later : Nat) (le : d ≤ later) :
    check_84aaa05e14de_53 later := reached_later h le
example : ¬ check_84aaa05e14de_53 20150131 ∧ check_84aaa05e14de_53 20150201 := by
  unfold check_84aaa05e14de_53 reached
  decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5816917c217b_32 (published day : Nat) := reached published day
theorem rule_5816917c217b_32 (published d later : Nat) (h : check_5816917c217b_32 published d) (le : d ≤ later) :
    check_5816917c217b_32 published later := reached_later h le
example : ¬ check_5816917c217b_32 20240229 20240228 := by
  unfold check_5816917c217b_32 reached
  decide
example : check_5816917c217b_32 20240229 20240229 ∧ check_5816917c217b_32 20240229 20240301 := by
  unfold check_5816917c217b_32 reached
  decide

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第二十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_218f6b4eadcd_25 := reached 20220901
theorem rule_218f6b4eadcd_25 (d : Nat) (h : check_218f6b4eadcd_25 d) (later : Nat) (le : d ≤ later) :
    check_218f6b4eadcd_25 later := reached_later h le
example : ¬ check_218f6b4eadcd_25 20220831 ∧ check_218f6b4eadcd_25 20220901 := by
  unfold check_218f6b4eadcd_25 reached
  decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五十七条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_359a14a5b043_57 := reached 20240901
theorem rule_359a14a5b043_57 (d : Nat) (h : check_359a14a5b043_57 d) (later : Nat) (le : d ≤ later) :
    check_359a14a5b043_57 later := reached_later h le
example : ¬ check_359a14a5b043_57 20240831 ∧ check_359a14a5b043_57 20240901 := by
  unfold check_359a14a5b043_57 reached
  decide

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十七条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bdaaecb9f166_27 := reached 20110301
theorem rule_bdaaecb9f166_27 (d : Nat) (h : check_bdaaecb9f166_27 d) (later : Nat) (le : d ≤ later) :
    check_bdaaecb9f166_27 later := reached_later h le
example : ¬ check_bdaaecb9f166_27 20110228 ∧ check_bdaaecb9f166_27 20110301 := by
  unfold check_bdaaecb9f166_27 reached
  decide

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十六条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4ddbfb06af1_26 := reached 20061001
theorem rule_b4ddbfb06af1_26 (d : Nat) (h : check_b4ddbfb06af1_26 d) (later : Nat) (le : d ≤ later) :
    check_b4ddbfb06af1_26 later := reached_later h le
example : ¬ check_b4ddbfb06af1_26 20060930 ∧ check_b4ddbfb06af1_26 20061001 := by
  unfold check_b4ddbfb06af1_26 reached
  decide

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第四十二条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bf31ff8f023_42 := reached 20231201
theorem rule_0bf31ff8f023_42 (d : Nat) (h : check_0bf31ff8f023_42 d) (later : Nat) (le : d ≤ later) :
    check_0bf31ff8f023_42 later := reached_later h le
example : ¬ check_0bf31ff8f023_42 20231130 ∧ check_0bf31ff8f023_42 20231201 := by
  unfold check_0bf31ff8f023_42 reached
  decide

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a92d71086f35_19 (published day : Nat) := reached published day
theorem rule_a92d71086f35_19 (published d later : Nat) (h : check_a92d71086f35_19 published d) (le : d ≤ later) :
    check_a92d71086f35_19 published later := reached_later h le
example : ¬ check_a92d71086f35_19 20240229 20240228 := by
  unfold check_a92d71086f35_19 reached
  decide
example : check_a92d71086f35_19 20240229 20240229 ∧ check_a92d71086f35_19 20240229 20240301 := by
  unfold check_a92d71086f35_19 reached
  decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三十八条（节选）　本条例自2014年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfd734c6c040_38 := reached 20140201
theorem rule_bfd734c6c040_38 (d : Nat) (h : check_bfd734c6c040_38 d) (later : Nat) (le : d ≤ later) :
    check_bfd734c6c040_38 later := reached_later h le
example : ¬ check_bfd734c6c040_38 20140131 ∧ check_bfd734c6c040_38 20140201 := by
  unfold check_bfd734c6c040_38 reached
  decide

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第四十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc94d2a8ca32_40 := reached 20220101
theorem rule_bc94d2a8ca32_40 (d : Nat) (h : check_bc94d2a8ca32_40 d) (later : Nat) (le : d ≤ later) :
    check_bc94d2a8ca32_40 later := reached_later h le
example : ¬ check_bc94d2a8ca32_40 20211231 ∧ check_bc94d2a8ca32_40 20220101 := by
  unfold check_bc94d2a8ca32_40 reached
  decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第三十四条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a961b5359b9_34 := reached 20081201
theorem rule_3a961b5359b9_34 (d : Nat) (h : check_3a961b5359b9_34 d) (later : Nat) (le : d ≤ later) :
    check_3a961b5359b9_34 later := reached_later h le
example : ¬ check_3a961b5359b9_34 20081130 ∧ check_3a961b5359b9_34 20081201 := by
  unfold check_3a961b5359b9_34 reached
  decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十七条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c95021a4b8fc_47 := reached 20240701
theorem rule_c95021a4b8fc_47 (d : Nat) (h : check_c95021a4b8fc_47 d) (later : Nat) (le : d ≤ later) :
    check_c95021a4b8fc_47 later := reached_later h le
example : ¬ check_c95021a4b8fc_47 20240630 ∧ check_c95021a4b8fc_47 20240701 := by
  unfold check_c95021a4b8fc_47 reached
  decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第五十一条（节选）　本条例自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c25e84629db_51 := reached 20070201
theorem rule_5c25e84629db_51 (d : Nat) (h : check_5c25e84629db_51 d) (later : Nat) (le : d ≤ later) :
    check_5c25e84629db_51 later := reached_later h le
example : ¬ check_5c25e84629db_51 20070131 ∧ check_5c25e84629db_51 20070201 := by
  unfold check_5c25e84629db_51 reached
  decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第三十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_419863ec2cee_30 := reached 19980101
theorem rule_419863ec2cee_30 (d : Nat) (h : check_419863ec2cee_30 d) (later : Nat) (le : d ≤ later) :
    check_419863ec2cee_30 later := reached_later h le
example : ¬ check_419863ec2cee_30 19971231 ∧ check_419863ec2cee_30 19980101 := by
  unfold check_419863ec2cee_30 reached
  decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e422418cc69_29 (published day : Nat) := reached published day
theorem rule_1e422418cc69_29 (published d later : Nat) (h : check_1e422418cc69_29 published d) (le : d ≤ later) :
    check_1e422418cc69_29 published later := reached_later h le
example : ¬ check_1e422418cc69_29 20240229 20240228 := by
  unfold check_1e422418cc69_29 reached
  decide
example : check_1e422418cc69_29 20240229 20240229 ∧ check_1e422418cc69_29 20240229 20240301 := by
  unfold check_1e422418cc69_29 reached
  decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第四十八条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c94a8a8a5c2_48 := reached 20061201
theorem rule_6c94a8a8a5c2_48 (d : Nat) (h : check_6c94a8a8a5c2_48 d) (later : Nat) (le : d ≤ later) :
    check_6c94a8a8a5c2_48 later := reached_later h le
example : ¬ check_6c94a8a8a5c2_48 20061130 ∧ check_6c94a8a8a5c2_48 20061201 := by
  unfold check_6c94a8a8a5c2_48 reached
  decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十八条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c9507505cfe_58 := reached 20140801
theorem rule_2c9507505cfe_58 (d : Nat) (h : check_2c9507505cfe_58 d) (later : Nat) (le : d ≤ later) :
    check_2c9507505cfe_58 later := reached_later h le
example : ¬ check_2c9507505cfe_58 20140731 ∧ check_2c9507505cfe_58 20140801 := by
  unfold check_2c9507505cfe_58 reached
  decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十八条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de1fa597a792_58 := reached 20241101
theorem rule_de1fa597a792_58 (d : Nat) (h : check_de1fa597a792_58 d) (later : Nat) (le : d ≤ later) :
    check_de1fa597a792_58 later := reached_later h le
example : ¬ check_de1fa597a792_58 20241031 ∧ check_de1fa597a792_58 20241101 := by
  unfold check_de1fa597a792_58 reached
  decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第六十三条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dcb054b2bcb_63 := reached 20251001
theorem rule_5dcb054b2bcb_63 (d : Nat) (h : check_5dcb054b2bcb_63 d) (later : Nat) (le : d ≤ later) :
    check_5dcb054b2bcb_63 later := reached_later h le
example : ¬ check_5dcb054b2bcb_63 20250930 ∧ check_5dcb054b2bcb_63 20251001 := by
  unfold check_5dcb054b2bcb_63 reached
  decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第五十一条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a344d7569b3_51 := reached 20111201
theorem rule_2a344d7569b3_51 (d : Nat) (h : check_2a344d7569b3_51 d) (later : Nat) (le : d ≤ later) :
    check_2a344d7569b3_51 later := reached_later h le
example : ¬ check_2a344d7569b3_51 20111130 ∧ check_2a344d7569b3_51 20111201 := by
  unfold check_2a344d7569b3_51 reached
  decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十八条（节选）　本条例自2014年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a22c73038ed0_48 := reached 20140201
theorem rule_a22c73038ed0_48 (d : Nat) (h : check_a22c73038ed0_48 d) (later : Nat) (le : d ≤ later) :
    check_a22c73038ed0_48 later := reached_later h le
example : ¬ check_a22c73038ed0_48 20140131 ∧ check_a22c73038ed0_48 20140201 := by
  unfold check_a22c73038ed0_48 reached
  decide

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第二十六条（节选）　本条例自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0be4e1b69f9a_26 := reached 20050801
theorem rule_0be4e1b69f9a_26 (d : Nat) (h : check_0be4e1b69f9a_26 d) (later : Nat) (le : d ≤ later) :
    check_0be4e1b69f9a_26 later := reached_later h le
example : ¬ check_0be4e1b69f9a_26 20050731 ∧ check_0be4e1b69f9a_26 20050801 := by
  unfold check_0be4e1b69f9a_26 reached
  decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五十六条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bdfbe7f95fd_56 := reached 20121201
theorem rule_2bdfbe7f95fd_56 (d : Nat) (h : check_2bdfbe7f95fd_56 d) (later : Nat) (le : d ≤ later) :
    check_2bdfbe7f95fd_56 later := reached_later h le
example : ¬ check_2bdfbe7f95fd_56 20121130 ∧ check_2bdfbe7f95fd_56 20121201 := by
  unfold check_2bdfbe7f95fd_56 reached
  decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第三十一条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a86c08691218_31 := reached 20070101
theorem rule_a86c08691218_31 (d : Nat) (h : check_a86c08691218_31 d) (later : Nat) (le : d ≤ later) :
    check_a86c08691218_31 later := reached_later h le
example : ¬ check_a86c08691218_31 20061231 ∧ check_a86c08691218_31 20070101 := by
  unfold check_a86c08691218_31 reached
  decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十八条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb41621a16cb_38 := reached 20180501
theorem rule_bb41621a16cb_38 (d : Nat) (h : check_bb41621a16cb_38 d) (later : Nat) (le : d ≤ later) :
    check_bb41621a16cb_38 later := reached_later h le
example : ¬ check_bb41621a16cb_38 20180430 ∧ check_bb41621a16cb_38 20180501 := by
  unfold check_bb41621a16cb_38 reached
  decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十六条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73230c315ebb_86 := reached 20161201
theorem rule_73230c315ebb_86 (d : Nat) (h : check_73230c315ebb_86 d) (later : Nat) (le : d ≤ later) :
    check_73230c315ebb_86 later := reached_later h le
example : ¬ check_73230c315ebb_86 20161130 ∧ check_73230c315ebb_86 20161201 := by
  unfold check_73230c315ebb_86 reached
  decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第五十二条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3ba3e7c2f82_52 := reached 20090601
theorem rule_b3ba3e7c2f82_52 (d : Nat) (h : check_b3ba3e7c2f82_52 d) (later : Nat) (le : d ≤ later) :
    check_b3ba3e7c2f82_52 later := reached_later h le
example : ¬ check_b3ba3e7c2f82_52 20090531 ∧ check_b3ba3e7c2f82_52 20090601 := by
  unfold check_b3ba3e7c2f82_52 reached
  decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第六十二条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c51764d30e3d_62 := reached 20180501
theorem rule_c51764d30e3d_62 (d : Nat) (h : check_c51764d30e3d_62 d) (later : Nat) (le : d ≤ later) :
    check_c51764d30e3d_62 later := reached_later h le
example : ¬ check_c51764d30e3d_62 20180430 ∧ check_c51764d30e3d_62 20180501 := by
  unfold check_c51764d30e3d_62 reached
  decide

end LocalLaw.Supplement
