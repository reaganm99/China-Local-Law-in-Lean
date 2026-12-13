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

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第五十九条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fe930c4113d_59 := reached 20100401
theorem rule_1fe930c4113d_59 (d : Nat) (h : check_1fe930c4113d_59 d) (later : Nat) (le : d ≤ later) :
    check_1fe930c4113d_59 later := reached_later h le
example : ¬ check_1fe930c4113d_59 20100331 ∧ check_1fe930c4113d_59 20100401 := by
  unfold check_1fe930c4113d_59 reached
  decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三十七条（节选）　本条例自2022年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_762e8b9b192b_37 := reached 20220401
theorem rule_762e8b9b192b_37 (d : Nat) (h : check_762e8b9b192b_37 d) (later : Nat) (le : d ≤ later) :
    check_762e8b9b192b_37 later := reached_later h le
example : ¬ check_762e8b9b192b_37 20220331 ∧ check_762e8b9b192b_37 20220401 := by
  unfold check_762e8b9b192b_37 reached
  decide

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第八十五条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbaa91550a49_85 := reached 20220801
theorem rule_fbaa91550a49_85 (d : Nat) (h : check_fbaa91550a49_85 d) (later : Nat) (le : d ≤ later) :
    check_fbaa91550a49_85 later := reached_later h le
example : ¬ check_fbaa91550a49_85 20220731 ∧ check_fbaa91550a49_85 20220801 := by
  unfold check_fbaa91550a49_85 reached
  decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第四十二条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42e7901bd425_42 := reached 20040101
theorem rule_42e7901bd425_42 (d : Nat) (h : check_42e7901bd425_42 d) (later : Nat) (le : d ≤ later) :
    check_42e7901bd425_42 later := reached_later h le
example : ¬ check_42e7901bd425_42 20031231 ∧ check_42e7901bd425_42 20040101 := by
  unfold check_42e7901bd425_42 reached
  decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第七十六条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_744ed1c0d3b9_76 := reached 20160301
theorem rule_744ed1c0d3b9_76 (d : Nat) (h : check_744ed1c0d3b9_76 d) (later : Nat) (le : d ≤ later) :
    check_744ed1c0d3b9_76 later := reached_later h le
example : ¬ check_744ed1c0d3b9_76 20160229 ∧ check_744ed1c0d3b9_76 20160301 := by
  unfold check_744ed1c0d3b9_76 reached
  decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第六十一条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46d6ebc11c89_61 := reached 20090601
theorem rule_46d6ebc11c89_61 (d : Nat) (h : check_46d6ebc11c89_61 d) (later : Nat) (le : d ≤ later) :
    check_46d6ebc11c89_61 later := reached_later h le
example : ¬ check_46d6ebc11c89_61 20090531 ∧ check_46d6ebc11c89_61 20090601 := by
  unfold check_46d6ebc11c89_61 reached
  decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第六十一条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8efdf5b0b9d4_61 := reached 20230501
theorem rule_8efdf5b0b9d4_61 (d : Nat) (h : check_8efdf5b0b9d4_61 d) (later : Nat) (le : d ≤ later) :
    check_8efdf5b0b9d4_61 later := reached_later h le
example : ¬ check_8efdf5b0b9d4_61 20230430 ∧ check_8efdf5b0b9d4_61 20230501 := by
  unfold check_8efdf5b0b9d4_61 reached
  decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第三十六条（节选）　本条例自2006年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfc0bd9a91ff_36 := reached 20060401
theorem rule_dfc0bd9a91ff_36 (d : Nat) (h : check_dfc0bd9a91ff_36 d) (later : Nat) (le : d ≤ later) :
    check_dfc0bd9a91ff_36 later := reached_later h le
example : ¬ check_dfc0bd9a91ff_36 20060331 ∧ check_dfc0bd9a91ff_36 20060401 := by
  unfold check_dfc0bd9a91ff_36 reached
  decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第五十二条（节选）　本办法自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64d5cea611c1_52 := reached 20191201
theorem rule_64d5cea611c1_52 (d : Nat) (h : check_64d5cea611c1_52 d) (later : Nat) (le : d ≤ later) :
    check_64d5cea611c1_52 later := reached_later h le
