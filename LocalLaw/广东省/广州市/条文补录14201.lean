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

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第二十条（节选）　本规定自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_710ef395e3dc_20 := reached 20260201
theorem rule_710ef395e3dc_20 (d : Nat) (h : check_710ef395e3dc_20 d) (later : Nat) (le : d ≤ later) :
    check_710ef395e3dc_20 later := reached_later h le
example : ¬ check_710ef395e3dc_20 20260131 ∧ check_710ef395e3dc_20 20260201 := by
  unfold check_710ef395e3dc_20 reached
  decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第六十三条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49c462488d24_63 := reached 20120701
theorem rule_49c462488d24_63 (d : Nat) (h : check_49c462488d24_63 d) (later : Nat) (le : d ≤ later) :
    check_49c462488d24_63 later := reached_later h le
example : ¬ check_49c462488d24_63 20120630 ∧ check_49c462488d24_63 20120701 := by
  unfold check_49c462488d24_63 reached
  decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第二十九条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae28ce52073e_29 := reached 19991001
theorem rule_ae28ce52073e_29 (d : Nat) (h : check_ae28ce52073e_29 d) (later : Nat) (le : d ≤ later) :
    check_ae28ce52073e_29 later := reached_later h le
example : ¬ check_ae28ce52073e_29 19990930 ∧ check_ae28ce52073e_29 19991001 := by
  unfold check_ae28ce52073e_29 reached
  decide

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十六条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fcdfb0695fa_26 := reached 20050701
theorem rule_9fcdfb0695fa_26 (d : Nat) (h : check_9fcdfb0695fa_26 d) (later : Nat) (le : d ≤ later) :
    check_9fcdfb0695fa_26 later := reached_later h le
example : ¬ check_9fcdfb0695fa_26 20050630 ∧ check_9fcdfb0695fa_26 20050701 := by
  unfold check_9fcdfb0695fa_26 reached
  decide

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十八条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee33a9bef93f_58 := reached 20120101
theorem rule_ee33a9bef93f_58 (d : Nat) (h : check_ee33a9bef93f_58 d) (later : Nat) (le : d ≤ later) :
    check_ee33a9bef93f_58 later := reached_later h le
example : ¬ check_ee33a9bef93f_58 20111231 ∧ check_ee33a9bef93f_58 20120101 := by
  unfold check_ee33a9bef93f_58 reached
  decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第五十条（节选）　本条例自2010年8月8日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8e710213dd4_50 := reached 20100808
theorem rule_f8e710213dd4_50 (d : Nat) (h : check_f8e710213dd4_50 d) (later : Nat) (le : d ≤ later) :
    check_f8e710213dd4_50 later := reached_later h le
example : ¬ check_f8e710213dd4_50 20100807 ∧ check_f8e710213dd4_50 20100808 := by
  unfold check_f8e710213dd4_50 reached
  decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五十八条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0555304d246_58 := reached 20150501
theorem rule_c0555304d246_58 (d : Nat) (h : check_c0555304d246_58 d) (later : Nat) (le : d ≤ later) :
    check_c0555304d246_58 later := reached_later h le
example : ¬ check_c0555304d246_58 20150430 ∧ check_c0555304d246_58 20150501 := by
  unfold check_c0555304d246_58 reached
  decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第六十三条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac70a1a9a5c4_63 := reached 20091101
theorem rule_ac70a1a9a5c4_63 (d : Nat) (h : check_ac70a1a9a5c4_63 d) (later : Nat) (le : d ≤ later) :
    check_ac70a1a9a5c4_63 later := reached_later h le
example : ¬ check_ac70a1a9a5c4_63 20091031 ∧ check_ac70a1a9a5c4_63 20091101 := by
  unfold check_ac70a1a9a5c4_63 reached
  decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第三十二条（节选）　本规定自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a711f98c7327_32 := reached 20120101
theorem rule_a711f98c7327_32 (d : Nat) (h : check_a711f98c7327_32 d) (later : Nat) (le : d ≤ later) :
    check_a711f98c7327_32 later := reached_later h le
example : ¬ check_a711f98c7327_32 20111231 ∧ check_a711f98c7327_32 20120101 := by
  unfold check_a711f98c7327_32 reached
  decide

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第七十七条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2779f59e98d6_77 := reached 20140901
theorem rule_2779f59e98d6_77 (d : Nat) (h : check_2779f59e98d6_77 d) (later : Nat) (le : d ≤ later) :
    check_2779f59e98d6_77 later := reached_later h le
example : ¬ check_2779f59e98d6_77 20140831 ∧ check_2779f59e98d6_77 20140901 := by
  unfold check_2779f59e98d6_77 reached
  decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十五条（节选）　本规定自2017年12月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7d4bffbd845_55 := reached 20171201
