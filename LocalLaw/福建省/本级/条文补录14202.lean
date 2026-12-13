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

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第四十七条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7241dc953955_47 := reached 20131201
theorem rule_7241dc953955_47 (d : Nat) (h : check_7241dc953955_47 d) (later : Nat) (le : d ≤ later) :
    check_7241dc953955_47 later := reached_later h le
example : ¬ check_7241dc953955_47 20131130 ∧ check_7241dc953955_47 20131201 := by
  unfold check_7241dc953955_47 reached
  decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第六十二条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3111ea86d4ef_62 := reached 20241001
theorem rule_3111ea86d4ef_62 (d : Nat) (h : check_3111ea86d4ef_62 d) (later : Nat) (le : d ≤ later) :
    check_3111ea86d4ef_62 later := reached_later h le
example : ¬ check_3111ea86d4ef_62 20240930 ∧ check_3111ea86d4ef_62 20241001 := by
  unfold check_3111ea86d4ef_62 reached
  decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第三十四条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ff2f7382de5_34 := reached 20090801
theorem rule_3ff2f7382de5_34 (d : Nat) (h : check_3ff2f7382de5_34 d) (later : Nat) (le : d ≤ later) :
    check_3ff2f7382de5_34 later := reached_later h le
example : ¬ check_3ff2f7382de5_34 20090731 ∧ check_3ff2f7382de5_34 20090801 := by
  unfold check_3ff2f7382de5_34 reached
  decide

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bae0adced72_21 (published day : Nat) := reached published day
theorem rule_5bae0adced72_21 (published d later : Nat) (h : check_5bae0adced72_21 published d) (le : d ≤ later) :
    check_5bae0adced72_21 published later := reached_later h le
example : ¬ check_5bae0adced72_21 20240229 20240228 := by
  unfold check_5bae0adced72_21 reached
  decide
example : check_5bae0adced72_21 20240229 20240229 ∧ check_5bae0adced72_21 20240229 20240301 := by
  unfold check_5bae0adced72_21 reached
  decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第七十条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b68f96ee18c7_70 := reached 20211101
theorem rule_b68f96ee18c7_70 (d : Nat) (h : check_b68f96ee18c7_70 d) (later : Nat) (le : d ≤ later) :
    check_b68f96ee18c7_70 later := reached_later h le
example : ¬ check_b68f96ee18c7_70 20211031 ∧ check_b68f96ee18c7_70 20211101 := by
  unfold check_b68f96ee18c7_70 reached
  decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第四十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_798fa7fb70fa_49 := reached 20160101
theorem rule_798fa7fb70fa_49 (d : Nat) (h : check_798fa7fb70fa_49 d) (later : Nat) (le : d ≤ later) :
    check_798fa7fb70fa_49 later := reached_later h le
example : ¬ check_798fa7fb70fa_49 20151231 ∧ check_798fa7fb70fa_49 20160101 := by
  unfold check_798fa7fb70fa_49 reached
  decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9b5488f0aca_36 (published day : Nat) := reached published day
theorem rule_c9b5488f0aca_36 (published d later : Nat) (h : check_c9b5488f0aca_36 published d) (le : d ≤ later) :
    check_c9b5488f0aca_36 published later := reached_later h le
example : ¬ check_c9b5488f0aca_36 20240229 20240228 := by
  unfold check_c9b5488f0aca_36 reached
  decide
example : check_c9b5488f0aca_36 20240229 20240229 ∧ check_c9b5488f0aca_36 20240229 20240301 := by
  unfold check_c9b5488f0aca_36 reached
  decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第六十六条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ca802163610_66 := reached 20251201
theorem rule_5ca802163610_66 (d : Nat) (h : check_5ca802163610_66 d) (later : Nat) (le : d ≤ later) :
    check_5ca802163610_66 later := reached_later h le
example : ¬ check_5ca802163610_66 20251130 ∧ check_5ca802163610_66 20251201 := by
  unfold check_5ca802163610_66 reached
  decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十八条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d90097a694d_38 := reached 20060701
