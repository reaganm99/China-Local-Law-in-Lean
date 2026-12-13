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

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第五十四条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5235ea733c1f_54 := reached 20090101
theorem rule_5235ea733c1f_54 (d : Nat) (h : check_5235ea733c1f_54 d) (later : Nat) (le : d ≤ later) :
    check_5235ea733c1f_54 later := reached_later h le
example : ¬ check_5235ea733c1f_54 20081231 ∧ check_5235ea733c1f_54 20090101 := by
  unfold check_5235ea733c1f_54 reached
  decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三十九条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db26658be02c_39 := reached 20150301
theorem rule_db26658be02c_39 (d : Nat) (h : check_db26658be02c_39 d) (later : Nat) (le : d ≤ later) :
    check_db26658be02c_39 later := reached_later h le
example : ¬ check_db26658be02c_39 20150228 ∧ check_db26658be02c_39 20150301 := by
  unfold check_db26658be02c_39 reached
  decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第三十一条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_611dfddf80fa_31 := reached 20130901
theorem rule_611dfddf80fa_31 (d : Nat) (h : check_611dfddf80fa_31 d) (later : Nat) (le : d ≤ later) :
    check_611dfddf80fa_31 later := reached_later h le
example : ¬ check_611dfddf80fa_31 20130831 ∧ check_611dfddf80fa_31 20130901 := by
  unfold check_611dfddf80fa_31 reached
  decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第五十五条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f995474ca4e9_55 := reached 20090101
theorem rule_f995474ca4e9_55 (d : Nat) (h : check_f995474ca4e9_55 d) (later : Nat) (le : d ≤ later) :
    check_f995474ca4e9_55 later := reached_later h le
example : ¬ check_f995474ca4e9_55 20081231 ∧ check_f995474ca4e9_55 20090101 := by
  unfold check_f995474ca4e9_55 reached
  decide

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第三十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a4be0f5e2d3_34 := reached 20210101
theorem rule_9a4be0f5e2d3_34 (d : Nat) (h : check_9a4be0f5e2d3_34 d) (later : Nat) (le : d ≤ later) :
    check_9a4be0f5e2d3_34 later := reached_later h le
example : ¬ check_9a4be0f5e2d3_34 20201231 ∧ check_9a4be0f5e2d3_34 20210101 := by
  unfold check_9a4be0f5e2d3_34 reached
  decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五十五条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f4c5c2f849f_55 := reached 20260301
theorem rule_0f4c5c2f849f_55 (d : Nat) (h : check_0f4c5c2f849f_55 d) (later : Nat) (le : d ≤ later) :
    check_0f4c5c2f849f_55 later := reached_later h le
example : ¬ check_0f4c5c2f849f_55 20260228 ∧ check_0f4c5c2f849f_55 20260301 := by
  unfold check_0f4c5c2f849f_55 reached
  decide

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十八条（节选）　本规定自2026年8月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f25a06d57161_18 := reached 20260815
theorem rule_f25a06d57161_18 (d : Nat) (h : check_f25a06d57161_18 d) (later : Nat) (le : d ≤ later) :
    check_f25a06d57161_18 later := reached_later h le
example : ¬ check_f25a06d57161_18 20260814 ∧ check_f25a06d57161_18 20260815 := by
  unfold check_f25a06d57161_18 reached
  decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第三十条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bd008931384_30 := reached 20010101
theorem rule_8bd008931384_30 (d : Nat) (h : check_8bd008931384_30 d) (later : Nat) (le : d ≤ later) :
    check_8bd008931384_30 later := reached_later h le
example : ¬ check_8bd008931384_30 20001231 ∧ check_8bd008931384_30 20010101 := by
  unfold check_8bd008931384_30 reached
  decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第四十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd41d87a21bb_40 := reached 20160701
theorem rule_cd41d87a21bb_40 (d : Nat) (h : check_cd41d87a21bb_40 d) (later : Nat) (le : d ≤ later) :
    check_cd41d87a21bb_40 later := reached_later h le
example : ¬ check_cd41d87a21bb_40 20160630 ∧ check_cd41d87a21bb_40 20160701 := by
  unfold check_cd41d87a21bb_40 reached
  decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第四十五条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f30a973ea2c_45 := reached 20130301
theorem rule_9f30a973ea2c_45 (d : Nat) (h : check_9f30a973ea2c_45 d) (later : Nat) (le : d ≤ later) :
    check_9f30a973ea2c_45 later := reached_later h le
