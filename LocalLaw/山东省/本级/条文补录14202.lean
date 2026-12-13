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

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第三十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b88a6d440bb4_30 := reached 20130101
theorem rule_b88a6d440bb4_30 (d : Nat) (h : check_b88a6d440bb4_30 d) (later : Nat) (le : d ≤ later) :
    check_b88a6d440bb4_30 later := reached_later h le
example : ¬ check_b88a6d440bb4_30 20121231 ∧ check_b88a6d440bb4_30 20130101 := by
  unfold check_b88a6d440bb4_30 reached
  decide

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第五十二条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e416b85a7b66_52 := reached 20241201
theorem rule_e416b85a7b66_52 (d : Nat) (h : check_e416b85a7b66_52 d) (later : Nat) (le : d ≤ later) :
    check_e416b85a7b66_52 later := reached_later h le
example : ¬ check_e416b85a7b66_52 20241130 ∧ check_e416b85a7b66_52 20241201 := by
  unfold check_e416b85a7b66_52 reached
  decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四十六条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed4cfe40233d_46 := reached 20031101
theorem rule_ed4cfe40233d_46 (d : Nat) (h : check_ed4cfe40233d_46 d) (later : Nat) (le : d ≤ later) :
    check_ed4cfe40233d_46 later := reached_later h le
example : ¬ check_ed4cfe40233d_46 20031031 ∧ check_ed4cfe40233d_46 20031101 := by
  unfold check_ed4cfe40233d_46 reached
  decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八十四条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a45af942e52_84 := reached 20090501
theorem rule_4a45af942e52_84 (d : Nat) (h : check_4a45af942e52_84 d) (later : Nat) (le : d ≤ later) :
    check_4a45af942e52_84 later := reached_later h le
example : ¬ check_4a45af942e52_84 20090430 ∧ check_4a45af942e52_84 20090501 := by
  unfold check_4a45af942e52_84 reached
  decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第四十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_199caf521fb5_45 := reached 20220301
theorem rule_199caf521fb5_45 (d : Nat) (h : check_199caf521fb5_45 d) (later : Nat) (le : d ≤ later) :
    check_199caf521fb5_45 later := reached_later h le
example : ¬ check_199caf521fb5_45 20220228 ∧ check_199caf521fb5_45 20220301 := by
  unfold check_199caf521fb5_45 reached
  decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第五十六条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb386d22c9e8_56 := reached 20110301
theorem rule_eb386d22c9e8_56 (d : Nat) (h : check_eb386d22c9e8_56 d) (later : Nat) (le : d ≤ later) :
    check_eb386d22c9e8_56 later := reached_later h le
example : ¬ check_eb386d22c9e8_56 20110228 ∧ check_eb386d22c9e8_56 20110301 := by
  unfold check_eb386d22c9e8_56 reached
  decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第四十条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_effea198ecce_40 := reached 20010101
theorem rule_effea198ecce_40 (d : Nat) (h : check_effea198ecce_40 d) (later : Nat) (le : d ≤ later) :
    check_effea198ecce_40 later := reached_later h le
example : ¬ check_effea198ecce_40 20001231 ∧ check_effea198ecce_40 20010101 := by
  unfold check_effea198ecce_40 reached
  decide

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十九条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7e696fad17c_49 := reached 20220501
theorem rule_b7e696fad17c_49 (d : Nat) (h : check_b7e696fad17c_49 d) (later : Nat) (le : d ≤ later) :
    check_b7e696fad17c_49 later := reached_later h le
example : ¬ check_b7e696fad17c_49 20220430 ∧ check_b7e696fad17c_49 20220501 := by
  unfold check_b7e696fad17c_49 reached
  decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第二十六条（节选）　本规定自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dbd15b1fc65_26 := reached 20051201
theorem rule_5dbd15b1fc65_26 (d : Nat) (h : check_5dbd15b1fc65_26 d) (later : Nat) (le : d ≤ later) :
    check_5dbd15b1fc65_26 later := reached_later h le
example : ¬ check_5dbd15b1fc65_26 20051130 ∧ check_5dbd15b1fc65_26 20051201 := by
  unfold check_5dbd15b1fc65_26 reached
  decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第六十四条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9e5e12fe0d8_64 := reached 20190601
theorem rule_d9e5e12fe0d8_64 (d : Nat) (h : check_d9e5e12fe0d8_64 d) (later : Nat) (le : d ≤ later) :
    check_d9e5e12fe0d8_64 later := reached_later h le
