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

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第二十一条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b01f9299330_21 := reached 20240701
theorem rule_4b01f9299330_21 (d : Nat) (h : check_4b01f9299330_21 d) (later : Nat) (le : d ≤ later) :
    check_4b01f9299330_21 later := reached_later h le
example : ¬ check_4b01f9299330_21 20240630 ∧ check_4b01f9299330_21 20240701 := by
  unfold check_4b01f9299330_21 reached
  decide

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第四十一条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69e62f032dd4_41 := reached 20160101
theorem rule_69e62f032dd4_41 (d : Nat) (h : check_69e62f032dd4_41 d) (later : Nat) (le : d ≤ later) :
    check_69e62f032dd4_41 later := reached_later h le
example : ¬ check_69e62f032dd4_41 20151231 ∧ check_69e62f032dd4_41 20160101 := by
  unfold check_69e62f032dd4_41 reached
  decide

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第二十四条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d93b3acc809_24 := reached 20121001
theorem rule_6d93b3acc809_24 (d : Nat) (h : check_6d93b3acc809_24 d) (later : Nat) (le : d ≤ later) :
    check_6d93b3acc809_24 later := reached_later h le
example : ¬ check_6d93b3acc809_24 20120930 ∧ check_6d93b3acc809_24 20121001 := by
  unfold check_6d93b3acc809_24 reached
  decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第九十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36c6976a8d08_92 (published day : Nat) := reached published day
theorem rule_36c6976a8d08_92 (published d later : Nat) (h : check_36c6976a8d08_92 published d) (le : d ≤ later) :
    check_36c6976a8d08_92 published later := reached_later h le
example : ¬ check_36c6976a8d08_92 20240229 20240228 := by
  unfold check_36c6976a8d08_92 reached
  decide
example : check_36c6976a8d08_92 20240229 20240229 ∧ check_36c6976a8d08_92 20240229 20240301 := by
  unfold check_36c6976a8d08_92 reached
  decide

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第二十四条（节选）　本规定自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99d4e1d7223e_24 := reached 20200101
theorem rule_99d4e1d7223e_24 (d : Nat) (h : check_99d4e1d7223e_24 d) (later : Nat) (le : d ≤ later) :
    check_99d4e1d7223e_24 later := reached_later h le
example : ¬ check_99d4e1d7223e_24 20191231 ∧ check_99d4e1d7223e_24 20200101 := by
  unfold check_99d4e1d7223e_24 reached
  decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_212099df0f53_70 (published day : Nat) := reached published day
theorem rule_212099df0f53_70 (published d later : Nat) (h : check_212099df0f53_70 published d) (le : d ≤ later) :
    check_212099df0f53_70 published later := reached_later h le
example : ¬ check_212099df0f53_70 20240229 20240228 := by
  unfold check_212099df0f53_70 reached
  decide
example : check_212099df0f53_70 20240229 20240229 ∧ check_212099df0f53_70 20240229 20240301 := by
  unfold check_212099df0f53_70 reached
  decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十九条（节选）　本规定自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13fe8609b061_29 := reached 20090101
theorem rule_13fe8609b061_29 (d : Nat) (h : check_13fe8609b061_29 d) (later : Nat) (le : d ≤ later) :
    check_13fe8609b061_29 later := reached_later h le
example : ¬ check_13fe8609b061_29 20081231 ∧ check_13fe8609b061_29 20090101 := by
  unfold check_13fe8609b061_29 reached
  decide

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二十六条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94c101192deb_26 := reached 20150101
theorem rule_94c101192deb_26 (d : Nat) (h : check_94c101192deb_26 d) (later : Nat) (le : d ≤ later) :
    check_94c101192deb_26 later := reached_later h le
example : ¬ check_94c101192deb_26 20141231 ∧ check_94c101192deb_26 20150101 := by
  unfold check_94c101192deb_26 reached
  decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第五十条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eebe28fada6e_50 := reached 20120501
theorem rule_eebe28fada6e_50 (d : Nat) (h : check_eebe28fada6e_50 d) (later : Nat) (le : d ≤ later) :
    check_eebe28fada6e_50 later := reached_later h le
example : ¬ check_eebe28fada6e_50 20120430 ∧ check_eebe28fada6e_50 20120501 := by
  unfold check_eebe28fada6e_50 reached
  decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第四十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_374104cb7bb5_41 := reached 20120501
