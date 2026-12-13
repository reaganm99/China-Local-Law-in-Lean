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

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c878bac02b72_21 (published day : Nat) := reached published day
theorem rule_c878bac02b72_21 (published d later : Nat) (h : check_c878bac02b72_21 published d) (le : d ≤ later) :
    check_c878bac02b72_21 published later := reached_later h le
example : ¬ check_c878bac02b72_21 20240229 20240228 := by
  unfold check_c878bac02b72_21 reached
  decide
example : check_c878bac02b72_21 20240229 20240229 ∧ check_c878bac02b72_21 20240229 20240301 := by
  unfold check_c878bac02b72_21 reached
  decide

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十五条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_515045575a24_25 := reached 20060101
theorem rule_515045575a24_25 (d : Nat) (h : check_515045575a24_25 d) (later : Nat) (le : d ≤ later) :
    check_515045575a24_25 later := reached_later h le
example : ¬ check_515045575a24_25 20051231 ∧ check_515045575a24_25 20060101 := by
  unfold check_515045575a24_25 reached
  decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第四十八条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80fadcb6927e_48 := reached 20140301
theorem rule_80fadcb6927e_48 (d : Nat) (h : check_80fadcb6927e_48 d) (later : Nat) (le : d ≤ later) :
    check_80fadcb6927e_48 later := reached_later h le
example : ¬ check_80fadcb6927e_48 20140228 ∧ check_80fadcb6927e_48 20140301 := by
  unfold check_80fadcb6927e_48 reached
  decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第五十二条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dffff1f9936f_52 := reached 20060101
theorem rule_dffff1f9936f_52 (d : Nat) (h : check_dffff1f9936f_52 d) (later : Nat) (le : d ≤ later) :
    check_dffff1f9936f_52 later := reached_later h le
example : ¬ check_dffff1f9936f_52 20051231 ∧ check_dffff1f9936f_52 20060101 := by
  unfold check_dffff1f9936f_52 reached
  decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第五十二条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e54f0ca5cc62_52 := reached 20140501
theorem rule_e54f0ca5cc62_52 (d : Nat) (h : check_e54f0ca5cc62_52 d) (later : Nat) (le : d ≤ later) :
    check_e54f0ca5cc62_52 later := reached_later h le
example : ¬ check_e54f0ca5cc62_52 20140430 ∧ check_e54f0ca5cc62_52 20140501 := by
  unfold check_e54f0ca5cc62_52 reached
  decide

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第三十三条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30e8f663053d_33 := reached 20040901
theorem rule_30e8f663053d_33 (d : Nat) (h : check_30e8f663053d_33 d) (later : Nat) (le : d ≤ later) :
    check_30e8f663053d_33 later := reached_later h le
example : ¬ check_30e8f663053d_33 20040831 ∧ check_30e8f663053d_33 20040901 := by
  unfold check_30e8f663053d_33 reached
  decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第六十三条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_817154cf3755_63 := reached 20130501
theorem rule_817154cf3755_63 (d : Nat) (h : check_817154cf3755_63 d) (later : Nat) (le : d ≤ later) :
    check_817154cf3755_63 later := reached_later h le
example : ¬ check_817154cf3755_63 20130430 ∧ check_817154cf3755_63 20130501 := by
  unfold check_817154cf3755_63 reached
  decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8c0ebd8656b_40 (published day : Nat) := reached published day
theorem rule_f8c0ebd8656b_40 (published d later : Nat) (h : check_f8c0ebd8656b_40 published d) (le : d ≤ later) :
    check_f8c0ebd8656b_40 published later := reached_later h le
example : ¬ check_f8c0ebd8656b_40 20240229 20240228 := by
  unfold check_f8c0ebd8656b_40 reached
  decide
example : check_f8c0ebd8656b_40 20240229 20240229 ∧ check_f8c0ebd8656b_40 20240229 20240301 := by
  unfold check_f8c0ebd8656b_40 reached
  decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第四十五条（节选）　本条例自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a731c7e7d414_45 := reached 20151101
theorem rule_a731c7e7d414_45 (d : Nat) (h : check_a731c7e7d414_45 d) (later : Nat) (le : d ≤ later) :
    check_a731c7e7d414_45 later := reached_later h le