theorem rule_a7d4bffbd845_55 (d : Nat) (h : check_a7d4bffbd845_55 d) (later : Nat) (le : d ≤ later) :
    check_a7d4bffbd845_55 later := reached_later h le
example : ¬ check_a7d4bffbd845_55 20171130 ∧ check_a7d4bffbd845_55 20171201 := by
  unfold check_a7d4bffbd845_55 reached
  decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第七十六条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_394abda6a156_76 := reached 20251201
theorem rule_394abda6a156_76 (d : Nat) (h : check_394abda6a156_76 d) (later : Nat) (le : d ≤ later) :
    check_394abda6a156_76 later := reached_later h le
example : ¬ check_394abda6a156_76 20251130 ∧ check_394abda6a156_76 20251201 := by
  unfold check_394abda6a156_76 reached
  decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七十八条（节选）　本办法自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c864b564e634_78 := reached 20010501
theorem rule_c864b564e634_78 (d : Nat) (h : check_c864b564e634_78 d) (later : Nat) (le : d ≤ later) :
    check_c864b564e634_78 later := reached_later h le
example : ¬ check_c864b564e634_78 20010430 ∧ check_c864b564e634_78 20010501 := by
  unfold check_c864b564e634_78 reached
  decide

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十八条（节选）　本条例自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2697bb2360ec_18 := reached 19990701
theorem rule_2697bb2360ec_18 (d : Nat) (h : check_2697bb2360ec_18 d) (later : Nat) (le : d ≤ later) :
    check_2697bb2360ec_18 later := reached_later h le
example : ¬ check_2697bb2360ec_18 19990630 ∧ check_2697bb2360ec_18 19990701 := by
  unfold check_2697bb2360ec_18 reached
  decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四十七条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc21165aaf13_47 := reached 20090901
theorem rule_cc21165aaf13_47 (d : Nat) (h : check_cc21165aaf13_47 d) (later : Nat) (le : d ≤ later) :
    check_cc21165aaf13_47 later := reached_later h le
example : ¬ check_cc21165aaf13_47 20090831 ∧ check_cc21165aaf13_47 20090901 := by
  unfold check_cc21165aaf13_47 reached
  decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五十四条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05334fdfe300_54 := reached 20071001
theorem rule_05334fdfe300_54 (d : Nat) (h : check_05334fdfe300_54 d) (later : Nat) (le : d ≤ later) :
    check_05334fdfe300_54 later := reached_later h le
example : ¬ check_05334fdfe300_54 20070930 ∧ check_05334fdfe300_54 20071001 := by
  unfold check_05334fdfe300_54 reached
  decide

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十五条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3c0c3cf606d_25 := reached 19990101
theorem rule_c3c0c3cf606d_25 (d : Nat) (h : check_c3c0c3cf606d_25 d) (later : Nat) (le : d ≤ later) :
    check_c3c0c3cf606d_25 later := reached_later h le
example : ¬ check_c3c0c3cf606d_25 19981231 ∧ check_c3c0c3cf606d_25 19990101 := by
  unfold check_c3c0c3cf606d_25 reached
  decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第四十一条（节选）　本规定自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b8b8c0ce158_41 := reached 20100601
theorem rule_9b8b8c0ce158_41 (d : Nat) (h : check_9b8b8c0ce158_41 d) (later : Nat) (le : d ≤ later) :
    check_9b8b8c0ce158_41 later := reached_later h le
example : ¬ check_9b8b8c0ce158_41 20100531 ∧ check_9b8b8c0ce158_41 20100601 := by
  unfold check_9b8b8c0ce158_41 reached
  decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六十七条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf01e52da037_67 := reached 20080301
theorem rule_bf01e52da037_67 (d : Nat) (h : check_bf01e52da037_67 d) (later : Nat) (le : d ≤ later) :
    check_bf01e52da037_67 later := reached_later h le
example : ¬ check_bf01e52da037_67 20080229 ∧ check_bf01e52da037_67 20080301 := by
  unfold check_bf01e52da037_67 reached
  decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第六十二条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d783a2744d0_62 := reached 20210601
theorem rule_9d783a2744d0_62 (d : Nat) (h : check_9d783a2744d0_62 d) (later : Nat) (le : d ≤ later) :
    check_9d783a2744d0_62 later := reached_later h le
example : ¬ check_9d783a2744d0_62 20210531 ∧ check_9d783a2744d0_62 20210601 := by
  unfold check_9d783a2744d0_62 reached
  decide

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三十六条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8ecd6139c28_36 := reached 20030101
theorem rule_b8ecd6139c28_36 (d : Nat) (h : check_b8ecd6139c28_36 d) (later : Nat) (le : d ≤ later) :
    check_b8ecd6139c28_36 later := reached_later h le
