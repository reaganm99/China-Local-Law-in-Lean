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

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第三十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1bbd7e17e95_36 := reached 20130301
theorem rule_a1bbd7e17e95_36 (d : Nat) (h : check_a1bbd7e17e95_36 d) (later : Nat) (le : d ≤ later) :
    check_a1bbd7e17e95_36 later := reached_later h le
example : ¬ check_a1bbd7e17e95_36 20130228 ∧ check_a1bbd7e17e95_36 20130301 := by
  unfold check_a1bbd7e17e95_36 reached
  decide

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_025ef944d995_25 := reached 20221001
theorem rule_025ef944d995_25 (d : Nat) (h : check_025ef944d995_25 d) (later : Nat) (le : d ≤ later) :
    check_025ef944d995_25 later := reached_later h le
example : ¬ check_025ef944d995_25 20220930 ∧ check_025ef944d995_25 20221001 := by
  unfold check_025ef944d995_25 reached
  decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第四十三条（节选）　本规定自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16dfab14d359_43 := reached 20010501
theorem rule_16dfab14d359_43 (d : Nat) (h : check_16dfab14d359_43 d) (later : Nat) (le : d ≤ later) :
    check_16dfab14d359_43 later := reached_later h le
example : ¬ check_16dfab14d359_43 20010430 ∧ check_16dfab14d359_43 20010501 := by
  unfold check_16dfab14d359_43 reached
  decide

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十八条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cbb41a6faf5_28 := reached 20011001
theorem rule_7cbb41a6faf5_28 (d : Nat) (h : check_7cbb41a6faf5_28 d) (later : Nat) (le : d ≤ later) :
    check_7cbb41a6faf5_28 later := reached_later h le
example : ¬ check_7cbb41a6faf5_28 20010930 ∧ check_7cbb41a6faf5_28 20011001 := by
  unfold check_7cbb41a6faf5_28 reached
  decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第四十一条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_935c4c01bb83_41 := reached 20250101
theorem rule_935c4c01bb83_41 (d : Nat) (h : check_935c4c01bb83_41 d) (later : Nat) (le : d ≤ later) :
    check_935c4c01bb83_41 later := reached_later h le
example : ¬ check_935c4c01bb83_41 20241231 ∧ check_935c4c01bb83_41 20250101 := by
  unfold check_935c4c01bb83_41 reached
  decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第三十三条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9884e0b93c7b_33 := reached 20211001
theorem rule_9884e0b93c7b_33 (d : Nat) (h : check_9884e0b93c7b_33 d) (later : Nat) (le : d ≤ later) :
    check_9884e0b93c7b_33 later := reached_later h le
example : ¬ check_9884e0b93c7b_33 20210930 ∧ check_9884e0b93c7b_33 20211001 := by
  unfold check_9884e0b93c7b_33 reached
  decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第二十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b3fd1a20095_26 := reached 20230101
theorem rule_9b3fd1a20095_26 (d : Nat) (h : check_9b3fd1a20095_26 d) (later : Nat) (le : d ≤ later) :
    check_9b3fd1a20095_26 later := reached_later h le
example : ¬ check_9b3fd1a20095_26 20221231 ∧ check_9b3fd1a20095_26 20230101 := by
  unfold check_9b3fd1a20095_26 reached
  decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第三十二条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_488d2070ba75_32 := reached 20030101
theorem rule_488d2070ba75_32 (d : Nat) (h : check_488d2070ba75_32 d) (later : Nat) (le : d ≤ later) :
    check_488d2070ba75_32 later := reached_later h le
example : ¬ check_488d2070ba75_32 20021231 ∧ check_488d2070ba75_32 20030101 := by
  unfold check_488d2070ba75_32 reached
  decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第二十七条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e841f9f58b3b_27 := reached 20151201
theorem rule_e841f9f58b3b_27 (d : Nat) (h : check_e841f9f58b3b_27 d) (later : Nat) (le : d ≤ later) :
    check_e841f9f58b3b_27 later := reached_later h le
example : ¬ check_e841f9f58b3b_27 20151130 ∧ check_e841f9f58b3b_27 20151201 := by
  unfold check_e841f9f58b3b_27 reached
  decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六十九条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3a759068a4b_69 := reached 20130101
theorem rule_a3a759068a4b_69 (d : Nat) (h : check_a3a759068a4b_69 d) (later : Nat) (le : d ≤ later) :
    check_a3a759068a4b_69 later := reached_later h le