theorem rule_5d90097a694d_38 (d : Nat) (h : check_5d90097a694d_38 d) (later : Nat) (le : d ≤ later) :
    check_5d90097a694d_38 later := reached_later h le
example : ¬ check_5d90097a694d_38 20060630 ∧ check_5d90097a694d_38 20060701 := by
  unfold check_5d90097a694d_38 reached
  decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三十九条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_827a225daf50_39 := reached 20021201
theorem rule_827a225daf50_39 (d : Nat) (h : check_827a225daf50_39 d) (later : Nat) (le : d ≤ later) :
    check_827a225daf50_39 later := reached_later h le
example : ¬ check_827a225daf50_39 20021130 ∧ check_827a225daf50_39 20021201 := by
  unfold check_827a225daf50_39 reached
  decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四十六条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e15f6fdb746a_46 := reached 20040901
theorem rule_e15f6fdb746a_46 (d : Nat) (h : check_e15f6fdb746a_46 d) (later : Nat) (le : d ≤ later) :
    check_e15f6fdb746a_46 later := reached_later h le
example : ¬ check_e15f6fdb746a_46 20040831 ∧ check_e15f6fdb746a_46 20040901 := by
  unfold check_e15f6fdb746a_46 reached
  decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第四十七条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ab1fd097ab2_47 := reached 20080301
theorem rule_5ab1fd097ab2_47 (d : Nat) (h : check_5ab1fd097ab2_47 d) (later : Nat) (le : d ≤ later) :
    check_5ab1fd097ab2_47 later := reached_later h le
example : ¬ check_5ab1fd097ab2_47 20080229 ∧ check_5ab1fd097ab2_47 20080301 := by
  unfold check_5ab1fd097ab2_47 reached
  decide

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第二十四条（节选）　本条例自1997年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25d68d00f837_24 := reached 19970901
theorem rule_25d68d00f837_24 (d : Nat) (h : check_25d68d00f837_24 d) (later : Nat) (le : d ≤ later) :
    check_25d68d00f837_24 later := reached_later h le
example : ¬ check_25d68d00f837_24 19970831 ∧ check_25d68d00f837_24 19970901 := by
  unfold check_25d68d00f837_24 reached
  decide

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十八条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87af5dab2e76_28 := reached 20231101
theorem rule_87af5dab2e76_28 (d : Nat) (h : check_87af5dab2e76_28 d) (later : Nat) (le : d ≤ later) :
    check_87af5dab2e76_28 later := reached_later h le
example : ¬ check_87af5dab2e76_28 20231031 ∧ check_87af5dab2e76_28 20231101 := by
  unfold check_87af5dab2e76_28 reached
  decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十九条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4396bc09c9d_49 := reached 20181101
theorem rule_f4396bc09c9d_49 (d : Nat) (h : check_f4396bc09c9d_49 d) (later : Nat) (le : d ≤ later) :
    check_f4396bc09c9d_49 later := reached_later h le
example : ¬ check_f4396bc09c9d_49 20181031 ∧ check_f4396bc09c9d_49 20181101 := by
  unfold check_f4396bc09c9d_49 reached
  decide

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第七十三条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6d04900bfbf_73 := reached 20181101
theorem rule_a6d04900bfbf_73 (d : Nat) (h : check_a6d04900bfbf_73 d) (later : Nat) (le : d ≤ later) :
    check_a6d04900bfbf_73 later := reached_later h le
example : ¬ check_a6d04900bfbf_73 20181031 ∧ check_a6d04900bfbf_73 20181101 := by
  unfold check_a6d04900bfbf_73 reached
  decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第七十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_476cf185ee3b_70 := reached 20220501
theorem rule_476cf185ee3b_70 (d : Nat) (h : check_476cf185ee3b_70 d) (later : Nat) (le : d ≤ later) :
    check_476cf185ee3b_70 later := reached_later h le