example : ¬ check_64d5cea611c1_52 20191130 ∧ check_64d5cea611c1_52 20191201 := by
  unfold check_64d5cea611c1_52 reached
  decide

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第三十二条（节选）　本条例自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65364a9ef3d4_32 := reached 19981101
theorem rule_65364a9ef3d4_32 (d : Nat) (h : check_65364a9ef3d4_32 d) (later : Nat) (le : d ≤ later) :
    check_65364a9ef3d4_32 later := reached_later h le
example : ¬ check_65364a9ef3d4_32 19981031 ∧ check_65364a9ef3d4_32 19981101 := by
  unfold check_65364a9ef3d4_32 reached
  decide

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十七条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa87354493a0_67 := reached 20130301
theorem rule_fa87354493a0_67 (d : Nat) (h : check_fa87354493a0_67 d) (later : Nat) (le : d ≤ later) :
    check_fa87354493a0_67 later := reached_later h le
example : ¬ check_fa87354493a0_67 20130228 ∧ check_fa87354493a0_67 20130301 := by
  unfold check_fa87354493a0_67 reached
  decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第五十四条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13b1277af2ef_54 := reached 20210601
theorem rule_13b1277af2ef_54 (d : Nat) (h : check_13b1277af2ef_54 d) (later : Nat) (le : d ≤ later) :
    check_13b1277af2ef_54 later := reached_later h le
example : ¬ check_13b1277af2ef_54 20210531 ∧ check_13b1277af2ef_54 20210601 := by
  unfold check_13b1277af2ef_54 reached
  decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十六条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7995fee0d640_66 := reached 20170701
theorem rule_7995fee0d640_66 (d : Nat) (h : check_7995fee0d640_66 d) (later : Nat) (le : d ≤ later) :
    check_7995fee0d640_66 later := reached_later h le
example : ¬ check_7995fee0d640_66 20170630 ∧ check_7995fee0d640_66 20170701 := by
  unfold check_7995fee0d640_66 reached
  decide

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第三十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e79c9ce463b2_37 := reached 20150101
theorem rule_e79c9ce463b2_37 (d : Nat) (h : check_e79c9ce463b2_37 d) (later : Nat) (le : d ≤ later) :
    check_e79c9ce463b2_37 later := reached_later h le
example : ¬ check_e79c9ce463b2_37 20141231 ∧ check_e79c9ce463b2_37 20150101 := by
  unfold check_e79c9ce463b2_37 reached
  decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第四十五条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4eaed6f18972_45 := reached 20060901
theorem rule_4eaed6f18972_45 (d : Nat) (h : check_4eaed6f18972_45 d) (later : Nat) (le : d ≤ later) :
    check_4eaed6f18972_45 later := reached_later h le
example : ¬ check_4eaed6f18972_45 20060831 ∧ check_4eaed6f18972_45 20060901 := by
  unfold check_4eaed6f18972_45 reached
  decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三十五条（节选）　本条例自1987年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09d692cefa33_35 := reached 19870101
theorem rule_09d692cefa33_35 (d : Nat) (h : check_09d692cefa33_35 d) (later : Nat) (le : d ≤ later) :
    check_09d692cefa33_35 later := reached_later h le
example : ¬ check_09d692cefa33_35 19861231 ∧ check_09d692cefa33_35 19870101 := by
  unfold check_09d692cefa33_35 reached
  decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第三十七条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b711265250c9_37 := reached 20140301
theorem rule_b711265250c9_37 (d : Nat) (h : check_b711265250c9_37 d) (later : Nat) (le : d ≤ later) :
    check_b711265250c9_37 later := reached_later h le
example : ¬ check_b711265250c9_37 20140228 ∧ check_b711265250c9_37 20140301 := by
  unfold check_b711265250c9_37 reached
  decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四十六条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d62f180aa3a4_46 := reached 20111001
theorem rule_d62f180aa3a4_46 (d : Nat) (h : check_d62f180aa3a4_46 d) (later : Nat) (le : d ≤ later) :
    check_d62f180aa3a4_46 later := reached_later h le
example : ¬ check_d62f180aa3a4_46 20110930 ∧ check_d62f180aa3a4_46 20111001 := by
  unfold check_d62f180aa3a4_46 reached
  decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第三十五条（节选）　本条例自2009年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea3356327426_35 := reached 20090322
theorem rule_ea3356327426_35 (d : Nat) (h : check_ea3356327426_35 d) (later : Nat) (le : d ≤ later) :
    check_ea3356327426_35 later := reached_later h le
example : ¬ check_ea3356327426_35 20090321 ∧ check_ea3356327426_35 20090322 := by
  unfold check_ea3356327426_35 reached
  decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第八十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68c7c935e7ba_84 := reached 20210501