theorem rule_374104cb7bb5_41 (d : Nat) (h : check_374104cb7bb5_41 d) (later : Nat) (le : d ≤ later) :
    check_374104cb7bb5_41 later := reached_later h le
example : ¬ check_374104cb7bb5_41 20120430 ∧ check_374104cb7bb5_41 20120501 := by
  unfold check_374104cb7bb5_41 reached
  decide

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十七条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b221d147d5a_27 := reached 20021201
theorem rule_2b221d147d5a_27 (d : Nat) (h : check_2b221d147d5a_27 d) (later : Nat) (le : d ≤ later) :
    check_2b221d147d5a_27 later := reached_later h le
example : ¬ check_2b221d147d5a_27 20021130 ∧ check_2b221d147d5a_27 20021201 := by
  unfold check_2b221d147d5a_27 reached
  decide

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第三十五条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54ae7fbd9045_35 := reached 20190701
theorem rule_54ae7fbd9045_35 (d : Nat) (h : check_54ae7fbd9045_35 d) (later : Nat) (le : d ≤ later) :
    check_54ae7fbd9045_35 later := reached_later h le
example : ¬ check_54ae7fbd9045_35 20190630 ∧ check_54ae7fbd9045_35 20190701 := by
  unfold check_54ae7fbd9045_35 reached
  decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2028b2c6187d_58 := reached 20210101
theorem rule_2028b2c6187d_58 (d : Nat) (h : check_2028b2c6187d_58 d) (later : Nat) (le : d ≤ later) :
    check_2028b2c6187d_58 later := reached_later h le
example : ¬ check_2028b2c6187d_58 20201231 ∧ check_2028b2c6187d_58 20210101 := by
  unfold check_2028b2c6187d_58 reached
  decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第三十五条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba7d9dd75abb_35 := reached 20060601
theorem rule_ba7d9dd75abb_35 (d : Nat) (h : check_ba7d9dd75abb_35 d) (later : Nat) (le : d ≤ later) :
    check_ba7d9dd75abb_35 later := reached_later h le
example : ¬ check_ba7d9dd75abb_35 20060531 ∧ check_ba7d9dd75abb_35 20060601 := by
  unfold check_ba7d9dd75abb_35 reached
  decide

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十七条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbce7f0e6a3a_17 := reached 20020901
theorem rule_fbce7f0e6a3a_17 (d : Nat) (h : check_fbce7f0e6a3a_17 d) (later : Nat) (le : d ≤ later) :
    check_fbce7f0e6a3a_17 later := reached_later h le
example : ¬ check_fbce7f0e6a3a_17 20020831 ∧ check_fbce7f0e6a3a_17 20020901 := by
  unfold check_fbce7f0e6a3a_17 reached
  decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十九条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9298c057eda6_49 := reached 20160501
theorem rule_9298c057eda6_49 (d : Nat) (h : check_9298c057eda6_49 d) (later : Nat) (le : d ≤ later) :
    check_9298c057eda6_49 later := reached_later h le
example : ¬ check_9298c057eda6_49 20160430 ∧ check_9298c057eda6_49 20160501 := by
  unfold check_9298c057eda6_49 reached
  decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab2ca66d99b5_59 (published day : Nat) := reached published day
theorem rule_ab2ca66d99b5_59 (published d later : Nat) (h : check_ab2ca66d99b5_59 published d) (le : d ≤ later) :
    check_ab2ca66d99b5_59 published later := reached_later h le
example : ¬ check_ab2ca66d99b5_59 20240229 20240228 := by
  unfold check_ab2ca66d99b5_59 reached
  decide
example : check_ab2ca66d99b5_59 20240229 20240229 ∧ check_ab2ca66d99b5_59 20240229 20240301 := by
  unfold check_ab2ca66d99b5_59 reached
  decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第五十六条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48e1b85af5a7_56 := reached 20100201
theorem rule_48e1b85af5a7_56 (d : Nat) (h : check_48e1b85af5a7_56 d) (later : Nat) (le : d ≤ later) :
    check_48e1b85af5a7_56 later := reached_later h le
