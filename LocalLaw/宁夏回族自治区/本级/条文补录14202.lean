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

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第三十二条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f0ce48c8e81_32 := reached 20011001
theorem rule_4f0ce48c8e81_32 (d : Nat) (h : check_4f0ce48c8e81_32 d) (later : Nat) (le : d ≤ later) :
    check_4f0ce48c8e81_32 later := reached_later h le
example : ¬ check_4f0ce48c8e81_32 20010930 ∧ check_4f0ce48c8e81_32 20011001 := by
  unfold check_4f0ce48c8e81_32 reached
  decide

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十七条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3041c040a94d_37 := reached 20091001
theorem rule_3041c040a94d_37 (d : Nat) (h : check_3041c040a94d_37 d) (later : Nat) (le : d ≤ later) :
    check_3041c040a94d_37 later := reached_later h le
example : ¬ check_3041c040a94d_37 20090930 ∧ check_3041c040a94d_37 20091001 := by
  unfold check_3041c040a94d_37 reached
  decide

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十八条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c7120a31bcb_48 := reached 20030101
theorem rule_1c7120a31bcb_48 (d : Nat) (h : check_1c7120a31bcb_48 d) (later : Nat) (le : d ≤ later) :
    check_1c7120a31bcb_48 later := reached_later h le
example : ¬ check_1c7120a31bcb_48 20021231 ∧ check_1c7120a31bcb_48 20030101 := by
  unfold check_1c7120a31bcb_48 reached
  decide

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第五十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5481e0afd7a1_52 := reached 20200301
theorem rule_5481e0afd7a1_52 (d : Nat) (h : check_5481e0afd7a1_52 d) (later : Nat) (le : d ≤ later) :
    check_5481e0afd7a1_52 later := reached_later h le
example : ¬ check_5481e0afd7a1_52 20200229 ∧ check_5481e0afd7a1_52 20200301 := by
  unfold check_5481e0afd7a1_52 reached
  decide

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第四十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c459d7cdb52_40 := reached 20170101
theorem rule_6c459d7cdb52_40 (d : Nat) (h : check_6c459d7cdb52_40 d) (later : Nat) (le : d ≤ later) :
    check_6c459d7cdb52_40 later := reached_later h le
example : ¬ check_6c459d7cdb52_40 20161231 ∧ check_6c459d7cdb52_40 20170101 := by
  unfold check_6c459d7cdb52_40 reached
  decide

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第三十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bed5e5192b3f_30 := reached 20150101
theorem rule_bed5e5192b3f_30 (d : Nat) (h : check_bed5e5192b3f_30 d) (later : Nat) (le : d ≤ later) :
    check_bed5e5192b3f_30 later := reached_later h le
example : ¬ check_bed5e5192b3f_30 20141231 ∧ check_bed5e5192b3f_30 20150101 := by
  unfold check_bed5e5192b3f_30 reached
  decide

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十八条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bc87f90eaa3_28 := reached 20190901
theorem rule_2bc87f90eaa3_28 (d : Nat) (h : check_2bc87f90eaa3_28 d) (later : Nat) (le : d ≤ later) :
    check_2bc87f90eaa3_28 later := reached_later h le
example : ¬ check_2bc87f90eaa3_28 20190831 ∧ check_2bc87f90eaa3_28 20190901 := by
  unfold check_2bc87f90eaa3_28 reached
  decide

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第三十二条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e83f645c482c_32 := reached 20050301
theorem rule_e83f645c482c_32 (d : Nat) (h : check_e83f645c482c_32 d) (later : Nat) (le : d ≤ later) :
    check_e83f645c482c_32 later := reached_later h le
example : ¬ check_e83f645c482c_32 20050228 ∧ check_e83f645c482c_32 20050301 := by
  unfold check_e83f645c482c_32 reached
  decide

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十七条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35eb53f3edd1_37 := reached 20060901
theorem rule_35eb53f3edd1_37 (d : Nat) (h : check_35eb53f3edd1_37 d) (later : Nat) (le : d ≤ later) :
    check_35eb53f3edd1_37 later := reached_later h le
example : ¬ check_35eb53f3edd1_37 20060831 ∧ check_35eb53f3edd1_37 20060901 := by
  unfold check_35eb53f3edd1_37 reached
  decide

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第三十二条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66198c7e8493_32 := reached 20050301
theorem rule_66198c7e8493_32 (d : Nat) (h : check_66198c7e8493_32 d) (later : Nat) (le : d ≤ later) :
    check_66198c7e8493_32 later := reached_later h le