example : ¬ check_a731c7e7d414_45 20151031 ∧ check_a731c7e7d414_45 20151101 := by
  unfold check_a731c7e7d414_45 reached
  decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第五十五条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f480ea87c881_55 := reached 20230501
theorem rule_f480ea87c881_55 (d : Nat) (h : check_f480ea87c881_55 d) (later : Nat) (le : d ≤ later) :
    check_f480ea87c881_55 later := reached_later h le
example : ¬ check_f480ea87c881_55 20230430 ∧ check_f480ea87c881_55 20230501 := by
  unfold check_f480ea87c881_55 reached
  decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十六条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_054605e2efb7_46 := reached 20220801
theorem rule_054605e2efb7_46 (d : Nat) (h : check_054605e2efb7_46 d) (later : Nat) (le : d ≤ later) :
    check_054605e2efb7_46 later := reached_later h le
example : ¬ check_054605e2efb7_46 20220731 ∧ check_054605e2efb7_46 20220801 := by
  unfold check_054605e2efb7_46 reached
  decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四十五条（节选）　本规定自2003年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05bb26118c4f_45 := reached 20030801
theorem rule_05bb26118c4f_45 (d : Nat) (h : check_05bb26118c4f_45 d) (later : Nat) (le : d ≤ later) :
    check_05bb26118c4f_45 later := reached_later h le
example : ¬ check_05bb26118c4f_45 20030731 ∧ check_05bb26118c4f_45 20030801 := by
  unfold check_05bb26118c4f_45 reached
  decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第五十四条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e1d1f706004_54 := reached 20111001
theorem rule_6e1d1f706004_54 (d : Nat) (h : check_6e1d1f706004_54 d) (later : Nat) (le : d ≤ later) :
    check_6e1d1f706004_54 later := reached_later h le
example : ¬ check_6e1d1f706004_54 20110930 ∧ check_6e1d1f706004_54 20111001 := by
  unfold check_6e1d1f706004_54 reached
  decide

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第六十条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7fbb9fe4361_60 := reached 20180801
theorem rule_b7fbb9fe4361_60 (d : Nat) (h : check_b7fbb9fe4361_60 d) (later : Nat) (le : d ≤ later) :
    check_b7fbb9fe4361_60 later := reached_later h le
example : ¬ check_b7fbb9fe4361_60 20180731 ∧ check_b7fbb9fe4361_60 20180801 := by
  unfold check_b7fbb9fe4361_60 reached
  decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第四十五条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b4dd39acc1e_45 := reached 20111001
theorem rule_1b4dd39acc1e_45 (d : Nat) (h : check_1b4dd39acc1e_45 d) (later : Nat) (le : d ≤ later) :
    check_1b4dd39acc1e_45 later := reached_later h le
example : ¬ check_1b4dd39acc1e_45 20110930 ∧ check_1b4dd39acc1e_45 20111001 := by
  unfold check_1b4dd39acc1e_45 reached
  decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第二十五条（节选）　本规定自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c25d030c634_25 := reached 20220601
theorem rule_0c25d030c634_25 (d : Nat) (h : check_0c25d030c634_25 d) (later : Nat) (le : d ≤ later) :
    check_0c25d030c634_25 later := reached_later h le
example : ¬ check_0c25d030c634_25 20220531 ∧ check_0c25d030c634_25 20220601 := by
  unfold check_0c25d030c634_25 reached
  decide

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十六条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51c721a75d5f_36 := reached 20170501
theorem rule_51c721a75d5f_36 (d : Nat) (h : check_51c721a75d5f_36 d) (later : Nat) (le : d ≤ later) :
    check_51c721a75d5f_36 later := reached_later h le
example : ¬ check_51c721a75d5f_36 20170430 ∧ check_51c721a75d5f_36 20170501 := by
  unfold check_51c721a75d5f_36 reached
  decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第五十六条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6414920be96c_56 := reached 20120201
theorem rule_6414920be96c_56 (d : Nat) (h : check_6414920be96c_56 d) (later : Nat) (le : d ≤ later) :
    check_6414920be96c_56 later := reached_later h le
example : ¬ check_6414920be96c_56 20120131 ∧ check_6414920be96c_56 20120201 := by
  unfold check_6414920be96c_56 reached
  decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第五十五条（节选）　本条例自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_818fff0eb814_55 := reached 20101101
