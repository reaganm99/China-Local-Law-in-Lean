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

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第四十条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cd05361d3a9_40 := reached 20150501
theorem rule_1cd05361d3a9_40 (d : Nat) (h : check_1cd05361d3a9_40 d) (later : Nat) (le : d ≤ later) :
    check_1cd05361d3a9_40 later := reached_later h le
example : ¬ check_1cd05361d3a9_40 20150430 ∧ check_1cd05361d3a9_40 20150501 := by
  unfold check_1cd05361d3a9_40 reached
  decide

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_521b9a902060_23 (published day : Nat) := reached published day
theorem rule_521b9a902060_23 (published d later : Nat) (h : check_521b9a902060_23 published d) (le : d ≤ later) :
    check_521b9a902060_23 published later := reached_later h le
example : ¬ check_521b9a902060_23 20240229 20240228 := by
  unfold check_521b9a902060_23 reached
  decide
example : check_521b9a902060_23 20240229 20240229 ∧ check_521b9a902060_23 20240229 20240301 := by
  unfold check_521b9a902060_23 reached
  decide

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二十四条（节选）　本办法自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9f430f5395c_24 := reached 20091001
theorem rule_a9f430f5395c_24 (d : Nat) (h : check_a9f430f5395c_24 d) (later : Nat) (le : d ≤ later) :
    check_a9f430f5395c_24 later := reached_later h le
example : ¬ check_a9f430f5395c_24 20090930 ∧ check_a9f430f5395c_24 20091001 := by
  unfold check_a9f430f5395c_24 reached
  decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第八十一条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80715d826da0_81 := reached 20211201
theorem rule_80715d826da0_81 (d : Nat) (h : check_80715d826da0_81 d) (later : Nat) (le : d ≤ later) :
    check_80715d826da0_81 later := reached_later h le
example : ¬ check_80715d826da0_81 20211130 ∧ check_80715d826da0_81 20211201 := by
  unfold check_80715d826da0_81 reached
  decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第四十一条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afc6089e8fc8_41 := reached 20181001
theorem rule_afc6089e8fc8_41 (d : Nat) (h : check_afc6089e8fc8_41 d) (later : Nat) (le : d ≤ later) :
    check_afc6089e8fc8_41 later := reached_later h le
example : ¬ check_afc6089e8fc8_41 20180930 ∧ check_afc6089e8fc8_41 20181001 := by
  unfold check_afc6089e8fc8_41 reached
  decide

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第二十三条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92fbde378dae_23 := reached 20141001
theorem rule_92fbde378dae_23 (d : Nat) (h : check_92fbde378dae_23 d) (later : Nat) (le : d ≤ later) :
    check_92fbde378dae_23 later := reached_later h le
example : ¬ check_92fbde378dae_23 20140930 ∧ check_92fbde378dae_23 20141001 := by
  unfold check_92fbde378dae_23 reached
  decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三十九条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eec5fca10179_39 := reached 20100501
theorem rule_eec5fca10179_39 (d : Nat) (h : check_eec5fca10179_39 d) (later : Nat) (le : d ≤ later) :
    check_eec5fca10179_39 later := reached_later h le
example : ¬ check_eec5fca10179_39 20100430 ∧ check_eec5fca10179_39 20100501 := by
  unfold check_eec5fca10179_39 reached
  decide

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第二十五条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98023ace6ed6_25 := reached 20090301
theorem rule_98023ace6ed6_25 (d : Nat) (h : check_98023ace6ed6_25 d) (later : Nat) (le : d ≤ later) :
    check_98023ace6ed6_25 later := reached_later h le
example : ¬ check_98023ace6ed6_25 20090228 ∧ check_98023ace6ed6_25 20090301 := by
  unfold check_98023ace6ed6_25 reached
  decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第二十八条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80198ae73d36_28 := reached 20110101
theorem rule_80198ae73d36_28 (d : Nat) (h : check_80198ae73d36_28 d) (later : Nat) (le : d ≤ later) :
    check_80198ae73d36_28 later := reached_later h le
example : ¬ check_80198ae73d36_28 20101231 ∧ check_80198ae73d36_28 20110101 := by
  unfold check_80198ae73d36_28 reached
  decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2deb917b3d7_72 (published day : Nat) := reached published day
theorem rule_c2deb917b3d7_72 (published d later : Nat) (h : check_c2deb917b3d7_72 published d) (le : d ≤ later) :
    check_c2deb917b3d7_72 published later := reached_later h le
example : ¬ check_c2deb917b3d7_72 20240229 20240228 := by
  unfold check_c2deb917b3d7_72 reached
  decide