example : ¬ check_66198c7e8493_32 20050228 ∧ check_66198c7e8493_32 20050301 := by
  unfold check_66198c7e8493_32 reached
  decide

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第四十三条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ddb56b6a1aa_43 := reached 20040501
theorem rule_2ddb56b6a1aa_43 (d : Nat) (h : check_2ddb56b6a1aa_43 d) (later : Nat) (le : d ≤ later) :
    check_2ddb56b6a1aa_43 later := reached_later h le
example : ¬ check_2ddb56b6a1aa_43 20040430 ∧ check_2ddb56b6a1aa_43 20040501 := by
  unfold check_2ddb56b6a1aa_43 reached
  decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90ce0cc03161_48 := reached 20180101
theorem rule_90ce0cc03161_48 (d : Nat) (h : check_90ce0cc03161_48 d) (later : Nat) (le : d ≤ later) :
    check_90ce0cc03161_48 later := reached_later h le
example : ¬ check_90ce0cc03161_48 20171231 ∧ check_90ce0cc03161_48 20180101 := by
  unfold check_90ce0cc03161_48 reached
  decide

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d54ad78be947_39 := reached 20190101
theorem rule_d54ad78be947_39 (d : Nat) (h : check_d54ad78be947_39 d) (later : Nat) (le : d ≤ later) :
    check_d54ad78be947_39 later := reached_later h le
example : ¬ check_d54ad78be947_39 20181231 ∧ check_d54ad78be947_39 20190101 := by
  unfold check_d54ad78be947_39 reached
  decide

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十七条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31dd8a21a374_57 := reached 20231101
theorem rule_31dd8a21a374_57 (d : Nat) (h : check_31dd8a21a374_57 d) (later : Nat) (le : d ≤ later) :
    check_31dd8a21a374_57 later := reached_later h le
example : ¬ check_31dd8a21a374_57 20231031 ∧ check_31dd8a21a374_57 20231101 := by
  unfold check_31dd8a21a374_57 reached
  decide

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十九条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_165598f092ac_59 := reached 20110201
theorem rule_165598f092ac_59 (d : Nat) (h : check_165598f092ac_59 d) (later : Nat) (le : d ≤ later) :
    check_165598f092ac_59 later := reached_later h le
example : ¬ check_165598f092ac_59 20110131 ∧ check_165598f092ac_59 20110201 := by
  unfold check_165598f092ac_59 reached
  decide

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第三十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3316b2921b1_31 := reached 20190101
theorem rule_b3316b2921b1_31 (d : Nat) (h : check_b3316b2921b1_31 d) (later : Nat) (le : d ≤ later) :
    check_b3316b2921b1_31 later := reached_later h le
example : ¬ check_b3316b2921b1_31 20181231 ∧ check_b3316b2921b1_31 20190101 := by
  unfold check_b3316b2921b1_31 reached
  decide

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第五十二条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9caedf8acae3_52 := reached 20250101
theorem rule_9caedf8acae3_52 (d : Nat) (h : check_9caedf8acae3_52 d) (later : Nat) (le : d ≤ later) :
    check_9caedf8acae3_52 later := reached_later h le
example : ¬ check_9caedf8acae3_52 20241231 ∧ check_9caedf8acae3_52 20250101 := by
  unfold check_9caedf8acae3_52 reached
  decide

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第三十二条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7edd445f21b1_32 := reached 20261101
theorem rule_7edd445f21b1_32 (d : Nat) (h : check_7edd445f21b1_32 d) (later : Nat) (le : d ≤ later) :
    check_7edd445f21b1_32 later := reached_later h le
example : ¬ check_7edd445f21b1_32 20261031 ∧ check_7edd445f21b1_32 20261101 := by
  unfold check_7edd445f21b1_32 reached
  decide

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第四十四条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab2880f1a728_44 := reached 20191101
theorem rule_ab2880f1a728_44 (d : Nat) (h : check_ab2880f1a728_44 d) (later : Nat) (le : d ≤ later) :
    check_ab2880f1a728_44 later := reached_later h le
example : ¬ check_ab2880f1a728_44 20191031 ∧ check_ab2880f1a728_44 20191101 := by
  unfold check_ab2880f1a728_44 reached
  decide

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第五十条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cde6c0e0527e_50 := reached 20121201
theorem rule_cde6c0e0527e_50 (d : Nat) (h : check_cde6c0e0527e_50 d) (later : Nat) (le : d ≤ later) :
    check_cde6c0e0527e_50 later := reached_later h le