theorem rule_818fff0eb814_55 (d : Nat) (h : check_818fff0eb814_55 d) (later : Nat) (le : d ≤ later) :
    check_818fff0eb814_55 later := reached_later h le
example : ¬ check_818fff0eb814_55 20101031 ∧ check_818fff0eb814_55 20101101 := by
  unfold check_818fff0eb814_55 reached
  decide

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce621314ae84_39 (published day : Nat) := reached published day
theorem rule_ce621314ae84_39 (published d later : Nat) (h : check_ce621314ae84_39 published d) (le : d ≤ later) :
    check_ce621314ae84_39 published later := reached_later h le
example : ¬ check_ce621314ae84_39 20240229 20240228 := by
  unfold check_ce621314ae84_39 reached
  decide
example : check_ce621314ae84_39 20240229 20240229 ∧ check_ce621314ae84_39 20240229 20240301 := by
  unfold check_ce621314ae84_39 reached
  decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十九条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19a52761a995_29 := reached 20070301
theorem rule_19a52761a995_29 (d : Nat) (h : check_19a52761a995_29 d) (later : Nat) (le : d ≤ later) :
    check_19a52761a995_29 later := reached_later h le
example : ¬ check_19a52761a995_29 20070228 ∧ check_19a52761a995_29 20070301 := by
  unfold check_19a52761a995_29 reached
  decide

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第二十三条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b19ab68d1b0c_23 := reached 20070101
theorem rule_b19ab68d1b0c_23 (d : Nat) (h : check_b19ab68d1b0c_23 d) (later : Nat) (le : d ≤ later) :
    check_b19ab68d1b0c_23 later := reached_later h le
example : ¬ check_b19ab68d1b0c_23 20061231 ∧ check_b19ab68d1b0c_23 20070101 := by
  unfold check_b19ab68d1b0c_23 reached
  decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四十五条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7856c8760e3_45 := reached 20070701
theorem rule_e7856c8760e3_45 (d : Nat) (h : check_e7856c8760e3_45 d) (later : Nat) (le : d ≤ later) :
    check_e7856c8760e3_45 later := reached_later h le
example : ¬ check_e7856c8760e3_45 20070630 ∧ check_e7856c8760e3_45 20070701 := by
  unfold check_e7856c8760e3_45 reached
  decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四十九条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8afb9d0ad596_49 := reached 20051201
theorem rule_8afb9d0ad596_49 (d : Nat) (h : check_8afb9d0ad596_49 d) (later : Nat) (le : d ≤ later) :
    check_8afb9d0ad596_49 later := reached_later h le
example : ¬ check_8afb9d0ad596_49 20051130 ∧ check_8afb9d0ad596_49 20051201 := by
  unfold check_8afb9d0ad596_49 reached
  decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第五十二条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9068ab1e158f_52 := reached 20101201
theorem rule_9068ab1e158f_52 (d : Nat) (h : check_9068ab1e158f_52 d) (later : Nat) (le : d ≤ later) :
    check_9068ab1e158f_52 later := reached_later h le
example : ¬ check_9068ab1e158f_52 20101130 ∧ check_9068ab1e158f_52 20101201 := by
  unfold check_9068ab1e158f_52 reached
  decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第三十四条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba0a3112b7a6_34 := reached 20140501
theorem rule_ba0a3112b7a6_34 (d : Nat) (h : check_ba0a3112b7a6_34 d) (later : Nat) (le : d ≤ later) :
    check_ba0a3112b7a6_34 later := reached_later h le
example : ¬ check_ba0a3112b7a6_34 20140430 ∧ check_ba0a3112b7a6_34 20140501 := by
  unfold check_ba0a3112b7a6_34 reached
  decide

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十七条（节选）　本条例自2004年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1798c800d825_27 := reached 20040305
theorem rule_1798c800d825_27 (d : Nat) (h : check_1798c800d825_27 d) (later : Nat) (le : d ≤ later) :
    check_1798c800d825_27 later := reached_later h le
example : ¬ check_1798c800d825_27 20040304 ∧ check_1798c800d825_27 20040305 := by
  unfold check_1798c800d825_27 reached
  decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第四十五条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f55caa1537d5_45 := reached 20250701
theorem rule_f55caa1537d5_45 (d : Nat) (h : check_f55caa1537d5_45 d) (later : Nat) (le : d ≤ later) :
    check_f55caa1537d5_45 later := reached_later h le