example : ¬ check_a3a759068a4b_69 20121231 ∧ check_a3a759068a4b_69 20130101 := by
  unfold check_a3a759068a4b_69 reached
  decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第四十七条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f26ccb379476_47 := reached 20110101
theorem rule_f26ccb379476_47 (d : Nat) (h : check_f26ccb379476_47 d) (later : Nat) (le : d ≤ later) :
    check_f26ccb379476_47 later := reached_later h le
example : ¬ check_f26ccb379476_47 20101231 ∧ check_f26ccb379476_47 20110101 := by
  unfold check_f26ccb379476_47 reached
  decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第四十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_093afb1bf54f_47 := reached 20120101
theorem rule_093afb1bf54f_47 (d : Nat) (h : check_093afb1bf54f_47 d) (later : Nat) (le : d ≤ later) :
    check_093afb1bf54f_47 later := reached_later h le
example : ¬ check_093afb1bf54f_47 20111231 ∧ check_093afb1bf54f_47 20120101 := by
  unfold check_093afb1bf54f_47 reached
  decide

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三十六条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb13cb02385b_36 := reached 20201001
theorem rule_cb13cb02385b_36 (d : Nat) (h : check_cb13cb02385b_36 d) (later : Nat) (le : d ≤ later) :
    check_cb13cb02385b_36 later := reached_later h le
example : ¬ check_cb13cb02385b_36 20200930 ∧ check_cb13cb02385b_36 20201001 := by
  unfold check_cb13cb02385b_36 reached
  decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第五十条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c00ed16539d1_50 := reached 20141201
theorem rule_c00ed16539d1_50 (d : Nat) (h : check_c00ed16539d1_50 d) (later : Nat) (le : d ≤ later) :
    check_c00ed16539d1_50 later := reached_later h le
example : ¬ check_c00ed16539d1_50 20141130 ∧ check_c00ed16539d1_50 20141201 := by
  unfold check_c00ed16539d1_50 reached
  decide

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第二十三条（节选）　本条例自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fd3b75f2297_23 := reached 20020201
theorem rule_0fd3b75f2297_23 (d : Nat) (h : check_0fd3b75f2297_23 d) (later : Nat) (le : d ≤ later) :
    check_0fd3b75f2297_23 later := reached_later h le
example : ¬ check_0fd3b75f2297_23 20020131 ∧ check_0fd3b75f2297_23 20020201 := by
  unfold check_0fd3b75f2297_23 reached
  decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第四十六条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93b9ec6be6c3_46 := reached 20191001
theorem rule_93b9ec6be6c3_46 (d : Nat) (h : check_93b9ec6be6c3_46 d) (later : Nat) (le : d ≤ later) :
    check_93b9ec6be6c3_46 later := reached_later h le
example : ¬ check_93b9ec6be6c3_46 20190930 ∧ check_93b9ec6be6c3_46 20191001 := by
  unfold check_93b9ec6be6c3_46 reached
  decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第四十一条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ed1898c7425_41 := reached 20000101
theorem rule_9ed1898c7425_41 (d : Nat) (h : check_9ed1898c7425_41 d) (later : Nat) (le : d ≤ later) :
    check_9ed1898c7425_41 later := reached_later h le
example : ¬ check_9ed1898c7425_41 19991231 ∧ check_9ed1898c7425_41 20000101 := by
  unfold check_9ed1898c7425_41 reached
  decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第三十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7af87f512e5e_36 := reached 20140101
theorem rule_7af87f512e5e_36 (d : Nat) (h : check_7af87f512e5e_36 d) (later : Nat) (le : d ≤ later) :
    check_7af87f512e5e_36 later := reached_later h le
example : ¬ check_7af87f512e5e_36 20131231 ∧ check_7af87f512e5e_36 20140101 := by
  unfold check_7af87f512e5e_36 reached
  decide

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第四十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e01f23aefe45_48 := reached 20170101
theorem rule_e01f23aefe45_48 (d : Nat) (h : check_e01f23aefe45_48 d) (later : Nat) (le : d ≤ later) :
    check_e01f23aefe45_48 later := reached_later h le
example : ¬ check_e01f23aefe45_48 20161231 ∧ check_e01f23aefe45_48 20170101 := by
  unfold check_e01f23aefe45_48 reached
  decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第二十六条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51c67d151935_26 := reached 20080301
theorem rule_51c67d151935_26 (d : Nat) (h : check_51c67d151935_26 d) (later : Nat) (le : d ≤ later) :
    check_51c67d151935_26 later := reached_later h le