example : ¬ check_d9e5e12fe0d8_64 20190531 ∧ check_d9e5e12fe0d8_64 20190601 := by
  unfold check_d9e5e12fe0d8_64 reached
  decide

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十九条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26cb8dfb4534_19 := reached 20040101
theorem rule_26cb8dfb4534_19 (d : Nat) (h : check_26cb8dfb4534_19 d) (later : Nat) (le : d ≤ later) :
    check_26cb8dfb4534_19 later := reached_later h le
example : ¬ check_26cb8dfb4534_19 20031231 ∧ check_26cb8dfb4534_19 20040101 := by
  unfold check_26cb8dfb4534_19 reached
  decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第四十条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dc624140249_40 := reached 20220701
theorem rule_9dc624140249_40 (d : Nat) (h : check_9dc624140249_40 d) (later : Nat) (le : d ≤ later) :
    check_9dc624140249_40 later := reached_later h le
example : ¬ check_9dc624140249_40 20220630 ∧ check_9dc624140249_40 20220701 := by
  unfold check_9dc624140249_40 reached
  decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十八条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a2b9f1a077d_48 := reached 20220701
theorem rule_4a2b9f1a077d_48 (d : Nat) (h : check_4a2b9f1a077d_48 d) (later : Nat) (le : d ≤ later) :
    check_4a2b9f1a077d_48 later := reached_later h le
example : ¬ check_4a2b9f1a077d_48 20220630 ∧ check_4a2b9f1a077d_48 20220701 := by
  unfold check_4a2b9f1a077d_48 reached
  decide

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a8782d81a4a_21 (published day : Nat) := reached published day
theorem rule_4a8782d81a4a_21 (published d later : Nat) (h : check_4a8782d81a4a_21 published d) (le : d ≤ later) :
    check_4a8782d81a4a_21 published later := reached_later h le
example : ¬ check_4a8782d81a4a_21 20240229 20240228 := by
  unfold check_4a8782d81a4a_21 reached
  decide
example : check_4a8782d81a4a_21 20240229 20240229 ∧ check_4a8782d81a4a_21 20240229 20240301 := by
  unfold check_4a8782d81a4a_21 reached
  decide

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第六十二条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3e16226b9ab_62 := reached 20150101
theorem rule_e3e16226b9ab_62 (d : Nat) (h : check_e3e16226b9ab_62 d) (later : Nat) (le : d ≤ later) :
    check_e3e16226b9ab_62 later := reached_later h le
example : ¬ check_e3e16226b9ab_62 20141231 ∧ check_e3e16226b9ab_62 20150101 := by
  unfold check_e3e16226b9ab_62 reached
  decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十五条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35c975c35eb8_45 := reached 20000101
theorem rule_35c975c35eb8_45 (d : Nat) (h : check_35c975c35eb8_45 d) (later : Nat) (le : d ≤ later) :
    check_35c975c35eb8_45 later := reached_later h le
example : ¬ check_35c975c35eb8_45 19991231 ∧ check_35c975c35eb8_45 20000101 := by
  unfold check_35c975c35eb8_45 reached
  decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第四十二条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9575b7730ced_42 := reached 20120501
theorem rule_9575b7730ced_42 (d : Nat) (h : check_9575b7730ced_42 d) (later : Nat) (le : d ≤ later) :
    check_9575b7730ced_42 later := reached_later h le
example : ¬ check_9575b7730ced_42 20120430 ∧ check_9575b7730ced_42 20120501 := by
  unfold check_9575b7730ced_42 reached
  decide

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_227739402b9a_47 := reached 20220101
theorem rule_227739402b9a_47 (d : Nat) (h : check_227739402b9a_47 d) (later : Nat) (le : d ≤ later) :
    check_227739402b9a_47 later := reached_later h le
example : ¬ check_227739402b9a_47 20211231 ∧ check_227739402b9a_47 20220101 := by
  unfold check_227739402b9a_47 reached
  decide

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第四十五条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62624f09fc8b_45 := reached 20091101
theorem rule_62624f09fc8b_45 (d : Nat) (h : check_62624f09fc8b_45 d) (later : Nat) (le : d ≤ later) :
    check_62624f09fc8b_45 later := reached_later h le
example : ¬ check_62624f09fc8b_45 20091031 ∧ check_62624f09fc8b_45 20091101 := by
  unfold check_62624f09fc8b_45 reached
  decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十八条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db26ec271489_38 := reached 20040701