example : check_c2deb917b3d7_72 20240229 20240229 ∧ check_c2deb917b3d7_72 20240229 20240301 := by
  unfold check_c2deb917b3d7_72 reached
  decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第二十三条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72edbd6f5322_23 := reached 20040901
theorem rule_72edbd6f5322_23 (d : Nat) (h : check_72edbd6f5322_23 d) (later : Nat) (le : d ≤ later) :
    check_72edbd6f5322_23 later := reached_later h le
example : ¬ check_72edbd6f5322_23 20040831 ∧ check_72edbd6f5322_23 20040901 := by
  unfold check_72edbd6f5322_23 reached
  decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第三十二条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d4a8e95732d_32 := reached 20010901
theorem rule_9d4a8e95732d_32 (d : Nat) (h : check_9d4a8e95732d_32 d) (later : Nat) (le : d ≤ later) :
    check_9d4a8e95732d_32 later := reached_later h le
example : ¬ check_9d4a8e95732d_32 20010831 ∧ check_9d4a8e95732d_32 20010901 := by
  unfold check_9d4a8e95732d_32 reached
  decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第五十四条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_150bbff7aa16_54 := reached 20160101
theorem rule_150bbff7aa16_54 (d : Nat) (h : check_150bbff7aa16_54 d) (later : Nat) (le : d ≤ later) :
    check_150bbff7aa16_54 later := reached_later h le
example : ¬ check_150bbff7aa16_54 20151231 ∧ check_150bbff7aa16_54 20160101 := by
  unfold check_150bbff7aa16_54 reached
  decide

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第三十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82a0736ffbda_32 := reached 20220501
theorem rule_82a0736ffbda_32 (d : Nat) (h : check_82a0736ffbda_32 d) (later : Nat) (le : d ≤ later) :
    check_82a0736ffbda_32 later := reached_later h le
example : ¬ check_82a0736ffbda_32 20220430 ∧ check_82a0736ffbda_32 20220501 := by
  unfold check_82a0736ffbda_32 reached
  decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五十七条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_759c76a728db_57 := reached 20130101
theorem rule_759c76a728db_57 (d : Nat) (h : check_759c76a728db_57 d) (later : Nat) (le : d ≤ later) :
    check_759c76a728db_57 later := reached_later h le
example : ¬ check_759c76a728db_57 20121231 ∧ check_759c76a728db_57 20130101 := by
  unfold check_759c76a728db_57 reached
  decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17f102269b67_44 (published day : Nat) := reached published day
theorem rule_17f102269b67_44 (published d later : Nat) (h : check_17f102269b67_44 published d) (le : d ≤ later) :
    check_17f102269b67_44 published later := reached_later h le
example : ¬ check_17f102269b67_44 20240229 20240228 := by
  unfold check_17f102269b67_44 reached
  decide
example : check_17f102269b67_44 20240229 20240229 ∧ check_17f102269b67_44 20240229 20240301 := by
  unfold check_17f102269b67_44 reached
  decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第二十三条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7341430f932_23 := reached 20150501
theorem rule_c7341430f932_23 (d : Nat) (h : check_c7341430f932_23 d) (later : Nat) (le : d ≤ later) :
    check_c7341430f932_23 later := reached_later h le
example : ¬ check_c7341430f932_23 20150430 ∧ check_c7341430f932_23 20150501 := by
  unfold check_c7341430f932_23 reached
  decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cc5a206a9e2_19 := reached 20110101
theorem rule_5cc5a206a9e2_19 (d : Nat) (h : check_5cc5a206a9e2_19 d) (later : Nat) (le : d ≤ later) :
    check_5cc5a206a9e2_19 later := reached_later h le
example : ¬ check_5cc5a206a9e2_19 20101231 ∧ check_5cc5a206a9e2_19 20110101 := by
  unfold check_5cc5a206a9e2_19 reached
  decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第五十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66676db82969_52 := reached 20220501
theorem rule_66676db82969_52 (d : Nat) (h : check_66676db82969_52 d) (later : Nat) (le : d ≤ later) :
    check_66676db82969_52 later := reached_later h le
example : ¬ check_66676db82969_52 20220430 ∧ check_66676db82969_52 20220501 := by
  unfold check_66676db82969_52 reached
  decide

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第二十二条（节选）　本条例自2000年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84b1cc281337_22 := reached 20000801
theorem rule_84b1cc281337_22 (d : Nat) (h : check_84b1cc281337_22 d) (later : Nat) (le : d ≤ later) :
    check_84b1cc281337_22 later := reached_later h le