example : ¬ check_f55caa1537d5_45 20250630 ∧ check_f55caa1537d5_45 20250701 := by
  unfold check_f55caa1537d5_45 reached
  decide

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第四十八条（节选）　本条例自2024年6月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb661f87f076_48 := reached 20240601
theorem rule_eb661f87f076_48 (d : Nat) (h : check_eb661f87f076_48 d) (later : Nat) (le : d ≤ later) :
    check_eb661f87f076_48 later := reached_later h le
example : ¬ check_eb661f87f076_48 20240531 ∧ check_eb661f87f076_48 20240601 := by
  unfold check_eb661f87f076_48 reached
  decide

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第四十五条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f77528500ac_45 := reached 20160301
theorem rule_6f77528500ac_45 (d : Nat) (h : check_6f77528500ac_45 d) (later : Nat) (le : d ≤ later) :
    check_6f77528500ac_45 later := reached_later h le
example : ¬ check_6f77528500ac_45 20160229 ∧ check_6f77528500ac_45 20160301 := by
  unfold check_6f77528500ac_45 reached
  decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第二十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a32a112b6f94_27 (published day : Nat) := reached published day
theorem rule_a32a112b6f94_27 (published d later : Nat) (h : check_a32a112b6f94_27 published d) (le : d ≤ later) :
    check_a32a112b6f94_27 published later := reached_later h le
example : ¬ check_a32a112b6f94_27 20240229 20240228 := by
  unfold check_a32a112b6f94_27 reached
  decide
example : check_a32a112b6f94_27 20240229 20240229 ∧ check_a32a112b6f94_27 20240229 20240301 := by
  unfold check_a32a112b6f94_27 reached
  decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03816d55ea45_68 := reached 20170101
theorem rule_03816d55ea45_68 (d : Nat) (h : check_03816d55ea45_68 d) (later : Nat) (le : d ≤ later) :
    check_03816d55ea45_68 later := reached_later h le
example : ¬ check_03816d55ea45_68 20161231 ∧ check_03816d55ea45_68 20170101 := by
  unfold check_03816d55ea45_68 reached
  decide

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第五十一条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7d7a0ce10e0_51 := reached 20151201
theorem rule_f7d7a0ce10e0_51 (d : Nat) (h : check_f7d7a0ce10e0_51 d) (later : Nat) (le : d ≤ later) :
    check_f7d7a0ce10e0_51 later := reached_later h le
example : ¬ check_f7d7a0ce10e0_51 20151130 ∧ check_f7d7a0ce10e0_51 20151201 := by
  unfold check_f7d7a0ce10e0_51 reached
  decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第三十六条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd259e612740_36 := reached 20070101
theorem rule_fd259e612740_36 (d : Nat) (h : check_fd259e612740_36 d) (later : Nat) (le : d ≤ later) :
    check_fd259e612740_36 later := reached_later h le
example : ¬ check_fd259e612740_36 20061231 ∧ check_fd259e612740_36 20070101 := by
  unfold check_fd259e612740_36 reached
  decide

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二十五条（节选）　本条例自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36b6f5904303_25 := reached 20080501
theorem rule_36b6f5904303_25 (d : Nat) (h : check_36b6f5904303_25 d) (later : Nat) (le : d ≤ later) :
    check_36b6f5904303_25 later := reached_later h le
example : ¬ check_36b6f5904303_25 20080430 ∧ check_36b6f5904303_25 20080501 := by
  unfold check_36b6f5904303_25 reached
  decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第四十三条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_847d4b1e5572_43 := reached 20150401
theorem rule_847d4b1e5572_43 (d : Nat) (h : check_847d4b1e5572_43 d) (later : Nat) (le : d ≤ later) :
    check_847d4b1e5572_43 later := reached_later h le
example : ¬ check_847d4b1e5572_43 20150331 ∧ check_847d4b1e5572_43 20150401 := by
  unfold check_847d4b1e5572_43 reached
  decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第四十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5fc6d525c75_44 := reached 20260101
theorem rule_c5fc6d525c75_44 (d : Nat) (h : check_c5fc6d525c75_44 d) (later : Nat) (le : d ≤ later) :
    check_c5fc6d525c75_44 later := reached_later h le
example : ¬ check_c5fc6d525c75_44 20251231 ∧ check_c5fc6d525c75_44 20260101 := by
  unfold check_c5fc6d525c75_44 reached
  decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第四十一条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71edcb100373_41 := reached 20261101