example : ¬ check_cde6c0e0527e_50 20121130 ∧ check_cde6c0e0527e_50 20121201 := by
  unfold check_cde6c0e0527e_50 reached
  decide

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第三十二条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_780393bb079a_32 := reached 20250101
theorem rule_780393bb079a_32 (d : Nat) (h : check_780393bb079a_32 d) (later : Nat) (le : d ≤ later) :
    check_780393bb079a_32 later := reached_later h le
example : ¬ check_780393bb079a_32 20241231 ∧ check_780393bb079a_32 20250101 := by
  unfold check_780393bb079a_32 reached
  decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c587638c036_48 := reached 20180101
theorem rule_1c587638c036_48 (d : Nat) (h : check_1c587638c036_48 d) (later : Nat) (le : d ≤ later) :
    check_1c587638c036_48 later := reached_later h le
example : ¬ check_1c587638c036_48 20171231 ∧ check_1c587638c036_48 20180101 := by
  unfold check_1c587638c036_48 reached
  decide

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第二十一条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5bb3bfddc0f_21 := reached 20200901
theorem rule_e5bb3bfddc0f_21 (d : Nat) (h : check_e5bb3bfddc0f_21 d) (later : Nat) (le : d ≤ later) :
    check_e5bb3bfddc0f_21 later := reached_later h le
example : ¬ check_e5bb3bfddc0f_21 20200831 ∧ check_e5bb3bfddc0f_21 20200901 := by
  unfold check_e5bb3bfddc0f_21 reached
  decide

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第六十条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34823ee79c50_60 := reached 20241101
theorem rule_34823ee79c50_60 (d : Nat) (h : check_34823ee79c50_60 d) (later : Nat) (le : d ≤ later) :
    check_34823ee79c50_60 later := reached_later h le
example : ¬ check_34823ee79c50_60 20241031 ∧ check_34823ee79c50_60 20241101 := by
  unfold check_34823ee79c50_60 reached
  decide

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3bf56cf6a9a_38 (published day : Nat) := reached published day
theorem rule_c3bf56cf6a9a_38 (published d later : Nat) (h : check_c3bf56cf6a9a_38 published d) (le : d ≤ later) :
    check_c3bf56cf6a9a_38 published later := reached_later h le
example : ¬ check_c3bf56cf6a9a_38 20240229 20240228 := by
  unfold check_c3bf56cf6a9a_38 reached
  decide
example : check_c3bf56cf6a9a_38 20240229 20240229 ∧ check_c3bf56cf6a9a_38 20240229 20240301 := by
  unfold check_c3bf56cf6a9a_38 reached
  decide

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第三十条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cfc2a16b61d_30 := reached 20100301
theorem rule_4cfc2a16b61d_30 (d : Nat) (h : check_4cfc2a16b61d_30 d) (later : Nat) (le : d ≤ later) :
    check_4cfc2a16b61d_30 later := reached_later h le
example : ¬ check_4cfc2a16b61d_30 20100228 ∧ check_4cfc2a16b61d_30 20100301 := by
  unfold check_4cfc2a16b61d_30 reached
  decide

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十八条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54615066a49c_68 := reached 20240101
theorem rule_54615066a49c_68 (d : Nat) (h : check_54615066a49c_68 d) (later : Nat) (le : d ≤ later) :
    check_54615066a49c_68 later := reached_later h le
example : ¬ check_54615066a49c_68 20231231 ∧ check_54615066a49c_68 20240101 := by
  unfold check_54615066a49c_68 reached
  decide

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十五条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f8f937f020a_25 := reached 20121001
theorem rule_5f8f937f020a_25 (d : Nat) (h : check_5f8f937f020a_25 d) (later : Nat) (le : d ≤ later) :
    check_5f8f937f020a_25 later := reached_later h le
example : ¬ check_5f8f937f020a_25 20120930 ∧ check_5f8f937f020a_25 20121001 := by
  unfold check_5f8f937f020a_25 reached
  decide

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十七条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc0cb4762cbd_27 := reached 20110301
theorem rule_bc0cb4762cbd_27 (d : Nat) (h : check_bc0cb4762cbd_27 d) (later : Nat) (le : d ≤ later) :
    check_bc0cb4762cbd_27 later := reached_later h le