theorem rule_68c7c935e7ba_84 (d : Nat) (h : check_68c7c935e7ba_84 d) (later : Nat) (le : d ≤ later) :
    check_68c7c935e7ba_84 later := reached_later h le
example : ¬ check_68c7c935e7ba_84 20210430 ∧ check_68c7c935e7ba_84 20210501 := by
  unfold check_68c7c935e7ba_84 reached
  decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第五十条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ec49ccdef84_50 := reached 20031001
theorem rule_2ec49ccdef84_50 (d : Nat) (h : check_2ec49ccdef84_50 d) (later : Nat) (le : d ≤ later) :
    check_2ec49ccdef84_50 later := reached_later h le
example : ¬ check_2ec49ccdef84_50 20030930 ∧ check_2ec49ccdef84_50 20031001 := by
  unfold check_2ec49ccdef84_50 reached
  decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十六条（节选）　本条例自2019年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cea0c0e1bcaa_76 := reached 20190801
theorem rule_cea0c0e1bcaa_76 (d : Nat) (h : check_cea0c0e1bcaa_76 d) (later : Nat) (le : d ≤ later) :
    check_cea0c0e1bcaa_76 later := reached_later h le
example : ¬ check_cea0c0e1bcaa_76 20190731 ∧ check_cea0c0e1bcaa_76 20190801 := by
  unfold check_cea0c0e1bcaa_76 reached
  decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第五十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8acff79b0580_58 := reached 20180101
theorem rule_8acff79b0580_58 (d : Nat) (h : check_8acff79b0580_58 d) (later : Nat) (le : d ≤ later) :
    check_8acff79b0580_58 later := reached_later h le
example : ¬ check_8acff79b0580_58 20171231 ∧ check_8acff79b0580_58 20180101 := by
  unfold check_8acff79b0580_58 reached
  decide

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第五十六条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e510dac9013_56 := reached 20220501
theorem rule_5e510dac9013_56 (d : Nat) (h : check_5e510dac9013_56 d) (later : Nat) (le : d ≤ later) :
    check_5e510dac9013_56 later := reached_later h le
example : ¬ check_5e510dac9013_56 20220430 ∧ check_5e510dac9013_56 20220501 := by
  unfold check_5e510dac9013_56 reached
  decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第六十四条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6c452e0011e_64 := reached 20180501
theorem rule_c6c452e0011e_64 (d : Nat) (h : check_c6c452e0011e_64 d) (later : Nat) (le : d ≤ later) :
    check_c6c452e0011e_64 later := reached_later h le
example : ¬ check_c6c452e0011e_64 20180430 ∧ check_c6c452e0011e_64 20180501 := by
  unfold check_c6c452e0011e_64 reached
  decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四十四条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a1e892b9c1c_44 := reached 20050701
theorem rule_4a1e892b9c1c_44 (d : Nat) (h : check_4a1e892b9c1c_44 d) (later : Nat) (le : d ≤ later) :
    check_4a1e892b9c1c_44 later := reached_later h le
example : ¬ check_4a1e892b9c1c_44 20050630 ∧ check_4a1e892b9c1c_44 20050701 := by
  unfold check_4a1e892b9c1c_44 reached
  decide

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三十八条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aed9ba28e3b9_38 := reached 20071201
theorem rule_aed9ba28e3b9_38 (d : Nat) (h : check_aed9ba28e3b9_38 d) (later : Nat) (le : d ≤ later) :
    check_aed9ba28e3b9_38 later := reached_later h le
example : ¬ check_aed9ba28e3b9_38 20071130 ∧ check_aed9ba28e3b9_38 20071201 := by
  unfold check_aed9ba28e3b9_38 reached
  decide

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第五十二条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a7fe08d0cdf_52 := reached 20190601
theorem rule_0a7fe08d0cdf_52 (d : Nat) (h : check_0a7fe08d0cdf_52 d) (later : Nat) (le : d ≤ later) :
    check_0a7fe08d0cdf_52 later := reached_later h le
example : ¬ check_0a7fe08d0cdf_52 20190531 ∧ check_0a7fe08d0cdf_52 20190601 := by
  unfold check_0a7fe08d0cdf_52 reached
  decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第六十六条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5105daa0642a_66 := reached 20170701