theorem rule_71edcb100373_41 (d : Nat) (h : check_71edcb100373_41 d) (later : Nat) (le : d ≤ later) :
    check_71edcb100373_41 later := reached_later h le
example : ¬ check_71edcb100373_41 20261031 ∧ check_71edcb100373_41 20261101 := by
  unfold check_71edcb100373_41 reached
  decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第四十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8f27f9cc890_42 := reached 20170301
theorem rule_d8f27f9cc890_42 (d : Nat) (h : check_d8f27f9cc890_42 d) (later : Nat) (le : d ≤ later) :
    check_d8f27f9cc890_42 later := reached_later h le
example : ¬ check_d8f27f9cc890_42 20170228 ∧ check_d8f27f9cc890_42 20170301 := by
  unfold check_d8f27f9cc890_42 reached
  decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第三十条（节选）　本规定自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2bfdacd0b66_30 := reached 20180701
theorem rule_d2bfdacd0b66_30 (d : Nat) (h : check_d2bfdacd0b66_30 d) (later : Nat) (le : d ≤ later) :
    check_d2bfdacd0b66_30 later := reached_later h le
example : ¬ check_d2bfdacd0b66_30 20180630 ∧ check_d2bfdacd0b66_30 20180701 := by
  unfold check_d2bfdacd0b66_30 reached
  decide

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第四十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1529ebaba4b_42 := reached 20220101
theorem rule_a1529ebaba4b_42 (d : Nat) (h : check_a1529ebaba4b_42 d) (later : Nat) (le : d ≤ later) :
    check_a1529ebaba4b_42 later := reached_later h le
example : ¬ check_a1529ebaba4b_42 20211231 ∧ check_a1529ebaba4b_42 20220101 := by
  unfold check_a1529ebaba4b_42 reached
  decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第三十二条（节选）　本条例自2003年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7f66d2f8b24_32 := reached 20030801
theorem rule_e7f66d2f8b24_32 (d : Nat) (h : check_e7f66d2f8b24_32 d) (later : Nat) (le : d ≤ later) :
    check_e7f66d2f8b24_32 later := reached_later h le
example : ¬ check_e7f66d2f8b24_32 20030731 ∧ check_e7f66d2f8b24_32 20030801 := by
  unfold check_e7f66d2f8b24_32 reached
  decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第九十一条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b7f3803d975_91 := reached 20220301
theorem rule_2b7f3803d975_91 (d : Nat) (h : check_2b7f3803d975_91 d) (later : Nat) (le : d ≤ later) :
    check_2b7f3803d975_91 later := reached_later h le
example : ¬ check_2b7f3803d975_91 20220228 ∧ check_2b7f3803d975_91 20220301 := by
  unfold check_2b7f3803d975_91 reached
  decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第三十三条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c3f403e91cb_33 := reached 20100401
theorem rule_3c3f403e91cb_33 (d : Nat) (h : check_3c3f403e91cb_33 d) (later : Nat) (le : d ≤ later) :
    check_3c3f403e91cb_33 later := reached_later h le
example : ¬ check_3c3f403e91cb_33 20100331 ∧ check_3c3f403e91cb_33 20100401 := by
  unfold check_3c3f403e91cb_33 reached
  decide

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第九十二条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0b4232fc984_92 := reached 20251001
theorem rule_f0b4232fc984_92 (d : Nat) (h : check_f0b4232fc984_92 d) (later : Nat) (le : d ≤ later) :
    check_f0b4232fc984_92 later := reached_later h le
example : ¬ check_f0b4232fc984_92 20250930 ∧ check_f0b4232fc984_92 20251001 := by
  unfold check_f0b4232fc984_92 reached
  decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第六十七条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29d522835563_67 := reached 20151201
theorem rule_29d522835563_67 (d : Nat) (h : check_29d522835563_67 d) (later : Nat) (le : d ≤ later) :
    check_29d522835563_67 later := reached_later h le
example : ¬ check_29d522835563_67 20151130 ∧ check_29d522835563_67 20151201 := by
  unfold check_29d522835563_67 reached
  decide

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第二十条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12a0eb08ee46_20 := reached 20040801
theorem rule_12a0eb08ee46_20 (d : Nat) (h : check_12a0eb08ee46_20 d) (later : Nat) (le : d ≤ later) :
    check_12a0eb08ee46_20 later := reached_later h le