example : ¬ check_bc0cb4762cbd_27 20110228 ∧ check_bc0cb4762cbd_27 20110301 := by
  unfold check_bc0cb4762cbd_27 reached
  decide

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第二十三条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c3127bc424e_23 := reached 20010101
theorem rule_7c3127bc424e_23 (d : Nat) (h : check_7c3127bc424e_23 d) (later : Nat) (le : d ≤ later) :
    check_7c3127bc424e_23 later := reached_later h le
example : ¬ check_7c3127bc424e_23 20001231 ∧ check_7c3127bc424e_23 20010101 := by
  unfold check_7c3127bc424e_23 reached
  decide

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第三十一条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae48ca3e0447_31 := reached 20001001
theorem rule_ae48ca3e0447_31 (d : Nat) (h : check_ae48ca3e0447_31 d) (later : Nat) (le : d ≤ later) :
    check_ae48ca3e0447_31 later := reached_later h le
example : ¬ check_ae48ca3e0447_31 20000930 ∧ check_ae48ca3e0447_31 20001001 := by
  unfold check_ae48ca3e0447_31 reached
  decide

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十九条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01dabb1abfae_49 := reached 20261101
theorem rule_01dabb1abfae_49 (d : Nat) (h : check_01dabb1abfae_49 d) (later : Nat) (le : d ≤ later) :
    check_01dabb1abfae_49 later := reached_later h le
example : ¬ check_01dabb1abfae_49 20261031 ∧ check_01dabb1abfae_49 20261101 := by
  unfold check_01dabb1abfae_49 reached
  decide

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_898d4aa30c8c_66 := reached 20240101
theorem rule_898d4aa30c8c_66 (d : Nat) (h : check_898d4aa30c8c_66 d) (later : Nat) (le : d ≤ later) :
    check_898d4aa30c8c_66 later := reached_later h le
example : ¬ check_898d4aa30c8c_66 20231231 ∧ check_898d4aa30c8c_66 20240101 := by
  unfold check_898d4aa30c8c_66 reached
  decide

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第四十二条（节选）　本条例自2012年12月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92ca26063da8_42 := reached 20121201
theorem rule_92ca26063da8_42 (d : Nat) (h : check_92ca26063da8_42 d) (later : Nat) (le : d ≤ later) :
    check_92ca26063da8_42 later := reached_later h le
example : ¬ check_92ca26063da8_42 20121130 ∧ check_92ca26063da8_42 20121201 := by
  unfold check_92ca26063da8_42 reached
  decide

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三十五条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35c773aaf66f_35 := reached 20260101
theorem rule_35c773aaf66f_35 (d : Nat) (h : check_35c773aaf66f_35 d) (later : Nat) (le : d ≤ later) :
    check_35c773aaf66f_35 later := reached_later h le
example : ¬ check_35c773aaf66f_35 20251231 ∧ check_35c773aaf66f_35 20260101 := by
  unfold check_35c773aaf66f_35 reached
  decide

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第三十二条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_375cf2a653a3_32 := reached 20250901
theorem rule_375cf2a653a3_32 (d : Nat) (h : check_375cf2a653a3_32 d) (later : Nat) (le : d ≤ later) :
    check_375cf2a653a3_32 later := reached_later h le
example : ¬ check_375cf2a653a3_32 20250831 ∧ check_375cf2a653a3_32 20250901 := by
  unfold check_375cf2a653a3_32 reached
  decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十七条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e395d601de4_37 := reached 20021001
theorem rule_2e395d601de4_37 (d : Nat) (h : check_2e395d601de4_37 d) (later : Nat) (le : d ≤ later) :
    check_2e395d601de4_37 later := reached_later h le
example : ¬ check_2e395d601de4_37 20020930 ∧ check_2e395d601de4_37 20021001 := by
  unfold check_2e395d601de4_37 reached
  decide

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08ed4e88bc27_28 (published day : Nat) := reached published day
theorem rule_08ed4e88bc27_28 (published d later : Nat) (h : check_08ed4e88bc27_28 published d) (le : d ≤ later) :
    check_08ed4e88bc27_28 published later := reached_later h le
example : ¬ check_08ed4e88bc27_28 20240229 20240228 := by
  unfold check_08ed4e88bc27_28 reached
  decide