example : ¬ check_51c67d151935_26 20080229 ∧ check_51c67d151935_26 20080301 := by
  unfold check_51c67d151935_26 reached
  decide

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第三十四条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e94a356f417_34 := reached 20080301
theorem rule_1e94a356f417_34 (d : Nat) (h : check_1e94a356f417_34 d) (later : Nat) (le : d ≤ later) :
    check_1e94a356f417_34 later := reached_later h le
example : ¬ check_1e94a356f417_34 20080229 ∧ check_1e94a356f417_34 20080301 := by
  unfold check_1e94a356f417_34 reached
  decide

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第三十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9d4d3f23301_30 := reached 20220301
theorem rule_a9d4d3f23301_30 (d : Nat) (h : check_a9d4d3f23301_30 d) (later : Nat) (le : d ≤ later) :
    check_a9d4d3f23301_30 later := reached_later h le
example : ¬ check_a9d4d3f23301_30 20220228 ∧ check_a9d4d3f23301_30 20220301 := by
  unfold check_a9d4d3f23301_30 reached
  decide

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十八条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2788ff0531ad_18 := reached 20061201
theorem rule_2788ff0531ad_18 (d : Nat) (h : check_2788ff0531ad_18 d) (later : Nat) (le : d ≤ later) :
    check_2788ff0531ad_18 later := reached_later h le
example : ¬ check_2788ff0531ad_18 20061130 ∧ check_2788ff0531ad_18 20061201 := by
  unfold check_2788ff0531ad_18 reached
  decide

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第二十三条（节选）　本条例自2003年12月4日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_745bc3093c10_23 := reached 20031204
theorem rule_745bc3093c10_23 (d : Nat) (h : check_745bc3093c10_23 d) (later : Nat) (le : d ≤ later) :
    check_745bc3093c10_23 later := reached_later h le
example : ¬ check_745bc3093c10_23 20031203 ∧ check_745bc3093c10_23 20031204 := by
  unfold check_745bc3093c10_23 reached
  decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第四十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c8faa8e105d_40 := reached 20180101
theorem rule_2c8faa8e105d_40 (d : Nat) (h : check_2c8faa8e105d_40 d) (later : Nat) (le : d ≤ later) :
    check_2c8faa8e105d_40 later := reached_later h le
example : ¬ check_2c8faa8e105d_40 20171231 ∧ check_2c8faa8e105d_40 20180101 := by
  unfold check_2c8faa8e105d_40 reached
  decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十九条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_feaebb307d06_39 := reached 20211201
theorem rule_feaebb307d06_39 (d : Nat) (h : check_feaebb307d06_39 d) (later : Nat) (le : d ≤ later) :
    check_feaebb307d06_39 later := reached_later h le
example : ¬ check_feaebb307d06_39 20211130 ∧ check_feaebb307d06_39 20211201 := by
  unfold check_feaebb307d06_39 reached
  decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第五十条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_615ac503356b_50 := reached 20160301
theorem rule_615ac503356b_50 (d : Nat) (h : check_615ac503356b_50 d) (later : Nat) (le : d ≤ later) :
    check_615ac503356b_50 later := reached_later h le
example : ¬ check_615ac503356b_50 20160229 ∧ check_615ac503356b_50 20160301 := by
  unfold check_615ac503356b_50 reached
  decide

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二十七条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc61a6a7e48a_27 := reached 20150301
theorem rule_bc61a6a7e48a_27 (d : Nat) (h : check_bc61a6a7e48a_27 d) (later : Nat) (le : d ≤ later) :
    check_bc61a6a7e48a_27 later := reached_later h le
example : ¬ check_bc61a6a7e48a_27 20150228 ∧ check_bc61a6a7e48a_27 20150301 := by
  unfold check_bc61a6a7e48a_27 reached
  decide

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十六条（节选）　本办法自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a6081d19124_36 := reached 20001201
theorem rule_5a6081d19124_36 (d : Nat) (h : check_5a6081d19124_36 d) (later : Nat) (le : d ≤ later) :
    check_5a6081d19124_36 later := reached_later h le
example : ¬ check_5a6081d19124_36 20001130 ∧ check_5a6081d19124_36 20001201 := by
  unfold check_5a6081d19124_36 reached
  decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二十七条（节选）　本办法自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c37f08165b3_27 := reached 20010501
theorem rule_9c37f08165b3_27 (d : Nat) (h : check_9c37f08165b3_27 d) (later : Nat) (le : d ≤ later) :
    check_9c37f08165b3_27 later := reached_later h le