example : ¬ check_12a0eb08ee46_20 20040731 ∧ check_12a0eb08ee46_20 20040801 := by
  unfold check_12a0eb08ee46_20 reached
  decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第四十五条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_def53be66664_45 := reached 20200501
theorem rule_def53be66664_45 (d : Nat) (h : check_def53be66664_45 d) (later : Nat) (le : d ≤ later) :
    check_def53be66664_45 later := reached_later h le
example : ¬ check_def53be66664_45 20200430 ∧ check_def53be66664_45 20200501 := by
  unfold check_def53be66664_45 reached
  decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十八条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c87d3256e78_38 := reached 20220701
theorem rule_0c87d3256e78_38 (d : Nat) (h : check_0c87d3256e78_38 d) (later : Nat) (le : d ≤ later) :
    check_0c87d3256e78_38 later := reached_later h le
example : ¬ check_0c87d3256e78_38 20220630 ∧ check_0c87d3256e78_38 20220701 := by
  unfold check_0c87d3256e78_38 reached
  decide

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十七条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_beb278225c00_37 := reached 20150501
theorem rule_beb278225c00_37 (d : Nat) (h : check_beb278225c00_37 d) (later : Nat) (le : d ≤ later) :
    check_beb278225c00_37 later := reached_later h le
example : ¬ check_beb278225c00_37 20150430 ∧ check_beb278225c00_37 20150501 := by
  unfold check_beb278225c00_37 reached
  decide

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第四十条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36a13ff6c870_40 := reached 20120301
theorem rule_36a13ff6c870_40 (d : Nat) (h : check_36a13ff6c870_40 d) (later : Nat) (le : d ≤ later) :
    check_36a13ff6c870_40 later := reached_later h le
example : ¬ check_36a13ff6c870_40 20120229 ∧ check_36a13ff6c870_40 20120301 := by
  unfold check_36a13ff6c870_40 reached
  decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十八条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a09125f22fb_68 := reached 20160501
theorem rule_5a09125f22fb_68 (d : Nat) (h : check_5a09125f22fb_68 d) (later : Nat) (le : d ≤ later) :
    check_5a09125f22fb_68 later := reached_later h le
example : ¬ check_5a09125f22fb_68 20160430 ∧ check_5a09125f22fb_68 20160501 := by
  unfold check_5a09125f22fb_68 reached
  decide

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第四十条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85b8c9d86de7_40 := reached 20160201
theorem rule_85b8c9d86de7_40 (d : Nat) (h : check_85b8c9d86de7_40 d) (later : Nat) (le : d ≤ later) :
    check_85b8c9d86de7_40 later := reached_later h le
example : ¬ check_85b8c9d86de7_40 20160131 ∧ check_85b8c9d86de7_40 20160201 := by
  unfold check_85b8c9d86de7_40 reached
  decide

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十七条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75bf4d77c42c_47 := reached 20161201
theorem rule_75bf4d77c42c_47 (d : Nat) (h : check_75bf4d77c42c_47 d) (later : Nat) (le : d ≤ later) :
    check_75bf4d77c42c_47 later := reached_later h le
example : ¬ check_75bf4d77c42c_47 20161130 ∧ check_75bf4d77c42c_47 20161201 := by
  unfold check_75bf4d77c42c_47 reached
  decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第四十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fa10459c64f_40 := reached 20160101
theorem rule_1fa10459c64f_40 (d : Nat) (h : check_1fa10459c64f_40 d) (later : Nat) (le : d ≤ later) :
    check_1fa10459c64f_40 later := reached_later h le
example : ¬ check_1fa10459c64f_40 20151231 ∧ check_1fa10459c64f_40 20160101 := by
  unfold check_1fa10459c64f_40 reached
  decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e397102dc86f_40 (published day : Nat) := reached published day
theorem rule_e397102dc86f_40 (published d later : Nat) (h : check_e397102dc86f_40 published d) (le : d ≤ later) :
    check_e397102dc86f_40 published later := reached_later h le
example : ¬ check_e397102dc86f_40 20240229 20240228 := by
  unfold check_e397102dc86f_40 reached
  decide