example : ¬ check_9f30a973ea2c_45 20130228 ∧ check_9f30a973ea2c_45 20130301 := by
  unfold check_9f30a973ea2c_45 reached
  decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第三十三条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ee22d207577_33 := reached 20220901
theorem rule_6ee22d207577_33 (d : Nat) (h : check_6ee22d207577_33 d) (later : Nat) (le : d ≤ later) :
    check_6ee22d207577_33 later := reached_later h le
example : ¬ check_6ee22d207577_33 20220831 ∧ check_6ee22d207577_33 20220901 := by
  unfold check_6ee22d207577_33 reached
  decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十七条（节选）　本条例自2006年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ff1733f35b3_67 := reached 20060401
theorem rule_1ff1733f35b3_67 (d : Nat) (h : check_1ff1733f35b3_67 d) (later : Nat) (le : d ≤ later) :
    check_1ff1733f35b3_67 later := reached_later h le
example : ¬ check_1ff1733f35b3_67 20060331 ∧ check_1ff1733f35b3_67 20060401 := by
  unfold check_1ff1733f35b3_67 reached
  decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第四十九条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b02537c1054_49 := reached 20030101
theorem rule_2b02537c1054_49 (d : Nat) (h : check_2b02537c1054_49 d) (later : Nat) (le : d ≤ later) :
    check_2b02537c1054_49 later := reached_later h le
example : ¬ check_2b02537c1054_49 20021231 ∧ check_2b02537c1054_49 20030101 := by
  unfold check_2b02537c1054_49 reached
  decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第五十条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c2858cb0fb8_50 := reached 20071001
theorem rule_8c2858cb0fb8_50 (d : Nat) (h : check_8c2858cb0fb8_50 d) (later : Nat) (le : d ≤ later) :
    check_8c2858cb0fb8_50 later := reached_later h le
example : ¬ check_8c2858cb0fb8_50 20070930 ∧ check_8c2858cb0fb8_50 20071001 := by
  unfold check_8c2858cb0fb8_50 reached
  decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第五十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8c3d578aea2_52 := reached 20070101
theorem rule_f8c3d578aea2_52 (d : Nat) (h : check_f8c3d578aea2_52 d) (later : Nat) (le : d ≤ later) :
    check_f8c3d578aea2_52 later := reached_later h le
example : ¬ check_f8c3d578aea2_52 20061231 ∧ check_f8c3d578aea2_52 20070101 := by
  unfold check_f8c3d578aea2_52 reached
  decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第五十一条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_798d0aa54709_51 := reached 20101001
theorem rule_798d0aa54709_51 (d : Nat) (h : check_798d0aa54709_51 d) (later : Nat) (le : d ≤ later) :
    check_798d0aa54709_51 later := reached_later h le
example : ¬ check_798d0aa54709_51 20100930 ∧ check_798d0aa54709_51 20101001 := by
  unfold check_798d0aa54709_51 reached
  decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第六十一条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c9164b4ade8_61 := reached 20061001
theorem rule_5c9164b4ade8_61 (d : Nat) (h : check_5c9164b4ade8_61 d) (later : Nat) (le : d ≤ later) :
    check_5c9164b4ade8_61 later := reached_later h le
example : ¬ check_5c9164b4ade8_61 20060930 ∧ check_5c9164b4ade8_61 20061001 := by
  unfold check_5c9164b4ade8_61 reached
  decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第二十六条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b573c856149_26 := reached 20030901
theorem rule_1b573c856149_26 (d : Nat) (h : check_1b573c856149_26 d) (later : Nat) (le : d ≤ later) :
    check_1b573c856149_26 later := reached_later h le
example : ¬ check_1b573c856149_26 20030831 ∧ check_1b573c856149_26 20030901 := by
  unfold check_1b573c856149_26 reached
  decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十九条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f965052cd82_69 := reached 20220801
theorem rule_2f965052cd82_69 (d : Nat) (h : check_2f965052cd82_69 d) (later : Nat) (le : d ≤ later) :
    check_2f965052cd82_69 later := reached_later h le
example : ¬ check_2f965052cd82_69 20220731 ∧ check_2f965052cd82_69 20220801 := by
  unfold check_2f965052cd82_69 reached
  decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第五十一条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8356279fe0f8_51 := reached 20210501
theorem rule_8356279fe0f8_51 (d : Nat) (h : check_8356279fe0f8_51 d) (later : Nat) (le : d ≤ later) :
    check_8356279fe0f8_51 later := reached_later h le
