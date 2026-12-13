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

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第四十四条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7178334f4ab_44 := reached 20100401
theorem rule_c7178334f4ab_44 (d : Nat) (h : check_c7178334f4ab_44 d) (later : Nat) (le : d ≤ later) :
    check_c7178334f4ab_44 later := reached_later h le
example : ¬ check_c7178334f4ab_44 20100331 ∧ check_c7178334f4ab_44 20100401 := by
  unfold check_c7178334f4ab_44 reached
  decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第二十九条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3003a132e844_29 := reached 20111001
theorem rule_3003a132e844_29 (d : Nat) (h : check_3003a132e844_29 d) (later : Nat) (le : d ≤ later) :
    check_3003a132e844_29 later := reached_later h le
example : ¬ check_3003a132e844_29 20110930 ∧ check_3003a132e844_29 20111001 := by
  unfold check_3003a132e844_29 reached
  decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十九条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df5549b40c7b_39 := reached 20191001
theorem rule_df5549b40c7b_39 (d : Nat) (h : check_df5549b40c7b_39 d) (later : Nat) (le : d ≤ later) :
    check_df5549b40c7b_39 later := reached_later h le
example : ¬ check_df5549b40c7b_39 20190930 ∧ check_df5549b40c7b_39 20191001 := by
  unfold check_df5549b40c7b_39 reached
  decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第五十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3605e77d032a_55 := reached 20220101
theorem rule_3605e77d032a_55 (d : Nat) (h : check_3605e77d032a_55 d) (later : Nat) (le : d ≤ later) :
    check_3605e77d032a_55 later := reached_later h le
example : ¬ check_3605e77d032a_55 20211231 ∧ check_3605e77d032a_55 20220101 := by
  unfold check_3605e77d032a_55 reached
  decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十六条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cb127f765c1_56 := reached 20211001
theorem rule_7cb127f765c1_56 (d : Nat) (h : check_7cb127f765c1_56 d) (later : Nat) (le : d ≤ later) :
    check_7cb127f765c1_56 later := reached_later h le
example : ¬ check_7cb127f765c1_56 20210930 ∧ check_7cb127f765c1_56 20211001 := by
  unfold check_7cb127f765c1_56 reached
  decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四十五条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8ce8b1f2201_45 := reached 20091001
theorem rule_d8ce8b1f2201_45 (d : Nat) (h : check_d8ce8b1f2201_45 d) (later : Nat) (le : d ≤ later) :
    check_d8ce8b1f2201_45 later := reached_later h le
example : ¬ check_d8ce8b1f2201_45 20090930 ∧ check_d8ce8b1f2201_45 20091001 := by
  unfold check_d8ce8b1f2201_45 reached
  decide

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fd599223f74_25 (published day : Nat) := reached published day
theorem rule_9fd599223f74_25 (published d later : Nat) (h : check_9fd599223f74_25 published d) (le : d ≤ later) :
    check_9fd599223f74_25 published later := reached_later h le
example : ¬ check_9fd599223f74_25 20240229 20240228 := by
  unfold check_9fd599223f74_25 reached
  decide
example : check_9fd599223f74_25 20240229 20240229 ∧ check_9fd599223f74_25 20240229 20240301 := by
  unfold check_9fd599223f74_25 reached
  decide

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02b3454c6206_55 := reached 20170301
theorem rule_02b3454c6206_55 (d : Nat) (h : check_02b3454c6206_55 d) (later : Nat) (le : d ≤ later) :
    check_02b3454c6206_55 later := reached_later h le
example : ¬ check_02b3454c6206_55 20170228 ∧ check_02b3454c6206_55 20170301 := by
  unfold check_02b3454c6206_55 reached
  decide

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十八条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0b24fbeb586_58 := reached 20251201
theorem rule_b0b24fbeb586_58 (d : Nat) (h : check_b0b24fbeb586_58 d) (later : Nat) (le : d ≤ later) :
    check_b0b24fbeb586_58 later := reached_later h le
example : ¬ check_b0b24fbeb586_58 20251130 ∧ check_b0b24fbeb586_58 20251201 := by
  unfold check_b0b24fbeb586_58 reached
  decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十九条（节选）　本条例自2013年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9a21e0286c_49 := reached 20130801
theorem rule_8c9a21e0286c_49 (d : Nat) (h : check_8c9a21e0286c_49 d) (later : Nat) (le : d ≤ later) :
    check_8c9a21e0286c_49 later := reached_later h le
example : ¬ check_8c9a21e0286c_49 20130731 ∧ check_8c9a21e0286c_49 20130801 := by
  unfold check_8c9a21e0286c_49 reached
  decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第四十条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aae65160395_40 := reached 20060301
theorem rule_4aae65160395_40 (d : Nat) (h : check_4aae65160395_40 d) (later : Nat) (le : d ≤ later) :
    check_4aae65160395_40 later := reached_later h le
example : ¬ check_4aae65160395_40 20060228 ∧ check_4aae65160395_40 20060301 := by
  unfold check_4aae65160395_40 reached
  decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第四十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01a393f85d34_40 := reached 20190101
theorem rule_01a393f85d34_40 (d : Nat) (h : check_01a393f85d34_40 d) (later : Nat) (le : d ≤ later) :
    check_01a393f85d34_40 later := reached_later h le
example : ¬ check_01a393f85d34_40 20181231 ∧ check_01a393f85d34_40 20190101 := by
  unfold check_01a393f85d34_40 reached
  decide

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第四十四条（节选）　本条例自2005年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c0159d4cd24_44 := reached 20050401
theorem rule_3c0159d4cd24_44 (d : Nat) (h : check_3c0159d4cd24_44 d) (later : Nat) (le : d ≤ later) :
    check_3c0159d4cd24_44 later := reached_later h le