example : ¬ check_84b1cc281337_22 20000731 ∧ check_84b1cc281337_22 20000801 := by
  unfold check_84b1cc281337_22 reached
  decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第三十条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c57a82d2139_30 := reached 20070301
theorem rule_1c57a82d2139_30 (d : Nat) (h : check_1c57a82d2139_30 d) (later : Nat) (le : d ≤ later) :
    check_1c57a82d2139_30 later := reached_later h le
example : ¬ check_1c57a82d2139_30 20070228 ∧ check_1c57a82d2139_30 20070301 := by
  unfold check_1c57a82d2139_30 reached
  decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第五十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5de143724a26_50 := reached 20200101
theorem rule_5de143724a26_50 (d : Nat) (h : check_5de143724a26_50 d) (later : Nat) (le : d ≤ later) :
    check_5de143724a26_50 later := reached_later h le
example : ¬ check_5de143724a26_50 20191231 ∧ check_5de143724a26_50 20200101 := by
  unfold check_5de143724a26_50 reached
  decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十七条（节选）　本条例自2005年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c4888a1fbf9_27 := reached 20050601
theorem rule_3c4888a1fbf9_27 (d : Nat) (h : check_3c4888a1fbf9_27 d) (later : Nat) (le : d ≤ later) :
    check_3c4888a1fbf9_27 later := reached_later h le
example : ¬ check_3c4888a1fbf9_27 20050531 ∧ check_3c4888a1fbf9_27 20050601 := by
  unfold check_3c4888a1fbf9_27 reached
  decide

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二十五条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48f8df0f15a1_25 := reached 20090101
theorem rule_48f8df0f15a1_25 (d : Nat) (h : check_48f8df0f15a1_25 d) (later : Nat) (le : d ≤ later) :
    check_48f8df0f15a1_25 later := reached_later h le
example : ¬ check_48f8df0f15a1_25 20081231 ∧ check_48f8df0f15a1_25 20090101 := by
  unfold check_48f8df0f15a1_25 reached
  decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第三十三条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43566d1db24d_33 := reached 20191201
theorem rule_43566d1db24d_33 (d : Nat) (h : check_43566d1db24d_33 d) (later : Nat) (le : d ≤ later) :
    check_43566d1db24d_33 later := reached_later h le
example : ¬ check_43566d1db24d_33 20191130 ∧ check_43566d1db24d_33 20191201 := by
  unfold check_43566d1db24d_33 reached
  decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第五十二条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f2932b79cb1_52 := reached 20170501
theorem rule_8f2932b79cb1_52 (d : Nat) (h : check_8f2932b79cb1_52 d) (later : Nat) (le : d ≤ later) :
    check_8f2932b79cb1_52 later := reached_later h le
example : ¬ check_8f2932b79cb1_52 20170430 ∧ check_8f2932b79cb1_52 20170501 := by
  unfold check_8f2932b79cb1_52 reached
  decide

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第二十九条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9489090903e0_29 := reached 20230501
theorem rule_9489090903e0_29 (d : Nat) (h : check_9489090903e0_29 d) (later : Nat) (le : d ≤ later) :
    check_9489090903e0_29 later := reached_later h le
example : ¬ check_9489090903e0_29 20230430 ∧ check_9489090903e0_29 20230501 := by
  unfold check_9489090903e0_29 reached
  decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第三十六条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b363c780c26b_36 := reached 20111201
theorem rule_b363c780c26b_36 (d : Nat) (h : check_b363c780c26b_36 d) (later : Nat) (le : d ≤ later) :
    check_b363c780c26b_36 later := reached_later h le
example : ¬ check_b363c780c26b_36 20111130 ∧ check_b363c780c26b_36 20111201 := by
  unfold check_b363c780c26b_36 reached
  decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第五十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63d14417e4a3_52 := reached 20190301
theorem rule_63d14417e4a3_52 (d : Nat) (h : check_63d14417e4a3_52 d) (later : Nat) (le : d ≤ later) :
    check_63d14417e4a3_52 later := reached_later h le
example : ¬ check_63d14417e4a3_52 20190228 ∧ check_63d14417e4a3_52 20190301 := by
  unfold check_63d14417e4a3_52 reached
  decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第五十一条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_daf7360b461e_51 := reached 20241201
theorem rule_daf7360b461e_51 (d : Nat) (h : check_daf7360b461e_51 d) (later : Nat) (le : d ≤ later) :
    check_daf7360b461e_51 later := reached_later h le
example : ¬ check_daf7360b461e_51 20241130 ∧ check_daf7360b461e_51 20241201 := by
  unfold check_daf7360b461e_51 reached
  decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第四十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5a38bfea25f_45 := reached 20190301