example : check_08ed4e88bc27_28 20240229 20240229 ∧ check_08ed4e88bc27_28 20240229 20240301 := by
  unfold check_08ed4e88bc27_28 reached
  decide

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四十六条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91cf92da8b5d_46 := reached 20180901
theorem rule_91cf92da8b5d_46 (d : Nat) (h : check_91cf92da8b5d_46 d) (later : Nat) (le : d ≤ later) :
    check_91cf92da8b5d_46 later := reached_later h le
example : ¬ check_91cf92da8b5d_46 20180831 ∧ check_91cf92da8b5d_46 20180901 := by
  unfold check_91cf92da8b5d_46 reached
  decide

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十八条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a8c87355fcf_48 := reached 20190101
theorem rule_3a8c87355fcf_48 (d : Nat) (h : check_3a8c87355fcf_48 d) (later : Nat) (le : d ≤ later) :
    check_3a8c87355fcf_48 later := reached_later h le
example : ¬ check_3a8c87355fcf_48 20181231 ∧ check_3a8c87355fcf_48 20190101 := by
  unfold check_3a8c87355fcf_48 reached
  decide

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十八条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb7cbc8ec7c5_48 := reached 20250501
theorem rule_fb7cbc8ec7c5_48 (d : Nat) (h : check_fb7cbc8ec7c5_48 d) (later : Nat) (le : d ≤ later) :
    check_fb7cbc8ec7c5_48 later := reached_later h le
example : ¬ check_fb7cbc8ec7c5_48 20250430 ∧ check_fb7cbc8ec7c5_48 20250501 := by
  unfold check_fb7cbc8ec7c5_48 reached
  decide

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十八条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df8f935d28cb_68 := reached 20241001
theorem rule_df8f935d28cb_68 (d : Nat) (h : check_df8f935d28cb_68 d) (later : Nat) (le : d ≤ later) :
    check_df8f935d28cb_68 later := reached_later h le
example : ¬ check_df8f935d28cb_68 20240930 ∧ check_df8f935d28cb_68 20241001 := by
  unfold check_df8f935d28cb_68 reached
  decide

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第三十条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59a581020a34_30 := reached 20031101
theorem rule_59a581020a34_30 (d : Nat) (h : check_59a581020a34_30 d) (later : Nat) (le : d ≤ later) :
    check_59a581020a34_30 later := reached_later h le
example : ¬ check_59a581020a34_30 20031031 ∧ check_59a581020a34_30 20031101 := by
  unfold check_59a581020a34_30 reached
  decide

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第四十二条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d13b2347e786_42 := reached 20211101
theorem rule_d13b2347e786_42 (d : Nat) (h : check_d13b2347e786_42 d) (later : Nat) (le : d ≤ later) :
    check_d13b2347e786_42 later := reached_later h le
example : ¬ check_d13b2347e786_42 20211031 ∧ check_d13b2347e786_42 20211101 := by
  unfold check_d13b2347e786_42 reached
  decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第四十条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9eda0f7342eb_40 := reached 20091001
theorem rule_9eda0f7342eb_40 (d : Nat) (h : check_9eda0f7342eb_40 d) (later : Nat) (le : d ≤ later) :
    check_9eda0f7342eb_40 later := reached_later h le
example : ¬ check_9eda0f7342eb_40 20090930 ∧ check_9eda0f7342eb_40 20091001 := by
  unfold check_9eda0f7342eb_40 reached
  decide

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第二十三条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19302e142b0f_23 := reached 20121001
theorem rule_19302e142b0f_23 (d : Nat) (h : check_19302e142b0f_23 d) (later : Nat) (le : d ≤ later) :
    check_19302e142b0f_23 later := reached_later h le
example : ¬ check_19302e142b0f_23 20120930 ∧ check_19302e142b0f_23 20121001 := by
  unfold check_19302e142b0f_23 reached
  decide

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c53e3c463fea_55 := reached 20240501
theorem rule_c53e3c463fea_55 (d : Nat) (h : check_c53e3c463fea_55 d) (later : Nat) (le : d ≤ later) :
    check_c53e3c463fea_55 later := reached_later h le
example : ¬ check_c53e3c463fea_55 20240430 ∧ check_c53e3c463fea_55 20240501 := by
  unfold check_c53e3c463fea_55 reached
  decide

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百零五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50e39f718b2e_105 := reached 20140101
theorem rule_50e39f718b2e_105 (d : Nat) (h : check_50e39f718b2e_105 d) (later : Nat) (le : d ≤ later) :
    check_50e39f718b2e_105 later := reached_later h le