example : ¬ check_3c0159d4cd24_44 20050331 ∧ check_3c0159d4cd24_44 20050401 := by
  unfold check_3c0159d4cd24_44 reached
  decide

/- 《辽宁省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_296f24263daf_5 (published day : Nat) := reached published day
theorem rule_296f24263daf_5 (published d later : Nat) (h : check_296f24263daf_5 published d) (le : d ≤ later) :
    check_296f24263daf_5 published later := reached_later h le
example : ¬ check_296f24263daf_5 20240229 20240228 := by
  unfold check_296f24263daf_5 reached
  decide
example : check_296f24263daf_5 20240229 20240229 ∧ check_296f24263daf_5 20240229 20240301 := by
  unfold check_296f24263daf_5 reached
  decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第三十条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f66d40c6aacc_30 := reached 20131201
theorem rule_f66d40c6aacc_30 (d : Nat) (h : check_f66d40c6aacc_30 d) (later : Nat) (le : d ≤ later) :
    check_f66d40c6aacc_30 later := reached_later h le
example : ¬ check_f66d40c6aacc_30 20131130 ∧ check_f66d40c6aacc_30 20131201 := by
  unfold check_f66d40c6aacc_30 reached
  decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7b27afeea21_46 (published day : Nat) := reached published day
theorem rule_f7b27afeea21_46 (published d later : Nat) (h : check_f7b27afeea21_46 published d) (le : d ≤ later) :
    check_f7b27afeea21_46 published later := reached_later h le
example : ¬ check_f7b27afeea21_46 20240229 20240228 := by
  unfold check_f7b27afeea21_46 reached
  decide
example : check_f7b27afeea21_46 20240229 20240229 ∧ check_f7b27afeea21_46 20240229 20240301 := by
  unfold check_f7b27afeea21_46 reached
  decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第二十三条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a5c9980dd4d_23 := reached 20060601
theorem rule_3a5c9980dd4d_23 (d : Nat) (h : check_3a5c9980dd4d_23 d) (later : Nat) (le : d ≤ later) :
    check_3a5c9980dd4d_23 later := reached_later h le
example : ¬ check_3a5c9980dd4d_23 20060531 ∧ check_3a5c9980dd4d_23 20060601 := by
  unfold check_3a5c9980dd4d_23 reached
  decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第三十六条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d06e046d1dc_36 := reached 20170201
theorem rule_1d06e046d1dc_36 (d : Nat) (h : check_1d06e046d1dc_36 d) (later : Nat) (le : d ≤ later) :
    check_1d06e046d1dc_36 later := reached_later h le
example : ¬ check_1d06e046d1dc_36 20170131 ∧ check_1d06e046d1dc_36 20170201 := by
  unfold check_1d06e046d1dc_36 reached
  decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第五十二条（节选）　本规定自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9cae2df8ec3_52 := reached 20070501
theorem rule_f9cae2df8ec3_52 (d : Nat) (h : check_f9cae2df8ec3_52 d) (later : Nat) (le : d ≤ later) :
    check_f9cae2df8ec3_52 later := reached_later h le
example : ¬ check_f9cae2df8ec3_52 20070430 ∧ check_f9cae2df8ec3_52 20070501 := by
  unfold check_f9cae2df8ec3_52 reached
  decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第五十一条（节选）　本条例自2003年4月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d5bdf5144eb_51 := reached 20030401
theorem rule_6d5bdf5144eb_51 (d : Nat) (h : check_6d5bdf5144eb_51 d) (later : Nat) (le : d ≤ later) :
    check_6d5bdf5144eb_51 later := reached_later h le
example : ¬ check_6d5bdf5144eb_51 20030331 ∧ check_6d5bdf5144eb_51 20030401 := by
  unfold check_6d5bdf5144eb_51 reached
  decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第四十四条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d654b16c1caf_44 := reached 20110101
theorem rule_d654b16c1caf_44 (d : Nat) (h : check_d654b16c1caf_44 d) (later : Nat) (le : d ≤ later) :
    check_d654b16c1caf_44 later := reached_later h le
example : ¬ check_d654b16c1caf_44 20101231 ∧ check_d654b16c1caf_44 20110101 := by
  unfold check_d654b16c1caf_44 reached
  decide

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三十七条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d260a09f575a_37 := reached 20090801
theorem rule_d260a09f575a_37 (d : Nat) (h : check_d260a09f575a_37 d) (later : Nat) (le : d ≤ later) :
    check_d260a09f575a_37 later := reached_later h le
example : ¬ check_d260a09f575a_37 20090731 ∧ check_d260a09f575a_37 20090801 := by
  unfold check_d260a09f575a_37 reached
  decide

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第四十条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b485d3d8e26_40 := reached 20110601
theorem rule_9b485d3d8e26_40 (d : Nat) (h : check_9b485d3d8e26_40 d) (later : Nat) (le : d ≤ later) :
    check_9b485d3d8e26_40 later := reached_later h le
example : ¬ check_9b485d3d8e26_40 20110531 ∧ check_9b485d3d8e26_40 20110601 := by
  unfold check_9b485d3d8e26_40 reached
  decide

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fb4fa168b77_23 (published day : Nat) := reached published day
theorem rule_0fb4fa168b77_23 (published d later : Nat) (h : check_0fb4fa168b77_23 published d) (le : d ≤ later) :
    check_0fb4fa168b77_23 published later := reached_later h le
example : ¬ check_0fb4fa168b77_23 20240229 20240228 := by
  unfold check_0fb4fa168b77_23 reached
  decide
example : check_0fb4fa168b77_23 20240229 20240229 ∧ check_0fb4fa168b77_23 20240229 20240301 := by
  unfold check_0fb4fa168b77_23 reached
  decide

end LocalLaw.Supplement