example : ¬ check_48e1b85af5a7_56 20100131 ∧ check_48e1b85af5a7_56 20100201 := by
  unfold check_48e1b85af5a7_56 reached
  decide

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第三十条（节选）　本条例自1991年10月8日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3e1d093d421_30 := reached 19911008
theorem rule_a3e1d093d421_30 (d : Nat) (h : check_a3e1d093d421_30 d) (later : Nat) (le : d ≤ later) :
    check_a3e1d093d421_30 later := reached_later h le
example : ¬ check_a3e1d093d421_30 19911007 ∧ check_a3e1d093d421_30 19911008 := by
  unfold check_a3e1d093d421_30 reached
  decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第四十七条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f04f24adbbb_47 := reached 20231201
theorem rule_5f04f24adbbb_47 (d : Nat) (h : check_5f04f24adbbb_47 d) (later : Nat) (le : d ≤ later) :
    check_5f04f24adbbb_47 later := reached_later h le
example : ¬ check_5f04f24adbbb_47 20231130 ∧ check_5f04f24adbbb_47 20231201 := by
  unfold check_5f04f24adbbb_47 reached
  decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第五十一条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_968474dd1085_51 := reached 20110201
theorem rule_968474dd1085_51 (d : Nat) (h : check_968474dd1085_51 d) (later : Nat) (le : d ≤ later) :
    check_968474dd1085_51 later := reached_later h le
example : ¬ check_968474dd1085_51 20110131 ∧ check_968474dd1085_51 20110201 := by
  unfold check_968474dd1085_51 reached
  decide

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第二十条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f432d589e71f_20 := reached 19990101
theorem rule_f432d589e71f_20 (d : Nat) (h : check_f432d589e71f_20 d) (later : Nat) (le : d ≤ later) :
    check_f432d589e71f_20 later := reached_later h le
example : ¬ check_f432d589e71f_20 19981231 ∧ check_f432d589e71f_20 19990101 := by
  unfold check_f432d589e71f_20 reached
  decide

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十七条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97356cbeecd9_37 := reached 20101001
theorem rule_97356cbeecd9_37 (d : Nat) (h : check_97356cbeecd9_37 d) (later : Nat) (le : d ≤ later) :
    check_97356cbeecd9_37 later := reached_later h le
example : ¬ check_97356cbeecd9_37 20100930 ∧ check_97356cbeecd9_37 20101001 := by
  unfold check_97356cbeecd9_37 reached
  decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十八条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_674908747713_38 := reached 20140801
theorem rule_674908747713_38 (d : Nat) (h : check_674908747713_38 d) (later : Nat) (le : d ≤ later) :
    check_674908747713_38 later := reached_later h le
example : ¬ check_674908747713_38 20140731 ∧ check_674908747713_38 20140801 := by
  unfold check_674908747713_38 reached
  decide

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十九条（节选）　本条例自1996年8月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24e467591258_29 := reached 19960830
theorem rule_24e467591258_29 (d : Nat) (h : check_24e467591258_29 d) (later : Nat) (le : d ≤ later) :
    check_24e467591258_29 later := reached_later h le
example : ¬ check_24e467591258_29 19960829 ∧ check_24e467591258_29 19960830 := by
  unfold check_24e467591258_29 reached
  decide

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5201e509f8de_28 := reached 20210701
theorem rule_5201e509f8de_28 (d : Nat) (h : check_5201e509f8de_28 d) (later : Nat) (le : d ≤ later) :
    check_5201e509f8de_28 later := reached_later h le
example : ¬ check_5201e509f8de_28 20210630 ∧ check_5201e509f8de_28 20210701 := by
  unfold check_5201e509f8de_28 reached
  decide

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第四十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_701ef0267459_44 := reached 20200301
theorem rule_701ef0267459_44 (d : Nat) (h : check_701ef0267459_44 d) (later : Nat) (le : d ≤ later) :
    check_701ef0267459_44 later := reached_later h le
example : ¬ check_701ef0267459_44 20200229 ∧ check_701ef0267459_44 20200301 := by
  unfold check_701ef0267459_44 reached
  decide

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第二十三条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7e5847b1a5c_23 := reached 20070101
theorem rule_d7e5847b1a5c_23 (d : Nat) (h : check_d7e5847b1a5c_23 d) (later : Nat) (le : d ≤ later) :
    check_d7e5847b1a5c_23 later := reached_later h le