theorem rule_db26ec271489_38 (d : Nat) (h : check_db26ec271489_38 d) (later : Nat) (le : d ≤ later) :
    check_db26ec271489_38 later := reached_later h le
example : ¬ check_db26ec271489_38 20040630 ∧ check_db26ec271489_38 20040701 := by
  unfold check_db26ec271489_38 reached
  decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十五条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e08a8f891a9_45 := reached 20121201
theorem rule_0e08a8f891a9_45 (d : Nat) (h : check_0e08a8f891a9_45 d) (later : Nat) (le : d ≤ later) :
    check_0e08a8f891a9_45 later := reached_later h le
example : ¬ check_0e08a8f891a9_45 20121130 ∧ check_0e08a8f891a9_45 20121201 := by
  unfold check_0e08a8f891a9_45 reached
  decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93c4d81f64b3_36 := reached 20220101
theorem rule_93c4d81f64b3_36 (d : Nat) (h : check_93c4d81f64b3_36 d) (later : Nat) (le : d ≤ later) :
    check_93c4d81f64b3_36 later := reached_later h le
example : ¬ check_93c4d81f64b3_36 20211231 ∧ check_93c4d81f64b3_36 20220101 := by
  unfold check_93c4d81f64b3_36 reached
  decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第四十二条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa7b921a7565_42 := reached 20040701
theorem rule_aa7b921a7565_42 (d : Nat) (h : check_aa7b921a7565_42 d) (later : Nat) (le : d ≤ later) :
    check_aa7b921a7565_42 later := reached_later h le
example : ¬ check_aa7b921a7565_42 20040630 ∧ check_aa7b921a7565_42 20040701 := by
  unfold check_aa7b921a7565_42 reached
  decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第三十二条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd437c1825a7_32 := reached 20090301
theorem rule_cd437c1825a7_32 (d : Nat) (h : check_cd437c1825a7_32 d) (later : Nat) (le : d ≤ later) :
    check_cd437c1825a7_32 later := reached_later h le
example : ¬ check_cd437c1825a7_32 20090228 ∧ check_cd437c1825a7_32 20090301 := by
  unfold check_cd437c1825a7_32 reached
  decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十九条（节选）　本条例自2001年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f95209abc2d_39 := reached 20010601
theorem rule_6f95209abc2d_39 (d : Nat) (h : check_6f95209abc2d_39 d) (later : Nat) (le : d ≤ later) :
    check_6f95209abc2d_39 later := reached_later h le
example : ¬ check_6f95209abc2d_39 20010531 ∧ check_6f95209abc2d_39 20010601 := by
  unfold check_6f95209abc2d_39 reached
  decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第六十八条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9086c9792e3b_68 := reached 20110301
theorem rule_9086c9792e3b_68 (d : Nat) (h : check_9086c9792e3b_68 d) (later : Nat) (le : d ≤ later) :
    check_9086c9792e3b_68 later := reached_later h le
example : ¬ check_9086c9792e3b_68 20110228 ∧ check_9086c9792e3b_68 20110301 := by
  unfold check_9086c9792e3b_68 reached
  decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第三十一条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5adfa62d31a_31 := reached 20030301
theorem rule_f5adfa62d31a_31 (d : Nat) (h : check_f5adfa62d31a_31 d) (later : Nat) (le : d ≤ later) :
    check_f5adfa62d31a_31 later := reached_later h le
example : ¬ check_f5adfa62d31a_31 20030228 ∧ check_f5adfa62d31a_31 20030301 := by
  unfold check_f5adfa62d31a_31 reached
  decide

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第四十条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6384622f691_40 := reached 20030301
theorem rule_e6384622f691_40 (d : Nat) (h : check_e6384622f691_40 d) (later : Nat) (le : d ≤ later) :
    check_e6384622f691_40 later := reached_later h le
example : ¬ check_e6384622f691_40 20030228 ∧ check_e6384622f691_40 20030301 := by
  unfold check_e6384622f691_40 reached
  decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第五十三条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14f0b1457cd0_53 := reached 20191001
theorem rule_14f0b1457cd0_53 (d : Nat) (h : check_14f0b1457cd0_53 d) (later : Nat) (le : d ≤ later) :
    check_14f0b1457cd0_53 later := reached_later h le
example : ¬ check_14f0b1457cd0_53 20190930 ∧ check_14f0b1457cd0_53 20191001 := by
  unfold check_14f0b1457cd0_53 reached
  decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第七十二条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9015641e74c_72 := reached 20101201