theorem rule_5105daa0642a_66 (d : Nat) (h : check_5105daa0642a_66 d) (later : Nat) (le : d ≤ later) :
    check_5105daa0642a_66 later := reached_later h le
example : ¬ check_5105daa0642a_66 20170630 ∧ check_5105daa0642a_66 20170701 := by
  unfold check_5105daa0642a_66 reached
  decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第五十三条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b440ac3f355_53 := reached 20110101
theorem rule_8b440ac3f355_53 (d : Nat) (h : check_8b440ac3f355_53 d) (later : Nat) (le : d ≤ later) :
    check_8b440ac3f355_53 later := reached_later h le
example : ¬ check_8b440ac3f355_53 20101231 ∧ check_8b440ac3f355_53 20110101 := by
  unfold check_8b440ac3f355_53 reached
  decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十七条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9467bd115ba2_47 := reached 20030301
theorem rule_9467bd115ba2_47 (d : Nat) (h : check_9467bd115ba2_47 d) (later : Nat) (le : d ≤ later) :
    check_9467bd115ba2_47 later := reached_later h le
example : ¬ check_9467bd115ba2_47 20030228 ∧ check_9467bd115ba2_47 20030301 := by
  unfold check_9467bd115ba2_47 reached
  decide

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第二十四条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6e230d5e98c_24 := reached 20050301
theorem rule_d6e230d5e98c_24 (d : Nat) (h : check_d6e230d5e98c_24 d) (later : Nat) (le : d ≤ later) :
    check_d6e230d5e98c_24 later := reached_later h le
example : ¬ check_d6e230d5e98c_24 20050228 ∧ check_d6e230d5e98c_24 20050301 := by
  unfold check_d6e230d5e98c_24 reached
  decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76bd6ac33b75_56 := reached 20240501
theorem rule_76bd6ac33b75_56 (d : Nat) (h : check_76bd6ac33b75_56 d) (later : Nat) (le : d ≤ later) :
    check_76bd6ac33b75_56 later := reached_later h le
example : ¬ check_76bd6ac33b75_56 20240430 ∧ check_76bd6ac33b75_56 20240501 := by
  unfold check_76bd6ac33b75_56 reached
  decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第六十七条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd58f25bb91e_67 := reached 20200501
theorem rule_bd58f25bb91e_67 (d : Nat) (h : check_bd58f25bb91e_67 d) (later : Nat) (le : d ≤ later) :
    check_bd58f25bb91e_67 later := reached_later h le
example : ¬ check_bd58f25bb91e_67 20200430 ∧ check_bd58f25bb91e_67 20200501 := by
  unfold check_bd58f25bb91e_67 reached
  decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十九条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2229c3ad0e74_59 := reached 20131201
theorem rule_2229c3ad0e74_59 (d : Nat) (h : check_2229c3ad0e74_59 d) (later : Nat) (le : d ≤ later) :
    check_2229c3ad0e74_59 later := reached_later h le
example : ¬ check_2229c3ad0e74_59 20131130 ∧ check_2229c3ad0e74_59 20131201 := by
  unfold check_2229c3ad0e74_59 reached
  decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九十五条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ba1afce5484_95 := reached 20130501
theorem rule_4ba1afce5484_95 (d : Nat) (h : check_4ba1afce5484_95 d) (later : Nat) (le : d ≤ later) :
    check_4ba1afce5484_95 later := reached_later h le
example : ¬ check_4ba1afce5484_95 20130430 ∧ check_4ba1afce5484_95 20130501 := by
  unfold check_4ba1afce5484_95 reached
  decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第四十九条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f7841316b79_49 := reached 20150701
theorem rule_0f7841316b79_49 (d : Nat) (h : check_0f7841316b79_49 d) (later : Nat) (le : d ≤ later) :
    check_0f7841316b79_49 later := reached_later h le
example : ¬ check_0f7841316b79_49 20150630 ∧ check_0f7841316b79_49 20150701 := by
  unfold check_0f7841316b79_49 reached
  decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第四十条（节选）　本条例自2000年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d40a7474914_40 := reached 20000801
theorem rule_1d40a7474914_40 (d : Nat) (h : check_1d40a7474914_40 d) (later : Nat) (le : d ≤ later) :
    check_1d40a7474914_40 later := reached_later h le
example : ¬ check_1d40a7474914_40 20000731 ∧ check_1d40a7474914_40 20000801 := by
  unfold check_1d40a7474914_40 reached
  decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第八十七条（节选）　本条例自2024年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_494db03361b4_87 := reached 20240605