theorem rule_a5a38bfea25f_45 (d : Nat) (h : check_a5a38bfea25f_45 d) (later : Nat) (le : d ≤ later) :
    check_a5a38bfea25f_45 later := reached_later h le
example : ¬ check_a5a38bfea25f_45 20190228 ∧ check_a5a38bfea25f_45 20190301 := by
  unfold check_a5a38bfea25f_45 reached
  decide

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第四十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff3fe3fcde9a_43 := reached 20210301
theorem rule_ff3fe3fcde9a_43 (d : Nat) (h : check_ff3fe3fcde9a_43 d) (later : Nat) (le : d ≤ later) :
    check_ff3fe3fcde9a_43 later := reached_later h le
example : ¬ check_ff3fe3fcde9a_43 20210228 ∧ check_ff3fe3fcde9a_43 20210301 := by
  unfold check_ff3fe3fcde9a_43 reached
  decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第五十八条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd78f67ece92_58 := reached 20180301
theorem rule_fd78f67ece92_58 (d : Nat) (h : check_fd78f67ece92_58 d) (later : Nat) (le : d ≤ later) :
    check_fd78f67ece92_58 later := reached_later h le
example : ¬ check_fd78f67ece92_58 20180228 ∧ check_fd78f67ece92_58 20180301 := by
  unfold check_fd78f67ece92_58 reached
  decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第三十四条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5990905d99be_34 := reached 20150801
theorem rule_5990905d99be_34 (d : Nat) (h : check_5990905d99be_34 d) (later : Nat) (le : d ≤ later) :
    check_5990905d99be_34 later := reached_later h le
example : ¬ check_5990905d99be_34 20150731 ∧ check_5990905d99be_34 20150801 := by
  unfold check_5990905d99be_34 reached
  decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60a15d8de365_18 := reached 20170301
theorem rule_60a15d8de365_18 (d : Nat) (h : check_60a15d8de365_18 d) (later : Nat) (le : d ≤ later) :
    check_60a15d8de365_18 later := reached_later h le
example : ¬ check_60a15d8de365_18 20170228 ∧ check_60a15d8de365_18 20170301 := by
  unfold check_60a15d8de365_18 reached
  decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第三十五条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_430f518651dd_35 := reached 19990101
theorem rule_430f518651dd_35 (d : Nat) (h : check_430f518651dd_35 d) (later : Nat) (le : d ≤ later) :
    check_430f518651dd_35 later := reached_later h le
example : ¬ check_430f518651dd_35 19981231 ∧ check_430f518651dd_35 19990101 := by
  unfold check_430f518651dd_35 reached
  decide

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第二十三条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e55ba3290d47_23 := reached 20060301
theorem rule_e55ba3290d47_23 (d : Nat) (h : check_e55ba3290d47_23 d) (later : Nat) (le : d ≤ later) :
    check_e55ba3290d47_23 later := reached_later h le
example : ¬ check_e55ba3290d47_23 20060228 ∧ check_e55ba3290d47_23 20060301 := by
  unfold check_e55ba3290d47_23 reached
  decide

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第三十条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77dfcd2e29d2_30 := reached 20200501
theorem rule_77dfcd2e29d2_30 (d : Nat) (h : check_77dfcd2e29d2_30 d) (later : Nat) (le : d ≤ later) :
    check_77dfcd2e29d2_30 later := reached_later h le
example : ¬ check_77dfcd2e29d2_30 20200430 ∧ check_77dfcd2e29d2_30 20200501 := by
  unfold check_77dfcd2e29d2_30 reached
  decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第五十五条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce61188afabf_55 := reached 20221201
theorem rule_ce61188afabf_55 (d : Nat) (h : check_ce61188afabf_55 d) (later : Nat) (le : d ≤ later) :
    check_ce61188afabf_55 later := reached_later h le
example : ¬ check_ce61188afabf_55 20221130 ∧ check_ce61188afabf_55 20221201 := by
  unfold check_ce61188afabf_55 reached
  decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第五十五条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e49854159e3_55 := reached 20211001
theorem rule_1e49854159e3_55 (d : Nat) (h : check_1e49854159e3_55 d) (later : Nat) (le : d ≤ later) :
    check_1e49854159e3_55 later := reached_later h le
example : ¬ check_1e49854159e3_55 20210930 ∧ check_1e49854159e3_55 20211001 := by
  unfold check_1e49854159e3_55 reached
  decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第二十四条（节选）　本条例自2006年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0080b88d8c11_24 := reached 20060401