example : ¬ check_476cf185ee3b_70 20220430 ∧ check_476cf185ee3b_70 20220501 := by
  unfold check_476cf185ee3b_70 reached
  decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第四十一条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdf5f53d1ffe_41 := reached 20150901
theorem rule_fdf5f53d1ffe_41 (d : Nat) (h : check_fdf5f53d1ffe_41 d) (later : Nat) (le : d ≤ later) :
    check_fdf5f53d1ffe_41 later := reached_later h le
example : ¬ check_fdf5f53d1ffe_41 20150831 ∧ check_fdf5f53d1ffe_41 20150901 := by
  unfold check_fdf5f53d1ffe_41 reached
  decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第六十六条（节选）　本条例自2015年12月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3195043a382_66 := reached 20151201
theorem rule_e3195043a382_66 (d : Nat) (h : check_e3195043a382_66 d) (later : Nat) (le : d ≤ later) :
    check_e3195043a382_66 later := reached_later h le
example : ¬ check_e3195043a382_66 20151130 ∧ check_e3195043a382_66 20151201 := by
  unfold check_e3195043a382_66 reached
  decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四十五条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db10386e0afb_45 := reached 19980101
theorem rule_db10386e0afb_45 (d : Nat) (h : check_db10386e0afb_45 d) (later : Nat) (le : d ≤ later) :
    check_db10386e0afb_45 later := reached_later h le
example : ¬ check_db10386e0afb_45 19971231 ∧ check_db10386e0afb_45 19980101 := by
  unfold check_db10386e0afb_45 reached
  decide

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa9f8bfcad5f_31 (published day : Nat) := reached published day
theorem rule_aa9f8bfcad5f_31 (published d later : Nat) (h : check_aa9f8bfcad5f_31 published d) (le : d ≤ later) :
    check_aa9f8bfcad5f_31 published later := reached_later h le
example : ¬ check_aa9f8bfcad5f_31 20240229 20240228 := by
  unfold check_aa9f8bfcad5f_31 reached
  decide
example : check_aa9f8bfcad5f_31 20240229 20240229 ∧ check_aa9f8bfcad5f_31 20240229 20240301 := by
  unfold check_aa9f8bfcad5f_31 reached
  decide

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c002fee1a01_15 (published day : Nat) := reached published day
theorem rule_1c002fee1a01_15 (published d later : Nat) (h : check_1c002fee1a01_15 published d) (le : d ≤ later) :
    check_1c002fee1a01_15 published later := reached_later h le
example : ¬ check_1c002fee1a01_15 20240229 20240228 := by
  unfold check_1c002fee1a01_15 reached
  decide
example : check_1c002fee1a01_15 20240229 20240229 ∧ check_1c002fee1a01_15 20240229 20240301 := by
  unfold check_1c002fee1a01_15 reached
  decide

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第三十二条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d253e906b541_32 := reached 20070901
theorem rule_d253e906b541_32 (d : Nat) (h : check_d253e906b541_32 d) (later : Nat) (le : d ≤ later) :
    check_d253e906b541_32 later := reached_later h le
example : ¬ check_d253e906b541_32 20070831 ∧ check_d253e906b541_32 20070901 := by
  unfold check_d253e906b541_32 reached
  decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第五十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4463078aba46_56 := reached 20130301
theorem rule_4463078aba46_56 (d : Nat) (h : check_4463078aba46_56 d) (later : Nat) (le : d ≤ later) :
    check_4463078aba46_56 later := reached_later h le
example : ¬ check_4463078aba46_56 20130228 ∧ check_4463078aba46_56 20130301 := by
  unfold check_4463078aba46_56 reached
  decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十七条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73a95ddf73e6_27 := reached 20200801
theorem rule_73a95ddf73e6_27 (d : Nat) (h : check_73a95ddf73e6_27 d) (later : Nat) (le : d ≤ later) :
    check_73a95ddf73e6_27 later := reached_later h le
example : ¬ check_73a95ddf73e6_27 20200731 ∧ check_73a95ddf73e6_27 20200801 := by
  unfold check_73a95ddf73e6_27 reached
  decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十五条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94ec5413429e_35 := reached 20230901