theorem rule_494db03361b4_87 (d : Nat) (h : check_494db03361b4_87 d) (later : Nat) (le : d ≤ later) :
    check_494db03361b4_87 later := reached_later h le
example : ¬ check_494db03361b4_87 20240604 ∧ check_494db03361b4_87 20240605 := by
  unfold check_494db03361b4_87 reached
  decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f19cabe5c762_66 := reached 20200501
theorem rule_f19cabe5c762_66 (d : Nat) (h : check_f19cabe5c762_66 d) (later : Nat) (le : d ≤ later) :
    check_f19cabe5c762_66 later := reached_later h le
example : ¬ check_f19cabe5c762_66 20200430 ∧ check_f19cabe5c762_66 20200501 := by
  unfold check_f19cabe5c762_66 reached
  decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十八条（节选）　本条例自2022年4月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62f02681b3e1_68 := reached 20220426
theorem rule_62f02681b3e1_68 (d : Nat) (h : check_62f02681b3e1_68 d) (later : Nat) (le : d ≤ later) :
    check_62f02681b3e1_68 later := reached_later h le
example : ¬ check_62f02681b3e1_68 20220425 ∧ check_62f02681b3e1_68 20220426 := by
  unfold check_62f02681b3e1_68 reached
  decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六十四条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4ffbea6240c_64 := reached 20160701
theorem rule_c4ffbea6240c_64 (d : Nat) (h : check_c4ffbea6240c_64 d) (later : Nat) (le : d ≤ later) :
    check_c4ffbea6240c_64 later := reached_later h le
example : ¬ check_c4ffbea6240c_64 20160630 ∧ check_c4ffbea6240c_64 20160701 := by
  unfold check_c4ffbea6240c_64 reached
  decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十六条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5503d16dbad6_36 := reached 20040201
theorem rule_5503d16dbad6_36 (d : Nat) (h : check_5503d16dbad6_36 d) (later : Nat) (le : d ≤ later) :
    check_5503d16dbad6_36 later := reached_later h le
example : ¬ check_5503d16dbad6_36 20040131 ∧ check_5503d16dbad6_36 20040201 := by
  unfold check_5503d16dbad6_36 reached
  decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第七十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e7b9c7ee0a1_73 := reached 20220101
theorem rule_1e7b9c7ee0a1_73 (d : Nat) (h : check_1e7b9c7ee0a1_73 d) (later : Nat) (le : d ≤ later) :
    check_1e7b9c7ee0a1_73 later := reached_later h le
example : ¬ check_1e7b9c7ee0a1_73 20211231 ∧ check_1e7b9c7ee0a1_73 20220101 := by
  unfold check_1e7b9c7ee0a1_73 reached
  decide

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三十五条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c737ddaa256_35 := reached 20160901
theorem rule_7c737ddaa256_35 (d : Nat) (h : check_7c737ddaa256_35 d) (later : Nat) (le : d ≤ later) :
    check_7c737ddaa256_35 later := reached_later h le
example : ¬ check_7c737ddaa256_35 20160831 ∧ check_7c737ddaa256_35 20160901 := by
  unfold check_7c737ddaa256_35 reached
  decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第五十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29db3561825c_53 := reached 20200301
theorem rule_29db3561825c_53 (d : Nat) (h : check_29db3561825c_53 d) (later : Nat) (le : d ≤ later) :
    check_29db3561825c_53 later := reached_later h le
example : ¬ check_29db3561825c_53 20200229 ∧ check_29db3561825c_53 20200301 := by
  unfold check_29db3561825c_53 reached
  decide

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第四十二条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_612dcd9a0340_42 := reached 19990101
theorem rule_612dcd9a0340_42 (d : Nat) (h : check_612dcd9a0340_42 d) (later : Nat) (le : d ≤ later) :
    check_612dcd9a0340_42 later := reached_later h le
example : ¬ check_612dcd9a0340_42 19981231 ∧ check_612dcd9a0340_42 19990101 := by
  unfold check_612dcd9a0340_42 reached
  decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ee820d50066_89 := reached 20230301
theorem rule_1ee820d50066_89 (d : Nat) (h : check_1ee820d50066_89 d) (later : Nat) (le : d ≤ later) :
    check_1ee820d50066_89 later := reached_later h le
example : ¬ check_1ee820d50066_89 20230228 ∧ check_1ee820d50066_89 20230301 := by
  unfold check_1ee820d50066_89 reached
  decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第六十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41ab8e815aa6_63 := reached 20200301