example : ¬ check_b8ecd6139c28_36 20021231 ∧ check_b8ecd6139c28_36 20030101 := by
  unfold check_b8ecd6139c28_36 reached
  decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第三十一条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6da637f67460_31 := reached 20100901
theorem rule_6da637f67460_31 (d : Nat) (h : check_6da637f67460_31 d) (later : Nat) (le : d ≤ later) :
    check_6da637f67460_31 later := reached_later h le
example : ¬ check_6da637f67460_31 20100831 ∧ check_6da637f67460_31 20100901 := by
  unfold check_6da637f67460_31 reached
  decide

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十八条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82e2f0530a7e_28 := reached 20010101
theorem rule_82e2f0530a7e_28 (d : Nat) (h : check_82e2f0530a7e_28 d) (later : Nat) (le : d ≤ later) :
    check_82e2f0530a7e_28 later := reached_later h le
example : ¬ check_82e2f0530a7e_28 20001231 ∧ check_82e2f0530a7e_28 20010101 := by
  unfold check_82e2f0530a7e_28 reached
  decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十八条（节选）　本规定自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e055e87aa3da_48 := reached 20130501
theorem rule_e055e87aa3da_48 (d : Nat) (h : check_e055e87aa3da_48 d) (later : Nat) (le : d ≤ later) :
    check_e055e87aa3da_48 later := reached_later h le
example : ¬ check_e055e87aa3da_48 20130430 ∧ check_e055e87aa3da_48 20130501 := by
  unfold check_e055e87aa3da_48 reached
  decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第七十条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7b9a5611aae_70 := reached 20081201
theorem rule_f7b9a5611aae_70 (d : Nat) (h : check_f7b9a5611aae_70 d) (later : Nat) (le : d ≤ later) :
    check_f7b9a5611aae_70 later := reached_later h le
example : ¬ check_f7b9a5611aae_70 20081130 ∧ check_f7b9a5611aae_70 20081201 := by
  unfold check_f7b9a5611aae_70 reached
  decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第六十一条（节选）　本规定自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d166b0c88325_61 := reached 20140101
theorem rule_d166b0c88325_61 (d : Nat) (h : check_d166b0c88325_61 d) (later : Nat) (le : d ≤ later) :
    check_d166b0c88325_61 later := reached_later h le
example : ¬ check_d166b0c88325_61 20131231 ∧ check_d166b0c88325_61 20140101 := by
  unfold check_d166b0c88325_61 reached
  decide

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第二十五条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b64f3448075_25 := reached 20000101
theorem rule_0b64f3448075_25 (d : Nat) (h : check_0b64f3448075_25 d) (later : Nat) (le : d ≤ later) :
    check_0b64f3448075_25 later := reached_later h le
example : ¬ check_0b64f3448075_25 19991231 ∧ check_0b64f3448075_25 20000101 := by
  unfold check_0b64f3448075_25 reached
  decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第六十三条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44d37c6babfb_63 := reached 20080701
theorem rule_44d37c6babfb_63 (d : Nat) (h : check_44d37c6babfb_63 d) (later : Nat) (le : d ≤ later) :
    check_44d37c6babfb_63 later := reached_later h le
example : ¬ check_44d37c6babfb_63 20080630 ∧ check_44d37c6babfb_63 20080701 := by
  unfold check_44d37c6babfb_63 reached
  decide

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第三十条（节选）　本规定自1998年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32b2fa54186e_30 := reached 19980701
theorem rule_32b2fa54186e_30 (d : Nat) (h : check_32b2fa54186e_30 d) (later : Nat) (le : d ≤ later) :
    check_32b2fa54186e_30 later := reached_later h le
example : ¬ check_32b2fa54186e_30 19980630 ∧ check_32b2fa54186e_30 19980701 := by
  unfold check_32b2fa54186e_30 reached
  decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第五十一条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3b001ac09d2_51 := reached 20140501
theorem rule_d3b001ac09d2_51 (d : Nat) (h : check_d3b001ac09d2_51 d) (later : Nat) (le : d ≤ later) :
    check_d3b001ac09d2_51 later := reached_later h le
example : ¬ check_d3b001ac09d2_51 20140430 ∧ check_d3b001ac09d2_51 20140501 := by
  unfold check_d3b001ac09d2_51 reached
  decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十八条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d74ff28c1361_68 := reached 20140601
theorem rule_d74ff28c1361_68 (d : Nat) (h : check_d74ff28c1361_68 d) (later : Nat) (le : d ≤ later) :
    check_d74ff28c1361_68 later := reached_later h le