theorem rule_b9015641e74c_72 (d : Nat) (h : check_b9015641e74c_72 d) (later : Nat) (le : d ≤ later) :
    check_b9015641e74c_72 later := reached_later h le
example : ¬ check_b9015641e74c_72 20101130 ∧ check_b9015641e74c_72 20101201 := by
  unfold check_b9015641e74c_72 reached
  decide

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第四十条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39e54b726faf_40 := reached 20111001
theorem rule_39e54b726faf_40 (d : Nat) (h : check_39e54b726faf_40 d) (later : Nat) (le : d ≤ later) :
    check_39e54b726faf_40 later := reached_later h le
example : ¬ check_39e54b726faf_40 20110930 ∧ check_39e54b726faf_40 20111001 := by
  unfold check_39e54b726faf_40 reached
  decide

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十八条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_362e5db5185c_48 := reached 20151201
theorem rule_362e5db5185c_48 (d : Nat) (h : check_362e5db5185c_48 d) (later : Nat) (le : d ≤ later) :
    check_362e5db5185c_48 later := reached_later h le
example : ¬ check_362e5db5185c_48 20151130 ∧ check_362e5db5185c_48 20151201 := by
  unfold check_362e5db5185c_48 reached
  decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第五十四条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e65b85b63f3_54 := reached 20170801
theorem rule_9e65b85b63f3_54 (d : Nat) (h : check_9e65b85b63f3_54 d) (later : Nat) (le : d ≤ later) :
    check_9e65b85b63f3_54 later := reached_later h le
example : ¬ check_9e65b85b63f3_54 20170731 ∧ check_9e65b85b63f3_54 20170801 := by
  unfold check_9e65b85b63f3_54 reached
  decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五十五条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ca261700e48_55 := reached 20170601
theorem rule_9ca261700e48_55 (d : Nat) (h : check_9ca261700e48_55 d) (later : Nat) (le : d ≤ later) :
    check_9ca261700e48_55 later := reached_later h le
example : ¬ check_9ca261700e48_55 20170531 ∧ check_9ca261700e48_55 20170601 := by
  unfold check_9ca261700e48_55 reached
  decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第五十二条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_320154dd1bad_52 := reached 20051201
theorem rule_320154dd1bad_52 (d : Nat) (h : check_320154dd1bad_52 d) (later : Nat) (le : d ≤ later) :
    check_320154dd1bad_52 later := reached_later h le
example : ¬ check_320154dd1bad_52 20051130 ∧ check_320154dd1bad_52 20051201 := by
  unfold check_320154dd1bad_52 reached
  decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五十五条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7c97ebb36e0_55 := reached 20010101
theorem rule_f7c97ebb36e0_55 (d : Nat) (h : check_f7c97ebb36e0_55 d) (later : Nat) (le : d ≤ later) :
    check_f7c97ebb36e0_55 later := reached_later h le
example : ¬ check_f7c97ebb36e0_55 20001231 ∧ check_f7c97ebb36e0_55 20010101 := by
  unfold check_f7c97ebb36e0_55 reached
  decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第五十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_538932b88f87_50 := reached 19980101
theorem rule_538932b88f87_50 (d : Nat) (h : check_538932b88f87_50 d) (later : Nat) (le : d ≤ later) :
    check_538932b88f87_50 later := reached_later h le
example : ¬ check_538932b88f87_50 19971231 ∧ check_538932b88f87_50 19980101 := by
  unfold check_538932b88f87_50 reached
  decide

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf0311615987_43 (published day : Nat) := reached published day
theorem rule_cf0311615987_43 (published d later : Nat) (h : check_cf0311615987_43 published d) (le : d ≤ later) :
    check_cf0311615987_43 published later := reached_later h le
example : ¬ check_cf0311615987_43 20240229 20240228 := by
  unfold check_cf0311615987_43 reached
  decide
example : check_cf0311615987_43 20240229 20240229 ∧ check_cf0311615987_43 20240229 20240301 := by
  unfold check_cf0311615987_43 reached
  decide

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三十六条（节选）　本条例自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d05e811d8f05_36 := reached 20001201
theorem rule_d05e811d8f05_36 (d : Nat) (h : check_d05e811d8f05_36 d) (later : Nat) (le : d ≤ later) :
    check_d05e811d8f05_36 later := reached_later h le
example : ¬ check_d05e811d8f05_36 20001130 ∧ check_d05e811d8f05_36 20001201 := by
  unfold check_d05e811d8f05_36 reached
  decide

end LocalLaw.Supplement