example : check_e397102dc86f_40 20240229 20240229 ∧ check_e397102dc86f_40 20240229 20240301 := by
  unfold check_e397102dc86f_40 reached
  decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_175d35d3724c_26 (published day : Nat) := reached published day
theorem rule_175d35d3724c_26 (published d later : Nat) (h : check_175d35d3724c_26 published d) (le : d ≤ later) :
    check_175d35d3724c_26 published later := reached_later h le
example : ¬ check_175d35d3724c_26 20240229 20240228 := by
  unfold check_175d35d3724c_26 reached
  decide
example : check_175d35d3724c_26 20240229 20240229 ∧ check_175d35d3724c_26 20240229 20240301 := by
  unfold check_175d35d3724c_26 reached
  decide

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1397956036ca_45 := reached 20170301
theorem rule_1397956036ca_45 (d : Nat) (h : check_1397956036ca_45 d) (later : Nat) (le : d ≤ later) :
    check_1397956036ca_45 later := reached_later h le
example : ¬ check_1397956036ca_45 20170228 ∧ check_1397956036ca_45 20170301 := by
  unfold check_1397956036ca_45 reached
  decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第七十一条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77762c64847f_71 := reached 20160601
theorem rule_77762c64847f_71 (d : Nat) (h : check_77762c64847f_71 d) (later : Nat) (le : d ≤ later) :
    check_77762c64847f_71 later := reached_later h le
example : ¬ check_77762c64847f_71 20160531 ∧ check_77762c64847f_71 20160601 := by
  unfold check_77762c64847f_71 reached
  decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二十四条（节选）　本规定自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f08faaa45063_24 := reached 19960101
theorem rule_f08faaa45063_24 (d : Nat) (h : check_f08faaa45063_24 d) (later : Nat) (le : d ≤ later) :
    check_f08faaa45063_24 later := reached_later h le
example : ¬ check_f08faaa45063_24 19951231 ∧ check_f08faaa45063_24 19960101 := by
  unfold check_f08faaa45063_24 reached
  decide

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第二十二条（节选）　本规定自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e7d1a287ad5_22 := reached 20221201
theorem rule_3e7d1a287ad5_22 (d : Nat) (h : check_3e7d1a287ad5_22 d) (later : Nat) (le : d ≤ later) :
    check_3e7d1a287ad5_22 later := reached_later h le
example : ¬ check_3e7d1a287ad5_22 20221130 ∧ check_3e7d1a287ad5_22 20221201 := by
  unfold check_3e7d1a287ad5_22 reached
  decide

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二十五条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0a9b96423fb_25 := reached 20120101
theorem rule_e0a9b96423fb_25 (d : Nat) (h : check_e0a9b96423fb_25 d) (later : Nat) (le : d ≤ later) :
    check_e0a9b96423fb_25 later := reached_later h le
example : ¬ check_e0a9b96423fb_25 20111231 ∧ check_e0a9b96423fb_25 20120101 := by
  unfold check_e0a9b96423fb_25 reached
  decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十七条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7039608f55f_67 := reached 20040801
theorem rule_c7039608f55f_67 (d : Nat) (h : check_c7039608f55f_67 d) (later : Nat) (le : d ≤ later) :
    check_c7039608f55f_67 later := reached_later h le
example : ¬ check_c7039608f55f_67 20040731 ∧ check_c7039608f55f_67 20040801 := by
  unfold check_c7039608f55f_67 reached
  decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第六十三条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a4ad3f009f2_63 := reached 20220601
theorem rule_4a4ad3f009f2_63 (d : Nat) (h : check_4a4ad3f009f2_63 d) (later : Nat) (le : d ≤ later) :
    check_4a4ad3f009f2_63 later := reached_later h le
example : ¬ check_4a4ad3f009f2_63 20220531 ∧ check_4a4ad3f009f2_63 20220601 := by
  unfold check_4a4ad3f009f2_63 reached
  decide

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十九条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00a0a3d1088b_29 := reached 20230701
theorem rule_00a0a3d1088b_29 (d : Nat) (h : check_00a0a3d1088b_29 d) (later : Nat) (le : d ≤ later) :
    check_00a0a3d1088b_29 later := reached_later h le
example : ¬ check_00a0a3d1088b_29 20230630 ∧ check_00a0a3d1088b_29 20230701 := by
  unfold check_00a0a3d1088b_29 reached
  decide

end LocalLaw.Supplement