example : ¬ check_9c37f08165b3_27 20010430 ∧ check_9c37f08165b3_27 20010501 := by
  unfold check_9c37f08165b3_27 reached
  decide

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十六条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bd25fc7e989_46 := reached 20150101
theorem rule_9bd25fc7e989_46 (d : Nat) (h : check_9bd25fc7e989_46 d) (later : Nat) (le : d ≤ later) :
    check_9bd25fc7e989_46 later := reached_later h le
example : ¬ check_9bd25fc7e989_46 20141231 ∧ check_9bd25fc7e989_46 20150101 := by
  unfold check_9bd25fc7e989_46 reached
  decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四十八条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0e9044255aa_48 := reached 20110101
theorem rule_e0e9044255aa_48 (d : Nat) (h : check_e0e9044255aa_48 d) (later : Nat) (le : d ≤ later) :
    check_e0e9044255aa_48 later := reached_later h le
example : ¬ check_e0e9044255aa_48 20101231 ∧ check_e0e9044255aa_48 20110101 := by
  unfold check_e0e9044255aa_48 reached
  decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十九条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a070ede4f66_59 := reached 20140301
theorem rule_1a070ede4f66_59 (d : Nat) (h : check_1a070ede4f66_59 d) (later : Nat) (le : d ≤ later) :
    check_1a070ede4f66_59 later := reached_later h le
example : ¬ check_1a070ede4f66_59 20140228 ∧ check_1a070ede4f66_59 20140301 := by
  unfold check_1a070ede4f66_59 reached
  decide

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第二十二条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_662c775b5d3c_22 := reached 20120301
theorem rule_662c775b5d3c_22 (d : Nat) (h : check_662c775b5d3c_22 d) (later : Nat) (le : d ≤ later) :
    check_662c775b5d3c_22 later := reached_later h le
example : ¬ check_662c775b5d3c_22 20120229 ∧ check_662c775b5d3c_22 20120301 := by
  unfold check_662c775b5d3c_22 reached
  decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第三十一条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cf0aa85e823_31 := reached 20200201
theorem rule_3cf0aa85e823_31 (d : Nat) (h : check_3cf0aa85e823_31 d) (later : Nat) (le : d ≤ later) :
    check_3cf0aa85e823_31 later := reached_later h le
example : ¬ check_3cf0aa85e823_31 20200131 ∧ check_3cf0aa85e823_31 20200201 := by
  unfold check_3cf0aa85e823_31 reached
  decide

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第二十一条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c0e0afa0314_21 := reached 20081201
theorem rule_8c0e0afa0314_21 (d : Nat) (h : check_8c0e0afa0314_21 d) (later : Nat) (le : d ≤ later) :
    check_8c0e0afa0314_21 later := reached_later h le
example : ¬ check_8c0e0afa0314_21 20081130 ∧ check_8c0e0afa0314_21 20081201 := by
  unfold check_8c0e0afa0314_21 reached
  decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第三十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75a7336ad78d_31 (published day : Nat) := reached published day
theorem rule_75a7336ad78d_31 (published d later : Nat) (h : check_75a7336ad78d_31 published d) (le : d ≤ later) :
    check_75a7336ad78d_31 published later := reached_later h le
example : ¬ check_75a7336ad78d_31 20240229 20240228 := by
  unfold check_75a7336ad78d_31 reached
  decide
example : check_75a7336ad78d_31 20240229 20240229 ∧ check_75a7336ad78d_31 20240229 20240301 := by
  unfold check_75a7336ad78d_31 reached
  decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第二十三条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aef6dd94e169_23 := reached 20170301
theorem rule_aef6dd94e169_23 (d : Nat) (h : check_aef6dd94e169_23 d) (later : Nat) (le : d ≤ later) :
    check_aef6dd94e169_23 later := reached_later h le
example : ¬ check_aef6dd94e169_23 20170228 ∧ check_aef6dd94e169_23 20170301 := by
  unfold check_aef6dd94e169_23 reached
  decide

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第三十一条（节选）　本条例自2013年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b80aebe99ad_31 := reached 20130101
theorem rule_6b80aebe99ad_31 (d : Nat) (h : check_6b80aebe99ad_31 d) (later : Nat) (le : d ≤ later) :
    check_6b80aebe99ad_31 later := reached_later h le
example : ¬ check_6b80aebe99ad_31 20121231 ∧ check_6b80aebe99ad_31 20130101 := by
  unfold check_6b80aebe99ad_31 reached
  decide

end LocalLaw.Supplement