theorem rule_41ab8e815aa6_63 (d : Nat) (h : check_41ab8e815aa6_63 d) (later : Nat) (le : d ≤ later) :
    check_41ab8e815aa6_63 later := reached_later h le
example : ¬ check_41ab8e815aa6_63 20200229 ∧ check_41ab8e815aa6_63 20200301 := by
  unfold check_41ab8e815aa6_63 reached
  decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第六十一条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac36e71ba5c1_61 := reached 20220901
theorem rule_ac36e71ba5c1_61 (d : Nat) (h : check_ac36e71ba5c1_61 d) (later : Nat) (le : d ≤ later) :
    check_ac36e71ba5c1_61 later := reached_later h le
example : ¬ check_ac36e71ba5c1_61 20220831 ∧ check_ac36e71ba5c1_61 20220901 := by
  unfold check_ac36e71ba5c1_61 reached
  decide

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b65dfe32da79_58 := reached 20220101
theorem rule_b65dfe32da79_58 (d : Nat) (h : check_b65dfe32da79_58 d) (later : Nat) (le : d ≤ later) :
    check_b65dfe32da79_58 later := reached_later h le
example : ¬ check_b65dfe32da79_58 20211231 ∧ check_b65dfe32da79_58 20220101 := by
  unfold check_b65dfe32da79_58 reached
  decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第四十九条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2af5621c42d_49 := reached 20140501
theorem rule_b2af5621c42d_49 (d : Nat) (h : check_b2af5621c42d_49 d) (later : Nat) (le : d ≤ later) :
    check_b2af5621c42d_49 later := reached_later h le
example : ¬ check_b2af5621c42d_49 20140430 ∧ check_b2af5621c42d_49 20140501 := by
  unfold check_b2af5621c42d_49 reached
  decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第六十二条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8714c60de370_62 := reached 20150701
theorem rule_8714c60de370_62 (d : Nat) (h : check_8714c60de370_62 d) (later : Nat) (le : d ≤ later) :
    check_8714c60de370_62 later := reached_later h le
example : ¬ check_8714c60de370_62 20150630 ∧ check_8714c60de370_62 20150701 := by
  unfold check_8714c60de370_62 reached
  decide

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第五十四条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0eebf2a4b94_54 := reached 20110301
theorem rule_a0eebf2a4b94_54 (d : Nat) (h : check_a0eebf2a4b94_54 d) (later : Nat) (le : d ≤ later) :
    check_a0eebf2a4b94_54 later := reached_later h le
example : ¬ check_a0eebf2a4b94_54 20110228 ∧ check_a0eebf2a4b94_54 20110301 := by
  unfold check_a0eebf2a4b94_54 reached
  decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第三十七条（节选）　本条例自2012年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_997d26a5c758_37 := reached 20120401
theorem rule_997d26a5c758_37 (d : Nat) (h : check_997d26a5c758_37 d) (later : Nat) (le : d ≤ later) :
    check_997d26a5c758_37 later := reached_later h le
example : ¬ check_997d26a5c758_37 20120331 ∧ check_997d26a5c758_37 20120401 := by
  unfold check_997d26a5c758_37 reached
  decide

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b90049f13c7_47 := reached 20190501
theorem rule_0b90049f13c7_47 (d : Nat) (h : check_0b90049f13c7_47 d) (later : Nat) (le : d ≤ later) :
    check_0b90049f13c7_47 later := reached_later h le
example : ¬ check_0b90049f13c7_47 20190430 ∧ check_0b90049f13c7_47 20190501 := by
  unfold check_0b90049f13c7_47 reached
  decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第四十条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bad29c58b597_40 := reached 20041201
theorem rule_bad29c58b597_40 (d : Nat) (h : check_bad29c58b597_40 d) (later : Nat) (le : d ≤ later) :
    check_bad29c58b597_40 later := reached_later h le
example : ¬ check_bad29c58b597_40 20041130 ∧ check_bad29c58b597_40 20041201 := by
  unfold check_bad29c58b597_40 reached
  decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第四十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9398348b5efe_46 := reached 20160501
theorem rule_9398348b5efe_46 (d : Nat) (h : check_9398348b5efe_46 d) (later : Nat) (le : d ≤ later) :
    check_9398348b5efe_46 later := reached_later h le