example : ¬ check_d74ff28c1361_68 20140531 ∧ check_d74ff28c1361_68 20140601 := by
  unfold check_d74ff28c1361_68 reached
  decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第六十四条（节选）　本规定自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67d15eb20b3b_64 := reached 20180701
theorem rule_67d15eb20b3b_64 (d : Nat) (h : check_67d15eb20b3b_64 d) (later : Nat) (le : d ≤ later) :
    check_67d15eb20b3b_64 later := reached_later h le
example : ¬ check_67d15eb20b3b_64 20180630 ∧ check_67d15eb20b3b_64 20180701 := by
  unfold check_67d15eb20b3b_64 reached
  decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第一百一十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0297df22a88d_110 := reached 20210101
theorem rule_0297df22a88d_110 (d : Nat) (h : check_0297df22a88d_110 d) (later : Nat) (le : d ≤ later) :
    check_0297df22a88d_110 later := reached_later h le
example : ¬ check_0297df22a88d_110 20201231 ∧ check_0297df22a88d_110 20210101 := by
  unfold check_0297df22a88d_110 reached
  decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十七条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94541b94951b_37 := reached 20171001
theorem rule_94541b94951b_37 (d : Nat) (h : check_94541b94951b_37 d) (later : Nat) (le : d ≤ later) :
    check_94541b94951b_37 later := reached_later h le
example : ¬ check_94541b94951b_37 20170930 ∧ check_94541b94951b_37 20171001 := by
  unfold check_94541b94951b_37 reached
  decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第六十四条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0306e9adc9d_64 := reached 20180701
theorem rule_b0306e9adc9d_64 (d : Nat) (h : check_b0306e9adc9d_64 d) (later : Nat) (le : d ≤ later) :
    check_b0306e9adc9d_64 later := reached_later h le
example : ¬ check_b0306e9adc9d_64 20180630 ∧ check_b0306e9adc9d_64 20180701 := by
  unfold check_b0306e9adc9d_64 reached
  decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十九条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03f283a6cda7_49 := reached 20060701
theorem rule_03f283a6cda7_49 (d : Nat) (h : check_03f283a6cda7_49 d) (later : Nat) (le : d ≤ later) :
    check_03f283a6cda7_49 later := reached_later h le
example : ¬ check_03f283a6cda7_49 20060630 ∧ check_03f283a6cda7_49 20060701 := by
  unfold check_03f283a6cda7_49 reached
  decide

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十八条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b067e99f7ea_38 := reached 20160301
theorem rule_4b067e99f7ea_38 (d : Nat) (h : check_4b067e99f7ea_38 d) (later : Nat) (le : d ≤ later) :
    check_4b067e99f7ea_38 later := reached_later h le
example : ¬ check_4b067e99f7ea_38 20160229 ∧ check_4b067e99f7ea_38 20160301 := by
  unfold check_4b067e99f7ea_38 reached
  decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九十五条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff3556877d73_95 := reached 20210701
theorem rule_ff3556877d73_95 (d : Nat) (h : check_ff3556877d73_95 d) (later : Nat) (le : d ≤ later) :
    check_ff3556877d73_95 later := reached_later h le
example : ¬ check_ff3556877d73_95 20210630 ∧ check_ff3556877d73_95 20210701 := by
  unfold check_ff3556877d73_95 reached
  decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34af9452b85c_34 (published day : Nat) := reached published day
theorem rule_34af9452b85c_34 (published d later : Nat) (h : check_34af9452b85c_34 published d) (le : d ≤ later) :
    check_34af9452b85c_34 published later := reached_later h le
example : ¬ check_34af9452b85c_34 20240229 20240228 := by
  unfold check_34af9452b85c_34 reached
  decide
example : check_34af9452b85c_34 20240229 20240229 ∧ check_34af9452b85c_34 20240229 20240301 := by
  unfold check_34af9452b85c_34 reached
  decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第五十四条（节选）　本规定自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_670724c0a563_54 := reached 20170901
theorem rule_670724c0a563_54 (d : Nat) (h : check_670724c0a563_54 d) (later : Nat) (le : d ≤ later) :
    check_670724c0a563_54 later := reached_later h le
example : ¬ check_670724c0a563_54 20170831 ∧ check_670724c0a563_54 20170901 := by
  unfold check_670724c0a563_54 reached
  decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十六条（节选）　本条例自2014年11月29日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5f65e098446_46 := reached 20141129
theorem rule_d5f65e098446_46 (d : Nat) (h : check_d5f65e098446_46 d) (later : Nat) (le : d ≤ later) :
    check_d5f65e098446_46 later := reached_later h le
example : ¬ check_d5f65e098446_46 20141128 ∧ check_d5f65e098446_46 20141129 := by
  unfold check_d5f65e098446_46 reached
  decide

end LocalLaw.Supplement