theorem rule_0080b88d8c11_24 (d : Nat) (h : check_0080b88d8c11_24 d) (later : Nat) (le : d ≤ later) :
    check_0080b88d8c11_24 later := reached_later h le
example : ¬ check_0080b88d8c11_24 20060331 ∧ check_0080b88d8c11_24 20060401 := by
  unfold check_0080b88d8c11_24 reached
  decide

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e049e6c4dd10_34 (published day : Nat) := reached published day
theorem rule_e049e6c4dd10_34 (published d later : Nat) (h : check_e049e6c4dd10_34 published d) (le : d ≤ later) :
    check_e049e6c4dd10_34 published later := reached_later h le
example : ¬ check_e049e6c4dd10_34 20240229 20240228 := by
  unfold check_e049e6c4dd10_34 reached
  decide
example : check_e049e6c4dd10_34 20240229 20240229 ∧ check_e049e6c4dd10_34 20240229 20240301 := by
  unfold check_e049e6c4dd10_34 reached
  decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第五十一条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccf36245318f_51 := reached 20201201
theorem rule_ccf36245318f_51 (d : Nat) (h : check_ccf36245318f_51 d) (later : Nat) (le : d ≤ later) :
    check_ccf36245318f_51 later := reached_later h le
example : ¬ check_ccf36245318f_51 20201130 ∧ check_ccf36245318f_51 20201201 := by
  unfold check_ccf36245318f_51 reached
  decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第五十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5df0436db855_55 := reached 20170101
theorem rule_5df0436db855_55 (d : Nat) (h : check_5df0436db855_55 d) (later : Nat) (le : d ≤ later) :
    check_5df0436db855_55 later := reached_later h le
example : ¬ check_5df0436db855_55 20161231 ∧ check_5df0436db855_55 20170101 := by
  unfold check_5df0436db855_55 reached
  decide

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第二十一条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b254fc823888_21 := reached 20071001
theorem rule_b254fc823888_21 (d : Nat) (h : check_b254fc823888_21 d) (later : Nat) (le : d ≤ later) :
    check_b254fc823888_21 later := reached_later h le
example : ¬ check_b254fc823888_21 20070930 ∧ check_b254fc823888_21 20071001 := by
  unfold check_b254fc823888_21 reached
  decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第四十六条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ff0dd7d5023_46 := reached 20080301
theorem rule_0ff0dd7d5023_46 (d : Nat) (h : check_0ff0dd7d5023_46 d) (later : Nat) (le : d ≤ later) :
    check_0ff0dd7d5023_46 later := reached_later h le
example : ¬ check_0ff0dd7d5023_46 20080229 ∧ check_0ff0dd7d5023_46 20080301 := by
  unfold check_0ff0dd7d5023_46 reached
  decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十八条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3947e19bafc_28 := reached 20070101
theorem rule_e3947e19bafc_28 (d : Nat) (h : check_e3947e19bafc_28 d) (later : Nat) (le : d ≤ later) :
    check_e3947e19bafc_28 later := reached_later h le
example : ¬ check_e3947e19bafc_28 20061231 ∧ check_e3947e19bafc_28 20070101 := by
  unfold check_e3947e19bafc_28 reached
  decide

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十八条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa4c9ac8c224_28 := reached 20181101
theorem rule_aa4c9ac8c224_28 (d : Nat) (h : check_aa4c9ac8c224_28 d) (later : Nat) (le : d ≤ later) :
    check_aa4c9ac8c224_28 later := reached_later h le
example : ¬ check_aa4c9ac8c224_28 20181031 ∧ check_aa4c9ac8c224_28 20181101 := by
  unfold check_aa4c9ac8c224_28 reached
  decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第五十七条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9394495c249c_57 := reached 20190901
theorem rule_9394495c249c_57 (d : Nat) (h : check_9394495c249c_57 d) (later : Nat) (le : d ≤ later) :
    check_9394495c249c_57 later := reached_later h le
example : ¬ check_9394495c249c_57 20190831 ∧ check_9394495c249c_57 20190901 := by
  unfold check_9394495c249c_57 reached
  decide

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第四十四条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1933e621584d_44 := reached 20221101
theorem rule_1933e621584d_44 (d : Nat) (h : check_1933e621584d_44 d) (later : Nat) (le : d ≤ later) :
    check_1933e621584d_44 later := reached_later h le
example : ¬ check_1933e621584d_44 20221031 ∧ check_1933e621584d_44 20221101 := by
  unfold check_1933e621584d_44 reached
  decide

end LocalLaw.Supplement