example : ¬ check_9398348b5efe_46 20160430 ∧ check_9398348b5efe_46 20160501 := by
  unfold check_9398348b5efe_46 reached
  decide

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第五十四条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aab5993d91c1_54 := reached 20110201
theorem rule_aab5993d91c1_54 (d : Nat) (h : check_aab5993d91c1_54 d) (later : Nat) (le : d ≤ later) :
    check_aab5993d91c1_54 later := reached_later h le
example : ¬ check_aab5993d91c1_54 20110131 ∧ check_aab5993d91c1_54 20110201 := by
  unfold check_aab5993d91c1_54 reached
  decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三十四条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13a0435d95ff_34 := reached 20120101
theorem rule_13a0435d95ff_34 (d : Nat) (h : check_13a0435d95ff_34 d) (later : Nat) (le : d ≤ later) :
    check_13a0435d95ff_34 later := reached_later h le
example : ¬ check_13a0435d95ff_34 20111231 ∧ check_13a0435d95ff_34 20120101 := by
  unfold check_13a0435d95ff_34 reached
  decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十六条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9058c6e11002_166 := reached 20221101
theorem rule_9058c6e11002_166 (d : Nat) (h : check_9058c6e11002_166 d) (later : Nat) (le : d ≤ later) :
    check_9058c6e11002_166 later := reached_later h le
example : ¬ check_9058c6e11002_166 20221031 ∧ check_9058c6e11002_166 20221101 := by
  unfold check_9058c6e11002_166 reached
  decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三十八条（节选）　本条例自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd12087beec2_38 := reached 19981101
theorem rule_cd12087beec2_38 (d : Nat) (h : check_cd12087beec2_38 d) (later : Nat) (le : d ≤ later) :
    check_cd12087beec2_38 later := reached_later h le
example : ¬ check_cd12087beec2_38 19981031 ∧ check_cd12087beec2_38 19981101 := by
  unfold check_cd12087beec2_38 reached
  decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第四十四条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2882868ba6d_44 := reached 20080101
theorem rule_b2882868ba6d_44 (d : Nat) (h : check_b2882868ba6d_44 d) (later : Nat) (le : d ≤ later) :
    check_b2882868ba6d_44 later := reached_later h le
example : ¬ check_b2882868ba6d_44 20071231 ∧ check_b2882868ba6d_44 20080101 := by
  unfold check_b2882868ba6d_44 reached
  decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第四十八条（节选）　本条例自2012年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0da37261e464_48 := reached 20120401
theorem rule_0da37261e464_48 (d : Nat) (h : check_0da37261e464_48 d) (later : Nat) (le : d ≤ later) :
    check_0da37261e464_48 later := reached_later h le
example : ¬ check_0da37261e464_48 20120331 ∧ check_0da37261e464_48 20120401 := by
  unfold check_0da37261e464_48 reached
  decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第六十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bfbcb0f3f29_65 := reached 20140301
theorem rule_9bfbcb0f3f29_65 (d : Nat) (h : check_9bfbcb0f3f29_65 d) (later : Nat) (le : d ≤ later) :
    check_9bfbcb0f3f29_65 later := reached_later h le
example : ¬ check_9bfbcb0f3f29_65 20140228 ∧ check_9bfbcb0f3f29_65 20140301 := by
  unfold check_9bfbcb0f3f29_65 reached
  decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第六十四条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3dd2126df802_64 := reached 20220501
theorem rule_3dd2126df802_64 (d : Nat) (h : check_3dd2126df802_64 d) (later : Nat) (le : d ≤ later) :
    check_3dd2126df802_64 later := reached_later h le
example : ¬ check_3dd2126df802_64 20220430 ∧ check_3dd2126df802_64 20220501 := by
  unfold check_3dd2126df802_64 reached
  decide

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十六条（节选）　本条例自2005年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9f6219c5c9a_46 := reached 20050605
theorem rule_d9f6219c5c9a_46 (d : Nat) (h : check_d9f6219c5c9a_46 d) (later : Nat) (le : d ≤ later) :
    check_d9f6219c5c9a_46 later := reached_later h le
example : ¬ check_d9f6219c5c9a_46 20050604 ∧ check_d9f6219c5c9a_46 20050605 := by
  unfold check_d9f6219c5c9a_46 reached
  decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第七十条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7c43b52ef60_70 := reached 20230301