example : ¬ check_8356279fe0f8_51 20210430 ∧ check_8356279fe0f8_51 20210501 := by
  unfold check_8356279fe0f8_51 reached
  decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第八十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db3c70e51283_81 := reached 20230101
theorem rule_db3c70e51283_81 (d : Nat) (h : check_db3c70e51283_81 d) (later : Nat) (le : d ≤ later) :
    check_db3c70e51283_81 later := reached_later h le
example : ¬ check_db3c70e51283_81 20221231 ∧ check_db3c70e51283_81 20230101 := by
  unfold check_db3c70e51283_81 reached
  decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第五十一条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2076f8be197a_51 := reached 20141001
theorem rule_2076f8be197a_51 (d : Nat) (h : check_2076f8be197a_51 d) (later : Nat) (le : d ≤ later) :
    check_2076f8be197a_51 later := reached_later h le
example : ¬ check_2076f8be197a_51 20140930 ∧ check_2076f8be197a_51 20141001 := by
  unfold check_2076f8be197a_51 reached
  decide

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第四十一条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92bb65534183_41 := reached 20001001
theorem rule_92bb65534183_41 (d : Nat) (h : check_92bb65534183_41 d) (later : Nat) (le : d ≤ later) :
    check_92bb65534183_41 later := reached_later h le
example : ¬ check_92bb65534183_41 20000930 ∧ check_92bb65534183_41 20001001 := by
  unfold check_92bb65534183_41 reached
  decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第五十六条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc537830a43c_56 := reached 20150301
theorem rule_cc537830a43c_56 (d : Nat) (h : check_cc537830a43c_56 d) (later : Nat) (le : d ≤ later) :
    check_cc537830a43c_56 later := reached_later h le
example : ¬ check_cc537830a43c_56 20150228 ∧ check_cc537830a43c_56 20150301 := by
  unfold check_cc537830a43c_56 reached
  decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第六十三条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f99aa438d81a_63 := reached 20141101
theorem rule_f99aa438d81a_63 (d : Nat) (h : check_f99aa438d81a_63 d) (later : Nat) (le : d ≤ later) :
    check_f99aa438d81a_63 later := reached_later h le
example : ¬ check_f99aa438d81a_63 20141031 ∧ check_f99aa438d81a_63 20141101 := by
  unfold check_f99aa438d81a_63 reached
  decide

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第五十四条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d9c7892e2ec_54 := reached 20230701
theorem rule_3d9c7892e2ec_54 (d : Nat) (h : check_3d9c7892e2ec_54 d) (later : Nat) (le : d ≤ later) :
    check_3d9c7892e2ec_54 later := reached_later h le
example : ¬ check_3d9c7892e2ec_54 20230630 ∧ check_3d9c7892e2ec_54 20230701 := by
  unfold check_3d9c7892e2ec_54 reached
  decide

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第五十条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f95ac4c9517_50 := reached 20240301
theorem rule_2f95ac4c9517_50 (d : Nat) (h : check_2f95ac4c9517_50 d) (later : Nat) (le : d ≤ later) :
    check_2f95ac4c9517_50 later := reached_later h le
example : ¬ check_2f95ac4c9517_50 20240229 ∧ check_2f95ac4c9517_50 20240301 := by
  unfold check_2f95ac4c9517_50 reached
  decide

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第十七条（节选）　本条例自1990年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c35b945643f9_17 := reached 19900701
theorem rule_c35b945643f9_17 (d : Nat) (h : check_c35b945643f9_17 d) (later : Nat) (le : d ≤ later) :
    check_c35b945643f9_17 later := reached_later h le
example : ¬ check_c35b945643f9_17 19900630 ∧ check_c35b945643f9_17 19900701 := by
  unfold check_c35b945643f9_17 reached
  decide

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第三十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b411474446e1_38 := reached 20220101
theorem rule_b411474446e1_38 (d : Nat) (h : check_b411474446e1_38 d) (later : Nat) (le : d ≤ later) :
    check_b411474446e1_38 later := reached_later h le
example : ¬ check_b411474446e1_38 20211231 ∧ check_b411474446e1_38 20220101 := by
  unfold check_b411474446e1_38 reached
  decide

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第五十二条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7b78ac9e847_52 := reached 20250101
theorem rule_d7b78ac9e847_52 (d : Nat) (h : check_d7b78ac9e847_52 d) (later : Nat) (le : d ≤ later) :
    check_d7b78ac9e847_52 later := reached_later h le
example : ¬ check_d7b78ac9e847_52 20241231 ∧ check_d7b78ac9e847_52 20250101 := by
  unfold check_d7b78ac9e847_52 reached
  decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第五十二条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1084ab218d70_52 := reached 20160501