example : ¬ check_50e39f718b2e_105 20131231 ∧ check_50e39f718b2e_105 20140101 := by
  unfold check_50e39f718b2e_105 reached
  decide

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第五十三条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e211e1dfab8_53 := reached 20100901
theorem rule_3e211e1dfab8_53 (d : Nat) (h : check_3e211e1dfab8_53 d) (later : Nat) (le : d ≤ later) :
    check_3e211e1dfab8_53 later := reached_later h le
example : ¬ check_3e211e1dfab8_53 20100831 ∧ check_3e211e1dfab8_53 20100901 := by
  unfold check_3e211e1dfab8_53 reached
  decide

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十五条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4014c059d9c5_55 := reached 20121201
theorem rule_4014c059d9c5_55 (d : Nat) (h : check_4014c059d9c5_55 d) (later : Nat) (le : d ≤ later) :
    check_4014c059d9c5_55 later := reached_later h le
example : ¬ check_4014c059d9c5_55 20121130 ∧ check_4014c059d9c5_55 20121201 := by
  unfold check_4014c059d9c5_55 reached
  decide

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第四十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0653c7d0b8f3_40 := reached 20220101
theorem rule_0653c7d0b8f3_40 (d : Nat) (h : check_0653c7d0b8f3_40 d) (later : Nat) (le : d ≤ later) :
    check_0653c7d0b8f3_40 later := reached_later h le
example : ¬ check_0653c7d0b8f3_40 20211231 ∧ check_0653c7d0b8f3_40 20220101 := by
  unfold check_0653c7d0b8f3_40 reached
  decide

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四十四条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e821804081ee_44 := reached 20101201
theorem rule_e821804081ee_44 (d : Nat) (h : check_e821804081ee_44 d) (later : Nat) (le : d ≤ later) :
    check_e821804081ee_44 later := reached_later h le
example : ¬ check_e821804081ee_44 20101130 ∧ check_e821804081ee_44 20101201 := by
  unfold check_e821804081ee_44 reached
  decide

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第五十条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32d46db29ecb_50 := reached 20130701
theorem rule_32d46db29ecb_50 (d : Nat) (h : check_32d46db29ecb_50 d) (later : Nat) (le : d ≤ later) :
    check_32d46db29ecb_50 later := reached_later h le
example : ¬ check_32d46db29ecb_50 20130630 ∧ check_32d46db29ecb_50 20130701 := by
  unfold check_32d46db29ecb_50 reached
  decide

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五十四条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a37e4e8b3cfc_54 := reached 20210901
theorem rule_a37e4e8b3cfc_54 (d : Nat) (h : check_a37e4e8b3cfc_54 d) (later : Nat) (le : d ≤ later) :
    check_a37e4e8b3cfc_54 later := reached_later h le
example : ¬ check_a37e4e8b3cfc_54 20210831 ∧ check_a37e4e8b3cfc_54 20210901 := by
  unfold check_a37e4e8b3cfc_54 reached
  decide

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8df3b1e7bbc7_44 := reached 20190101
theorem rule_8df3b1e7bbc7_44 (d : Nat) (h : check_8df3b1e7bbc7_44 d) (later : Nat) (le : d ≤ later) :
    check_8df3b1e7bbc7_44 later := reached_later h le
example : ¬ check_8df3b1e7bbc7_44 20181231 ∧ check_8df3b1e7bbc7_44 20190101 := by
  unfold check_8df3b1e7bbc7_44 reached
  decide

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十七条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73080d1649fa_47 := reached 20081101
theorem rule_73080d1649fa_47 (d : Nat) (h : check_73080d1649fa_47 d) (later : Nat) (le : d ≤ later) :
    check_73080d1649fa_47 later := reached_later h le
example : ¬ check_73080d1649fa_47 20081031 ∧ check_73080d1649fa_47 20081101 := by
  unfold check_73080d1649fa_47 reached
  decide

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第四十三条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1ca83c44c25_43 := reached 20180301
theorem rule_a1ca83c44c25_43 (d : Nat) (h : check_a1ca83c44c25_43 d) (later : Nat) (le : d ≤ later) :
    check_a1ca83c44c25_43 later := reached_later h le
example : ¬ check_a1ca83c44c25_43 20180228 ∧ check_a1ca83c44c25_43 20180301 := by
  unfold check_a1ca83c44c25_43 reached
  decide

end LocalLaw.Supplement