theorem rule_f7c43b52ef60_70 (d : Nat) (h : check_f7c43b52ef60_70 d) (later : Nat) (le : d ≤ later) :
    check_f7c43b52ef60_70 later := reached_later h le
example : ¬ check_f7c43b52ef60_70 20230228 ∧ check_f7c43b52ef60_70 20230301 := by
  unfold check_f7c43b52ef60_70 reached
  decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十六条（节选）　本条例自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3744af96fb70_46 := reached 19990701
theorem rule_3744af96fb70_46 (d : Nat) (h : check_3744af96fb70_46 d) (later : Nat) (le : d ≤ later) :
    check_3744af96fb70_46 later := reached_later h le
example : ¬ check_3744af96fb70_46 19990630 ∧ check_3744af96fb70_46 19990701 := by
  unfold check_3744af96fb70_46 reached
  decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第五十六条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63d1cbdae674_56 := reached 20111201
theorem rule_63d1cbdae674_56 (d : Nat) (h : check_63d1cbdae674_56 d) (later : Nat) (le : d ≤ later) :
    check_63d1cbdae674_56 later := reached_later h le
example : ¬ check_63d1cbdae674_56 20111130 ∧ check_63d1cbdae674_56 20111201 := by
  unfold check_63d1cbdae674_56 reached
  decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十九条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7456336c1af2_59 := reached 20230501
theorem rule_7456336c1af2_59 (d : Nat) (h : check_7456336c1af2_59 d) (later : Nat) (le : d ≤ later) :
    check_7456336c1af2_59 later := reached_later h le
example : ¬ check_7456336c1af2_59 20230430 ∧ check_7456336c1af2_59 20230501 := by
  unfold check_7456336c1af2_59 reached
  decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十九条（节选）　本条例自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3790a84de09f_59 := reached 20130401
theorem rule_3790a84de09f_59 (d : Nat) (h : check_3790a84de09f_59 d) (later : Nat) (le : d ≤ later) :
    check_3790a84de09f_59 later := reached_later h le
example : ¬ check_3790a84de09f_59 20130331 ∧ check_3790a84de09f_59 20130401 := by
  unfold check_3790a84de09f_59 reached
  decide

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三十九条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77baf3d05e85_39 := reached 20121001
theorem rule_77baf3d05e85_39 (d : Nat) (h : check_77baf3d05e85_39 d) (later : Nat) (le : d ≤ later) :
    check_77baf3d05e85_39 later := reached_later h le
example : ¬ check_77baf3d05e85_39 20120930 ∧ check_77baf3d05e85_39 20121001 := by
  unfold check_77baf3d05e85_39 reached
  decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f536304f663_34 (published day : Nat) := reached published day
theorem rule_2f536304f663_34 (published d later : Nat) (h : check_2f536304f663_34 published d) (le : d ≤ later) :
    check_2f536304f663_34 published later := reached_later h le
example : ¬ check_2f536304f663_34 20240229 20240228 := by
  unfold check_2f536304f663_34 reached
  decide
example : check_2f536304f663_34 20240229 20240229 ∧ check_2f536304f663_34 20240229 20240301 := by
  unfold check_2f536304f663_34 reached
  decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第五十三条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a254412145f_53 := reached 20160701
theorem rule_2a254412145f_53 (d : Nat) (h : check_2a254412145f_53 d) (later : Nat) (le : d ≤ later) :
    check_2a254412145f_53 later := reached_later h le
example : ¬ check_2a254412145f_53 20160630 ∧ check_2a254412145f_53 20160701 := by
  unfold check_2a254412145f_53 reached
  decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第六十七条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c88e4faede7c_67 := reached 20140801
theorem rule_c88e4faede7c_67 (d : Nat) (h : check_c88e4faede7c_67 d) (later : Nat) (le : d ≤ later) :
    check_c88e4faede7c_67 later := reached_later h le
example : ¬ check_c88e4faede7c_67 20140731 ∧ check_c88e4faede7c_67 20140801 := by
  unfold check_c88e4faede7c_67 reached
  decide

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第六十四条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b469cd6bb122_64 := reached 20180201
theorem rule_b469cd6bb122_64 (d : Nat) (h : check_b469cd6bb122_64 d) (later : Nat) (le : d ≤ later) :
    check_b469cd6bb122_64 later := reached_later h le
example : ¬ check_b469cd6bb122_64 20180131 ∧ check_b469cd6bb122_64 20180201 := by
  unfold check_b469cd6bb122_64 reached
  decide

end LocalLaw.Supplement