example : ¬ check_d7e5847b1a5c_23 20061231 ∧ check_d7e5847b1a5c_23 20070101 := by
  unfold check_d7e5847b1a5c_23 reached
  decide

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32261f92ae51_41 := reached 20200101
theorem rule_32261f92ae51_41 (d : Nat) (h : check_32261f92ae51_41 d) (later : Nat) (le : d ≤ later) :
    check_32261f92ae51_41 later := reached_later h le
example : ¬ check_32261f92ae51_41 20191231 ∧ check_32261f92ae51_41 20200101 := by
  unfold check_32261f92ae51_41 reached
  decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第六十二条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbac4d2b03b2_62 := reached 20171001
theorem rule_fbac4d2b03b2_62 (d : Nat) (h : check_fbac4d2b03b2_62 d) (later : Nat) (le : d ≤ later) :
    check_fbac4d2b03b2_62 later := reached_later h le
example : ¬ check_fbac4d2b03b2_62 20170930 ∧ check_fbac4d2b03b2_62 20171001 := by
  unfold check_fbac4d2b03b2_62 reached
  decide

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三十四条（节选）　本规定自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_074fdcd7c4ad_34 := reached 20130101
theorem rule_074fdcd7c4ad_34 (d : Nat) (h : check_074fdcd7c4ad_34 d) (later : Nat) (le : d ≤ later) :
    check_074fdcd7c4ad_34 later := reached_later h le
example : ¬ check_074fdcd7c4ad_34 20121231 ∧ check_074fdcd7c4ad_34 20130101 := by
  unfold check_074fdcd7c4ad_34 reached
  decide

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第四十二条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d349e684a890_42 := reached 20160101
theorem rule_d349e684a890_42 (d : Nat) (h : check_d349e684a890_42 d) (later : Nat) (le : d ≤ later) :
    check_d349e684a890_42 later := reached_later h le
example : ¬ check_d349e684a890_42 20151231 ∧ check_d349e684a890_42 20160101 := by
  unfold check_d349e684a890_42 reached
  decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十八条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe93f5db987d_48 := reached 20211001
theorem rule_fe93f5db987d_48 (d : Nat) (h : check_fe93f5db987d_48 d) (later : Nat) (le : d ≤ later) :
    check_fe93f5db987d_48 later := reached_later h le
example : ¬ check_fe93f5db987d_48 20210930 ∧ check_fe93f5db987d_48 20211001 := by
  unfold check_fe93f5db987d_48 reached
  decide

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e48293ea89e_37 := reached 20180101
theorem rule_0e48293ea89e_37 (d : Nat) (h : check_0e48293ea89e_37 d) (later : Nat) (le : d ≤ later) :
    check_0e48293ea89e_37 later := reached_later h le
example : ¬ check_0e48293ea89e_37 20171231 ∧ check_0e48293ea89e_37 20180101 := by
  unfold check_0e48293ea89e_37 reached
  decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第三十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba7f9f4980ba_34 := reached 20140101
theorem rule_ba7f9f4980ba_34 (d : Nat) (h : check_ba7f9f4980ba_34 d) (later : Nat) (le : d ≤ later) :
    check_ba7f9f4980ba_34 later := reached_later h le
example : ¬ check_ba7f9f4980ba_34 20131231 ∧ check_ba7f9f4980ba_34 20140101 := by
  unfold check_ba7f9f4980ba_34 reached
  decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第四十三条（节选）　本条例自2007年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0d9c219fc9c_43 := reached 20070801
theorem rule_b0d9c219fc9c_43 (d : Nat) (h : check_b0d9c219fc9c_43 d) (later : Nat) (le : d ≤ later) :
    check_b0d9c219fc9c_43 later := reached_later h le
example : ¬ check_b0d9c219fc9c_43 20070731 ∧ check_b0d9c219fc9c_43 20070801 := by
  unfold check_b0d9c219fc9c_43 reached
  decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第五十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dad91f0e2d5_59 := reached 20210101
theorem rule_5dad91f0e2d5_59 (d : Nat) (h : check_5dad91f0e2d5_59 d) (later : Nat) (le : d ≤ later) :
    check_5dad91f0e2d5_59 later := reached_later h le