theorem rule_94ec5413429e_35 (d : Nat) (h : check_94ec5413429e_35 d) (later : Nat) (le : d ≤ later) :
    check_94ec5413429e_35 later := reached_later h le
example : ¬ check_94ec5413429e_35 20230831 ∧ check_94ec5413429e_35 20230901 := by
  unfold check_94ec5413429e_35 reached
  decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第七十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_852b3b54a213_72 := reached 20170301
theorem rule_852b3b54a213_72 (d : Nat) (h : check_852b3b54a213_72 d) (later : Nat) (le : d ≤ later) :
    check_852b3b54a213_72 later := reached_later h le
example : ¬ check_852b3b54a213_72 20170228 ∧ check_852b3b54a213_72 20170301 := by
  unfold check_852b3b54a213_72 reached
  decide

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十九条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3d7983851b4_49 := reached 20121001
theorem rule_d3d7983851b4_49 (d : Nat) (h : check_d3d7983851b4_49 d) (later : Nat) (le : d ≤ later) :
    check_d3d7983851b4_49 later := reached_later h le
example : ¬ check_d3d7983851b4_49 20120930 ∧ check_d3d7983851b4_49 20121001 := by
  unfold check_d3d7983851b4_49 reached
  decide

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第三十二条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3d71c1a3787_32 := reached 20171201
theorem rule_f3d71c1a3787_32 (d : Nat) (h : check_f3d71c1a3787_32 d) (later : Nat) (le : d ≤ later) :
    check_f3d71c1a3787_32 later := reached_later h le
example : ¬ check_f3d71c1a3787_32 20171130 ∧ check_f3d71c1a3787_32 20171201 := by
  unfold check_f3d71c1a3787_32 reached
  decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第七十四条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10af3cef6da8_74 := reached 20191001
theorem rule_10af3cef6da8_74 (d : Nat) (h : check_10af3cef6da8_74 d) (later : Nat) (le : d ≤ later) :
    check_10af3cef6da8_74 later := reached_later h le
example : ¬ check_10af3cef6da8_74 20190930 ∧ check_10af3cef6da8_74 20191001 := by
  unfold check_10af3cef6da8_74 reached
  decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8651ef4bffe6_16 (published day : Nat) := reached published day
theorem rule_8651ef4bffe6_16 (published d later : Nat) (h : check_8651ef4bffe6_16 published d) (le : d ≤ later) :
    check_8651ef4bffe6_16 published later := reached_later h le
example : ¬ check_8651ef4bffe6_16 20240229 20240228 := by
  unfold check_8651ef4bffe6_16 reached
  decide
example : check_8651ef4bffe6_16 20240229 20240229 ∧ check_8651ef4bffe6_16 20240229 20240301 := by
  unfold check_8651ef4bffe6_16 reached
  decide

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文节选
第六条（节选）　本规定自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa408d0115d7_6 := reached 20160601
theorem rule_aa408d0115d7_6 (d : Nat) (h : check_aa408d0115d7_6 d) (later : Nat) (le : d ≤ later) :
    check_aa408d0115d7_6 later := reached_later h le
example : ¬ check_aa408d0115d7_6 20160531 ∧ check_aa408d0115d7_6 20160601 := by
  unfold check_aa408d0115d7_6 reached
  decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十九条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69957600e75c_29 := reached 20050701
theorem rule_69957600e75c_29 (d : Nat) (h : check_69957600e75c_29 d) (later : Nat) (le : d ≤ later) :
    check_69957600e75c_29 later := reached_later h le
example : ¬ check_69957600e75c_29 20050630 ∧ check_69957600e75c_29 20050701 := by
  unfold check_69957600e75c_29 reached
  decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第七十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a4237eca946_78 := reached 20140101
theorem rule_5a4237eca946_78 (d : Nat) (h : check_5a4237eca946_78 d) (later : Nat) (le : d ≤ later) :
    check_5a4237eca946_78 later := reached_later h le