theorem rule_1084ab218d70_52 (d : Nat) (h : check_1084ab218d70_52 d) (later : Nat) (le : d ≤ later) :
    check_1084ab218d70_52 later := reached_later h le
example : ¬ check_1084ab218d70_52 20160430 ∧ check_1084ab218d70_52 20160501 := by
  unfold check_1084ab218d70_52 reached
  decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第六十条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e81b1a594a42_60 := reached 19991001
theorem rule_e81b1a594a42_60 (d : Nat) (h : check_e81b1a594a42_60 d) (later : Nat) (le : d ≤ later) :
    check_e81b1a594a42_60 later := reached_later h le
example : ¬ check_e81b1a594a42_60 19990930 ∧ check_e81b1a594a42_60 19991001 := by
  unfold check_e81b1a594a42_60 reached
  decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca370df2a79b_49 := reached 20110101
theorem rule_ca370df2a79b_49 (d : Nat) (h : check_ca370df2a79b_49 d) (later : Nat) (le : d ≤ later) :
    check_ca370df2a79b_49 later := reached_later h le
example : ¬ check_ca370df2a79b_49 20101231 ∧ check_ca370df2a79b_49 20110101 := by
  unfold check_ca370df2a79b_49 reached
  decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第六十条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c27d52a2c860_60 := reached 20070301
theorem rule_c27d52a2c860_60 (d : Nat) (h : check_c27d52a2c860_60 d) (later : Nat) (le : d ≤ later) :
    check_c27d52a2c860_60 later := reached_later h le
example : ¬ check_c27d52a2c860_60 20070228 ∧ check_c27d52a2c860_60 20070301 := by
  unfold check_c27d52a2c860_60 reached
  decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第三十五条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea62e8493e30_35 := reached 20061201
theorem rule_ea62e8493e30_35 (d : Nat) (h : check_ea62e8493e30_35 d) (later : Nat) (le : d ≤ later) :
    check_ea62e8493e30_35 later := reached_later h le
example : ¬ check_ea62e8493e30_35 20061130 ∧ check_ea62e8493e30_35 20061201 := by
  unfold check_ea62e8493e30_35 reached
  decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第二十三条（节选）　本条例自2000年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a218555e218d_23 := reached 20000401
theorem rule_a218555e218d_23 (d : Nat) (h : check_a218555e218d_23 d) (later : Nat) (le : d ≤ later) :
    check_a218555e218d_23 later := reached_later h le
example : ¬ check_a218555e218d_23 20000331 ∧ check_a218555e218d_23 20000401 := by
  unfold check_a218555e218d_23 reached
  decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第五十条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bc26374fed5_50 := reached 20140101
theorem rule_1bc26374fed5_50 (d : Nat) (h : check_1bc26374fed5_50 d) (later : Nat) (le : d ≤ later) :
    check_1bc26374fed5_50 later := reached_later h le
example : ¬ check_1bc26374fed5_50 20131231 ∧ check_1bc26374fed5_50 20140101 := by
  unfold check_1bc26374fed5_50 reached
  decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第三十一条（节选）　本规定自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da4b94333363_31 := reached 20131001
theorem rule_da4b94333363_31 (d : Nat) (h : check_da4b94333363_31 d) (later : Nat) (le : d ≤ later) :
    check_da4b94333363_31 later := reached_later h le
example : ¬ check_da4b94333363_31 20130930 ∧ check_da4b94333363_31 20131001 := by
  unfold check_da4b94333363_31 reached
  decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第八十四条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5b278273081_84 := reached 20120701
theorem rule_d5b278273081_84 (d : Nat) (h : check_d5b278273081_84 d) (later : Nat) (le : d ≤ later) :
    check_d5b278273081_84 later := reached_later h le
example : ¬ check_d5b278273081_84 20120630 ∧ check_d5b278273081_84 20120701 := by
  unfold check_d5b278273081_84 reached
  decide

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十九条（节选）　本条例自1988年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d16b582efcd8_19 := reached 19880901
theorem rule_d16b582efcd8_19 (d : Nat) (h : check_d16b582efcd8_19 d) (later : Nat) (le : d ≤ later) :
    check_d16b582efcd8_19 later := reached_later h le