example : ¬ check_5dad91f0e2d5_59 20201231 ∧ check_5dad91f0e2d5_59 20210101 := by
  unfold check_5dad91f0e2d5_59 reached
  decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第七十五条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_588eaf6617b7_75 := reached 20190601
theorem rule_588eaf6617b7_75 (d : Nat) (h : check_588eaf6617b7_75 d) (later : Nat) (le : d ≤ later) :
    check_588eaf6617b7_75 later := reached_later h le
example : ¬ check_588eaf6617b7_75 20190531 ∧ check_588eaf6617b7_75 20190601 := by
  unfold check_588eaf6617b7_75 reached
  decide

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十八条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd30426d3c99_28 := reached 20050901
theorem rule_dd30426d3c99_28 (d : Nat) (h : check_dd30426d3c99_28 d) (later : Nat) (le : d ≤ later) :
    check_dd30426d3c99_28 later := reached_later h le
example : ¬ check_dd30426d3c99_28 20050831 ∧ check_dd30426d3c99_28 20050901 := by
  unfold check_dd30426d3c99_28 reached
  decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第七十五条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_320925f3caed_75 := reached 20190601
theorem rule_320925f3caed_75 (d : Nat) (h : check_320925f3caed_75 d) (later : Nat) (le : d ≤ later) :
    check_320925f3caed_75 later := reached_later h le
example : ¬ check_320925f3caed_75 20190531 ∧ check_320925f3caed_75 20190601 := by
  unfold check_320925f3caed_75 reached
  decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第六十七条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f9a76a581cd_67 := reached 20201201
theorem rule_4f9a76a581cd_67 (d : Nat) (h : check_4f9a76a581cd_67 d) (later : Nat) (le : d ≤ later) :
    check_4f9a76a581cd_67 later := reached_later h le
example : ¬ check_4f9a76a581cd_67 20201130 ∧ check_4f9a76a581cd_67 20201201 := by
  unfold check_4f9a76a581cd_67 reached
  decide

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第四十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ee7efad73e6_42 := reached 20220101
theorem rule_2ee7efad73e6_42 (d : Nat) (h : check_2ee7efad73e6_42 d) (later : Nat) (le : d ≤ later) :
    check_2ee7efad73e6_42 later := reached_later h le
example : ¬ check_2ee7efad73e6_42 20211231 ∧ check_2ee7efad73e6_42 20220101 := by
  unfold check_2ee7efad73e6_42 reached
  decide

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第三十条（节选）　本条例自2016年7月28日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed5be2a05b62_30 := reached 20160728
theorem rule_ed5be2a05b62_30 (d : Nat) (h : check_ed5be2a05b62_30 d) (later : Nat) (le : d ≤ later) :
    check_ed5be2a05b62_30 later := reached_later h le
example : ¬ check_ed5be2a05b62_30 20160727 ∧ check_ed5be2a05b62_30 20160728 := by
  unfold check_ed5be2a05b62_30 reached
  decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第四十条（节选）　本条例自2012年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_073d63c669fb_40 := reached 20120101
theorem rule_073d63c669fb_40 (d : Nat) (h : check_073d63c669fb_40 d) (later : Nat) (le : d ≤ later) :
    check_073d63c669fb_40 later := reached_later h le
example : ¬ check_073d63c669fb_40 20111231 ∧ check_073d63c669fb_40 20120101 := by
  unfold check_073d63c669fb_40 reached
  decide

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第十一条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_457948a6f076_11 := reached 20240701
theorem rule_457948a6f076_11 (d : Nat) (h : check_457948a6f076_11 d) (later : Nat) (le : d ≤ later) :
    check_457948a6f076_11 later := reached_later h le
example : ¬ check_457948a6f076_11 20240630 ∧ check_457948a6f076_11 20240701 := by
  unfold check_457948a6f076_11 reached
  decide

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第三十条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a15cea3ea74_30 := reached 20101201
theorem rule_6a15cea3ea74_30 (d : Nat) (h : check_6a15cea3ea74_30 d) (later : Nat) (le : d ≤ later) :
    check_6a15cea3ea74_30 later := reached_later h le
example : ¬ check_6a15cea3ea74_30 20101130 ∧ check_6a15cea3ea74_30 20101201 := by
  unfold check_6a15cea3ea74_30 reached
  decide

end LocalLaw.Supplement