example : ¬ check_5a4237eca946_78 20131231 ∧ check_5a4237eca946_78 20140101 := by
  unfold check_5a4237eca946_78 reached
  decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三十五条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c08378a8bc7_35 := reached 20050901
theorem rule_4c08378a8bc7_35 (d : Nat) (h : check_4c08378a8bc7_35 d) (later : Nat) (le : d ≤ later) :
    check_4c08378a8bc7_35 later := reached_later h le
example : ¬ check_4c08378a8bc7_35 20050831 ∧ check_4c08378a8bc7_35 20050901 := by
  unfold check_4c08378a8bc7_35 reached
  decide

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5620425e5eb3_18 (published day : Nat) := reached published day
theorem rule_5620425e5eb3_18 (published d later : Nat) (h : check_5620425e5eb3_18 published d) (le : d ≤ later) :
    check_5620425e5eb3_18 published later := reached_later h le
example : ¬ check_5620425e5eb3_18 20240229 20240228 := by
  unfold check_5620425e5eb3_18 reached
  decide
example : check_5620425e5eb3_18 20240229 20240229 ∧ check_5620425e5eb3_18 20240229 20240301 := by
  unfold check_5620425e5eb3_18 reached
  decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第十八条（节选）　本规定自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe853cffe6c2_18 := reached 20140501
theorem rule_fe853cffe6c2_18 (d : Nat) (h : check_fe853cffe6c2_18 d) (later : Nat) (le : d ≤ later) :
    check_fe853cffe6c2_18 later := reached_later h le
example : ¬ check_fe853cffe6c2_18 20140430 ∧ check_fe853cffe6c2_18 20140501 := by
  unfold check_fe853cffe6c2_18 reached
  decide

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第五十一条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_184ed64d7549_51 := reached 20131201
theorem rule_184ed64d7549_51 (d : Nat) (h : check_184ed64d7549_51 d) (later : Nat) (le : d ≤ later) :
    check_184ed64d7549_51 later := reached_later h le
example : ¬ check_184ed64d7549_51 20131130 ∧ check_184ed64d7549_51 20131201 := by
  unfold check_184ed64d7549_51 reached
  decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四十七条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7b32e078eb1_47 := reached 20190601
theorem rule_a7b32e078eb1_47 (d : Nat) (h : check_a7b32e078eb1_47 d) (later : Nat) (le : d ≤ later) :
    check_a7b32e078eb1_47 later := reached_later h le
example : ¬ check_a7b32e078eb1_47 20190531 ∧ check_a7b32e078eb1_47 20190601 := by
  unfold check_a7b32e078eb1_47 reached
  decide

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十五条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4eef2272051_55 := reached 20231101
theorem rule_d4eef2272051_55 (d : Nat) (h : check_d4eef2272051_55 d) (later : Nat) (le : d ≤ later) :
    check_d4eef2272051_55 later := reached_later h le
example : ¬ check_d4eef2272051_55 20231031 ∧ check_d4eef2272051_55 20231101 := by
  unfold check_d4eef2272051_55 reached
  decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五十八条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73e408255b19_58 := reached 20150801
theorem rule_73e408255b19_58 (d : Nat) (h : check_73e408255b19_58 d) (later : Nat) (le : d ≤ later) :
    check_73e408255b19_58 later := reached_later h le
example : ¬ check_73e408255b19_58 20150731 ∧ check_73e408255b19_58 20150801 := by
  unfold check_73e408255b19_58 reached
  decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一百二十条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13c31f72871c_120 := reached 20171001
theorem rule_13c31f72871c_120 (d : Nat) (h : check_13c31f72871c_120 d) (later : Nat) (le : d ≤ later) :
    check_13c31f72871c_120 later := reached_later h le
example : ¬ check_13c31f72871c_120 20170930 ∧ check_13c31f72871c_120 20171001 := by
  unfold check_13c31f72871c_120 reached
  decide

end LocalLaw.Supplement