example : ¬ check_d16b582efcd8_19 19880831 ∧ check_d16b582efcd8_19 19880901 := by
  unfold check_d16b582efcd8_19 reached
  decide

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第二十三条（节选）　本条例自1998年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8361e885f9b8_23 := reached 19980401
theorem rule_8361e885f9b8_23 (d : Nat) (h : check_8361e885f9b8_23 d) (later : Nat) (le : d ≤ later) :
    check_8361e885f9b8_23 later := reached_later h le
example : ¬ check_8361e885f9b8_23 19980331 ∧ check_8361e885f9b8_23 19980401 := by
  unfold check_8361e885f9b8_23 reached
  decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十八条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c5f1e60fb23_38 := reached 20141001
theorem rule_3c5f1e60fb23_38 (d : Nat) (h : check_3c5f1e60fb23_38 d) (later : Nat) (le : d ≤ later) :
    check_3c5f1e60fb23_38 later := reached_later h le
example : ¬ check_3c5f1e60fb23_38 20140930 ∧ check_3c5f1e60fb23_38 20141001 := by
  unfold check_3c5f1e60fb23_38 reached
  decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十七条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b368bf21137f_47 := reached 20110101
theorem rule_b368bf21137f_47 (d : Nat) (h : check_b368bf21137f_47 d) (later : Nat) (le : d ≤ later) :
    check_b368bf21137f_47 later := reached_later h le
example : ¬ check_b368bf21137f_47 20101231 ∧ check_b368bf21137f_47 20110101 := by
  unfold check_b368bf21137f_47 reached
  decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第四十八条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27d97e437ab1_48 := reached 20070601
theorem rule_27d97e437ab1_48 (d : Nat) (h : check_27d97e437ab1_48 d) (later : Nat) (le : d ≤ later) :
    check_27d97e437ab1_48 later := reached_later h le
example : ¬ check_27d97e437ab1_48 20070531 ∧ check_27d97e437ab1_48 20070601 := by
  unfold check_27d97e437ab1_48 reached
  decide

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第四十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_010f64d20836_44 := reached 20170301
theorem rule_010f64d20836_44 (d : Nat) (h : check_010f64d20836_44 d) (later : Nat) (le : d ≤ later) :
    check_010f64d20836_44 later := reached_later h le
example : ¬ check_010f64d20836_44 20170228 ∧ check_010f64d20836_44 20170301 := by
  unfold check_010f64d20836_44 reached
  decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第六十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e3d94522811_60 := reached 20120101
theorem rule_5e3d94522811_60 (d : Nat) (h : check_5e3d94522811_60 d) (later : Nat) (le : d ≤ later) :
    check_5e3d94522811_60 later := reached_later h le
example : ¬ check_5e3d94522811_60 20111231 ∧ check_5e3d94522811_60 20120101 := by
  unfold check_5e3d94522811_60 reached
  decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第二十八条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8f2963ffbec_28 := reached 20170501
theorem rule_e8f2963ffbec_28 (d : Nat) (h : check_e8f2963ffbec_28 d) (later : Nat) (le : d ≤ later) :
    check_e8f2963ffbec_28 later := reached_later h le
example : ¬ check_e8f2963ffbec_28 20170430 ∧ check_e8f2963ffbec_28 20170501 := by
  unfold check_e8f2963ffbec_28 reached
  decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第四十二条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_438db5583ffe_42 := reached 20120101
theorem rule_438db5583ffe_42 (d : Nat) (h : check_438db5583ffe_42 d) (later : Nat) (le : d ≤ later) :
    check_438db5583ffe_42 later := reached_later h le
example : ¬ check_438db5583ffe_42 20111231 ∧ check_438db5583ffe_42 20120101 := by
  unfold check_438db5583ffe_42 reached
  decide

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第三十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1eb9bd6134b5_31 := reached 20100101
theorem rule_1eb9bd6134b5_31 (d : Nat) (h : check_1eb9bd6134b5_31 d) (later : Nat) (le : d ≤ later) :
    check_1eb9bd6134b5_31 later := reached_later h le
example : ¬ check_1eb9bd6134b5_31 20091231 ∧ check_1eb9bd6134b5_31 20100101 := by
  unfold check_1eb9bd6134b5_31 reached
  decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第五十条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4dca232a2ed6_50 := reached 20140301
theorem rule_4dca232a2ed6_50 (d : Nat) (h : check_4dca232a2ed6_50 d) (later : Nat) (le : d ≤ later) :
    check_4dca232a2ed6_50 later := reached_later h le
example : ¬ check_4dca232a2ed6_50 20140228 ∧ check_4dca232a2ed6_50 20140301 := by
  unfold check_4dca232a2ed6_50 reached
  decide

end LocalLaw.Supplement
