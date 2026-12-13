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

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第五十二条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_507b1c70ffe5_52 := reached 20101201
theorem rule_507b1c70ffe5_52 (d : Nat) (h : check_507b1c70ffe5_52 d) (later : Nat) (le : d ≤ later) :
    check_507b1c70ffe5_52 later := reached_later h le
example : ¬ check_507b1c70ffe5_52 20101130 ∧ check_507b1c70ffe5_52 20101201 := by
  unfold check_507b1c70ffe5_52 reached
  decide

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十九条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ddfa9096da2_29 := reached 20090101
theorem rule_7ddfa9096da2_29 (d : Nat) (h : check_7ddfa9096da2_29 d) (later : Nat) (le : d ≤ later) :
    check_7ddfa9096da2_29 later := reached_later h le
example : ¬ check_7ddfa9096da2_29 20081231 ∧ check_7ddfa9096da2_29 20090101 := by
  unfold check_7ddfa9096da2_29 reached
  decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_771f7932214d_47 (published day : Nat) := reached published day
theorem rule_771f7932214d_47 (published d later : Nat) (h : check_771f7932214d_47 published d) (le : d ≤ later) :
    check_771f7932214d_47 published later := reached_later h le
example : ¬ check_771f7932214d_47 20240229 20240228 := by
  unfold check_771f7932214d_47 reached
  decide
example : check_771f7932214d_47 20240229 20240229 ∧ check_771f7932214d_47 20240229 20240301 := by
  unfold check_771f7932214d_47 reached
  decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_716516e12e56_66 (published day : Nat) := reached published day
theorem rule_716516e12e56_66 (published d later : Nat) (h : check_716516e12e56_66 published d) (le : d ≤ later) :
    check_716516e12e56_66 published later := reached_later h le
example : ¬ check_716516e12e56_66 20240229 20240228 := by
  unfold check_716516e12e56_66 reached
  decide
example : check_716516e12e56_66 20240229 20240229 ∧ check_716516e12e56_66 20240229 20240301 := by
  unfold check_716516e12e56_66 reached
  decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十六条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc12a371715c_46 := reached 20150101
theorem rule_bc12a371715c_46 (d : Nat) (h : check_bc12a371715c_46 d) (later : Nat) (le : d ≤ later) :
    check_bc12a371715c_46 later := reached_later h le
example : ¬ check_bc12a371715c_46 20141231 ∧ check_bc12a371715c_46 20150101 := by
  unfold check_bc12a371715c_46 reached
  decide

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第二十条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0000635c91b0_20 := reached 19981001
theorem rule_0000635c91b0_20 (d : Nat) (h : check_0000635c91b0_20 d) (later : Nat) (le : d ≤ later) :
    check_0000635c91b0_20 later := reached_later h le
example : ¬ check_0000635c91b0_20 19980930 ∧ check_0000635c91b0_20 19981001 := by
  unfold check_0000635c91b0_20 reached
  decide

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第四十五条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9501bf9e19b_45 := reached 20200601
theorem rule_f9501bf9e19b_45 (d : Nat) (h : check_f9501bf9e19b_45 d) (later : Nat) (le : d ≤ later) :
    check_f9501bf9e19b_45 later := reached_later h le
example : ¬ check_f9501bf9e19b_45 20200531 ∧ check_f9501bf9e19b_45 20200601 := by
  unfold check_f9501bf9e19b_45 reached
  decide

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第五十三条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16d08a6506ba_53 := reached 20250701
theorem rule_16d08a6506ba_53 (d : Nat) (h : check_16d08a6506ba_53 d) (later : Nat) (le : d ≤ later) :
    check_16d08a6506ba_53 later := reached_later h le
example : ¬ check_16d08a6506ba_53 20250630 ∧ check_16d08a6506ba_53 20250701 := by
  unfold check_16d08a6506ba_53 reached
  decide

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第五十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f3252d08cc9_52 := reached 20170301
theorem rule_2f3252d08cc9_52 (d : Nat) (h : check_2f3252d08cc9_52 d) (later : Nat) (le : d ≤ later) :
    check_2f3252d08cc9_52 later := reached_later h le
example : ¬ check_2f3252d08cc9_52 20170228 ∧ check_2f3252d08cc9_52 20170301 := by
  unfold check_2f3252d08cc9_52 reached
  decide

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_559d4d0ca74f_35 (published day : Nat) := reached published day
theorem rule_559d4d0ca74f_35 (published d later : Nat) (h : check_559d4d0ca74f_35 published d) (le : d ≤ later) :
    check_559d4d0ca74f_35 published later := reached_later h le
example : ¬ check_559d4d0ca74f_35 20240229 20240228 := by
  unfold check_559d4d0ca74f_35 reached
  decide
example : check_559d4d0ca74f_35 20240229 20240229 ∧ check_559d4d0ca74f_35 20240229 20240301 := by
  unfold check_559d4d0ca74f_35 reached
  decide

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_faca61ffbb45_20 (published day : Nat) := reached published day
theorem rule_faca61ffbb45_20 (published d later : Nat) (h : check_faca61ffbb45_20 published d) (le : d ≤ later) :
    check_faca61ffbb45_20 published later := reached_later h le
example : ¬ check_faca61ffbb45_20 20240229 20240228 := by
  unfold check_faca61ffbb45_20 reached
  decide
example : check_faca61ffbb45_20 20240229 20240229 ∧ check_faca61ffbb45_20 20240229 20240301 := by
  unfold check_faca61ffbb45_20 reached
  decide

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十七条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10d60a1ac5a5_17 := reached 20021001
theorem rule_10d60a1ac5a5_17 (d : Nat) (h : check_10d60a1ac5a5_17 d) (later : Nat) (le : d ≤ later) :
    check_10d60a1ac5a5_17 later := reached_later h le
example : ¬ check_10d60a1ac5a5_17 20020930 ∧ check_10d60a1ac5a5_17 20021001 := by
  unfold check_10d60a1ac5a5_17 reached
  decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第五十八条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98c9515980b5_58 := reached 20090101
theorem rule_98c9515980b5_58 (d : Nat) (h : check_98c9515980b5_58 d) (later : Nat) (le : d ≤ later) :
    check_98c9515980b5_58 later := reached_later h le
example : ¬ check_98c9515980b5_58 20081231 ∧ check_98c9515980b5_58 20090101 := by
  unfold check_98c9515980b5_58 reached
  decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十七条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4180d4cc159d_27 := reached 20060101
theorem rule_4180d4cc159d_27 (d : Nat) (h : check_4180d4cc159d_27 d) (later : Nat) (le : d ≤ later) :
    check_4180d4cc159d_27 later := reached_later h le
example : ¬ check_4180d4cc159d_27 20051231 ∧ check_4180d4cc159d_27 20060101 := by
  unfold check_4180d4cc159d_27 reached
  decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第四十二条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4726bd58a5b3_42 := reached 20160701
theorem rule_4726bd58a5b3_42 (d : Nat) (h : check_4726bd58a5b3_42 d) (later : Nat) (le : d ≤ later) :
    check_4726bd58a5b3_42 later := reached_later h le
example : ¬ check_4726bd58a5b3_42 20160630 ∧ check_4726bd58a5b3_42 20160701 := by
  unfold check_4726bd58a5b3_42 reached
  decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五十七条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65bb8addd3c0_57 := reached 20130501
theorem rule_65bb8addd3c0_57 (d : Nat) (h : check_65bb8addd3c0_57 d) (later : Nat) (le : d ≤ later) :
    check_65bb8addd3c0_57 later := reached_later h le
example : ¬ check_65bb8addd3c0_57 20130430 ∧ check_65bb8addd3c0_57 20130501 := by
  unfold check_65bb8addd3c0_57 reached
  decide

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第三十五条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09e86461a432_35 := reached 20151001
theorem rule_09e86461a432_35 (d : Nat) (h : check_09e86461a432_35 d) (later : Nat) (le : d ≤ later) :
    check_09e86461a432_35 later := reached_later h le
example : ¬ check_09e86461a432_35 20150930 ∧ check_09e86461a432_35 20151001 := by
  unfold check_09e86461a432_35 reached
  decide

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十六条（节选）　本条例自2002年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49e727816ee5_16 := reached 20021001
theorem rule_49e727816ee5_16 (d : Nat) (h : check_49e727816ee5_16 d) (later : Nat) (le : d ≤ later) :
    check_49e727816ee5_16 later := reached_later h le
example : ¬ check_49e727816ee5_16 20020930 ∧ check_49e727816ee5_16 20021001 := by
  unfold check_49e727816ee5_16 reached
  decide

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a81b6e60a31f_23 (published day : Nat) := reached published day
theorem rule_a81b6e60a31f_23 (published d later : Nat) (h : check_a81b6e60a31f_23 published d) (le : d ≤ later) :
    check_a81b6e60a31f_23 published later := reached_later h le
example : ¬ check_a81b6e60a31f_23 20240229 20240228 := by
  unfold check_a81b6e60a31f_23 reached
  decide
example : check_a81b6e60a31f_23 20240229 20240229 ∧ check_a81b6e60a31f_23 20240229 20240301 := by
  unfold check_a81b6e60a31f_23 reached
  decide

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十六条（节选）　本条例自2016年3月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9722add26f57_66 := reached 20160301
theorem rule_9722add26f57_66 (d : Nat) (h : check_9722add26f57_66 d) (later : Nat) (le : d ≤ later) :
    check_9722add26f57_66 later := reached_later h le
example : ¬ check_9722add26f57_66 20160229 ∧ check_9722add26f57_66 20160301 := by
  unfold check_9722add26f57_66 reached
  decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第三十五条（节选）　本条例自2002年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a240eddbb710_35 := reached 20020401
theorem rule_a240eddbb710_35 (d : Nat) (h : check_a240eddbb710_35 d) (later : Nat) (le : d ≤ later) :
    check_a240eddbb710_35 later := reached_later h le
example : ¬ check_a240eddbb710_35 20020331 ∧ check_a240eddbb710_35 20020401 := by
  unfold check_a240eddbb710_35 reached
  decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四十四条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_104061040fa4_44 := reached 19981001
theorem rule_104061040fa4_44 (d : Nat) (h : check_104061040fa4_44 d) (later : Nat) (le : d ≤ later) :
    check_104061040fa4_44 later := reached_later h le
example : ¬ check_104061040fa4_44 19980930 ∧ check_104061040fa4_44 19981001 := by
  unfold check_104061040fa4_44 reached
  decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第五十三条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a1749b365d1_53 := reached 20190301
theorem rule_1a1749b365d1_53 (d : Nat) (h : check_1a1749b365d1_53 d) (later : Nat) (le : d ≤ later) :
    check_1a1749b365d1_53 later := reached_later h le
example : ¬ check_1a1749b365d1_53 20190228 ∧ check_1a1749b365d1_53 20190301 := by
  unfold check_1a1749b365d1_53 reached
  decide

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二十五条（节选）　本条例自1995年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7e614c390f1_25 := reached 19951101
theorem rule_b7e614c390f1_25 (d : Nat) (h : check_b7e614c390f1_25 d) (later : Nat) (le : d ≤ later) :
    check_b7e614c390f1_25 later := reached_later h le
example : ¬ check_b7e614c390f1_25 19951031 ∧ check_b7e614c390f1_25 19951101 := by
  unfold check_b7e614c390f1_25 reached
  decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第三十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de589094c9ee_35 := reached 20080101
theorem rule_de589094c9ee_35 (d : Nat) (h : check_de589094c9ee_35 d) (later : Nat) (le : d ≤ later) :
    check_de589094c9ee_35 later := reached_later h le
example : ¬ check_de589094c9ee_35 20071231 ∧ check_de589094c9ee_35 20080101 := by
  unfold check_de589094c9ee_35 reached
  decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十九条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9ef6a47ad76_119 := reached 20010301
theorem rule_a9ef6a47ad76_119 (d : Nat) (h : check_a9ef6a47ad76_119 d) (later : Nat) (le : d ≤ later) :
    check_a9ef6a47ad76_119 later := reached_later h le
example : ¬ check_a9ef6a47ad76_119 20010228 ∧ check_a9ef6a47ad76_119 20010301 := by
  unfold check_a9ef6a47ad76_119 reached
  decide

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第二十八条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10d10634e36c_28 := reached 20230101
theorem rule_10d10634e36c_28 (d : Nat) (h : check_10d10634e36c_28 d) (later : Nat) (le : d ≤ later) :
    check_10d10634e36c_28 later := reached_later h le
example : ¬ check_10d10634e36c_28 20221231 ∧ check_10d10634e36c_28 20230101 := by
  unfold check_10d10634e36c_28 reached
  decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第五十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f58a6e422c0b_58 := reached 20210101
theorem rule_f58a6e422c0b_58 (d : Nat) (h : check_f58a6e422c0b_58 d) (later : Nat) (le : d ≤ later) :
    check_f58a6e422c0b_58 later := reached_later h le
example : ¬ check_f58a6e422c0b_58 20201231 ∧ check_f58a6e422c0b_58 20210101 := by
  unfold check_f58a6e422c0b_58 reached
  decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第三十一条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dca7ece526e2_31 := reached 20050301
theorem rule_dca7ece526e2_31 (d : Nat) (h : check_dca7ece526e2_31 d) (later : Nat) (le : d ≤ later) :
    check_dca7ece526e2_31 later := reached_later h le
example : ¬ check_dca7ece526e2_31 20050228 ∧ check_dca7ece526e2_31 20050301 := by
  unfold check_dca7ece526e2_31 reached
  decide

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十五条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3b68abb5c63_15 := reached 20050101
theorem rule_f3b68abb5c63_15 (d : Nat) (h : check_f3b68abb5c63_15 d) (later : Nat) (le : d ≤ later) :
    check_f3b68abb5c63_15 later := reached_later h le
example : ¬ check_f3b68abb5c63_15 20041231 ∧ check_f3b68abb5c63_15 20050101 := by
  unfold check_f3b68abb5c63_15 reached
  decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第三十一条（节选）　本条例自1994年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82befb60cb79_31 := reached 19940701
theorem rule_82befb60cb79_31 (d : Nat) (h : check_82befb60cb79_31 d) (later : Nat) (le : d ≤ later) :
    check_82befb60cb79_31 later := reached_later h le
example : ¬ check_82befb60cb79_31 19940630 ∧ check_82befb60cb79_31 19940701 := by
  unfold check_82befb60cb79_31 reached
  decide

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第二十四条（节选）　本条例自2002年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d307a6cf9f1_24 := reached 20020401
theorem rule_7d307a6cf9f1_24 (d : Nat) (h : check_7d307a6cf9f1_24 d) (later : Nat) (le : d ≤ later) :
    check_7d307a6cf9f1_24 later := reached_later h le
example : ¬ check_7d307a6cf9f1_24 20020331 ∧ check_7d307a6cf9f1_24 20020401 := by
  unfold check_7d307a6cf9f1_24 reached
  decide

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2be31e462720_9 (published day : Nat) := reached published day
theorem rule_2be31e462720_9 (published d later : Nat) (h : check_2be31e462720_9 published d) (le : d ≤ later) :
    check_2be31e462720_9 published later := reached_later h le
example : ¬ check_2be31e462720_9 20240229 20240228 := by
  unfold check_2be31e462720_9 reached
  decide
example : check_2be31e462720_9 20240229 20240229 ∧ check_2be31e462720_9 20240229 20240301 := by
  unfold check_2be31e462720_9 reached
  decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第四十五条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a248f14b8e5_45 := reached 20140701
theorem rule_9a248f14b8e5_45 (d : Nat) (h : check_9a248f14b8e5_45 d) (later : Nat) (le : d ≤ later) :
    check_9a248f14b8e5_45 later := reached_later h le
example : ¬ check_9a248f14b8e5_45 20140630 ∧ check_9a248f14b8e5_45 20140701 := by
  unfold check_9a248f14b8e5_45 reached
  decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第五十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_030df7071791_53 := reached 20140101
theorem rule_030df7071791_53 (d : Nat) (h : check_030df7071791_53 d) (later : Nat) (le : d ≤ later) :
    check_030df7071791_53 later := reached_later h le
example : ¬ check_030df7071791_53 20131231 ∧ check_030df7071791_53 20140101 := by
  unfold check_030df7071791_53 reached
  decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第五十条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64a6d65d61f0_50 := reached 20200801
theorem rule_64a6d65d61f0_50 (d : Nat) (h : check_64a6d65d61f0_50 d) (later : Nat) (le : d ≤ later) :
    check_64a6d65d61f0_50 later := reached_later h le
example : ¬ check_64a6d65d61f0_50 20200731 ∧ check_64a6d65d61f0_50 20200801 := by
  unfold check_64a6d65d61f0_50 reached
  decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第六十条（节选）　本办法自2016年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bba3c8420ee_60 := reached 20160801
theorem rule_7bba3c8420ee_60 (d : Nat) (h : check_7bba3c8420ee_60 d) (later : Nat) (le : d ≤ later) :
    check_7bba3c8420ee_60 later := reached_later h le
example : ¬ check_7bba3c8420ee_60 20160731 ∧ check_7bba3c8420ee_60 20160801 := by
  unfold check_7bba3c8420ee_60 reached
  decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_310e80837642_25 (published day : Nat) := reached published day
theorem rule_310e80837642_25 (published d later : Nat) (h : check_310e80837642_25 published d) (le : d ≤ later) :
    check_310e80837642_25 published later := reached_later h le
example : ¬ check_310e80837642_25 20240229 20240228 := by
  unfold check_310e80837642_25 reached
  decide
example : check_310e80837642_25 20240229 20240229 ∧ check_310e80837642_25 20240229 20240301 := by
  unfold check_310e80837642_25 reached
  decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第五十一条（节选）　本办法自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a286ee24b324_51 := reached 20080701
theorem rule_a286ee24b324_51 (d : Nat) (h : check_a286ee24b324_51 d) (later : Nat) (le : d ≤ later) :
    check_a286ee24b324_51 later := reached_later h le
example : ¬ check_a286ee24b324_51 20080630 ∧ check_a286ee24b324_51 20080701 := by
  unfold check_a286ee24b324_51 reached
  decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cd413525f61_31 (published day : Nat) := reached published day
theorem rule_1cd413525f61_31 (published d later : Nat) (h : check_1cd413525f61_31 published d) (le : d ≤ later) :
    check_1cd413525f61_31 published later := reached_later h le
example : ¬ check_1cd413525f61_31 20240229 20240228 := by
  unfold check_1cd413525f61_31 reached
  decide
example : check_1cd413525f61_31 20240229 20240229 ∧ check_1cd413525f61_31 20240229 20240301 := by
  unfold check_1cd413525f61_31 reached
  decide

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96c1fcec6903_28 (published day : Nat) := reached published day
theorem rule_96c1fcec6903_28 (published d later : Nat) (h : check_96c1fcec6903_28 published d) (le : d ≤ later) :
    check_96c1fcec6903_28 published later := reached_later h le
example : ¬ check_96c1fcec6903_28 20240229 20240228 := by
  unfold check_96c1fcec6903_28 reached
  decide
example : check_96c1fcec6903_28 20240229 20240229 ∧ check_96c1fcec6903_28 20240229 20240301 := by
  unfold check_96c1fcec6903_28 reached
  decide

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abc328e3d9af_16 (published day : Nat) := reached published day
theorem rule_abc328e3d9af_16 (published d later : Nat) (h : check_abc328e3d9af_16 published d) (le : d ≤ later) :
    check_abc328e3d9af_16 published later := reached_later h le
example : ¬ check_abc328e3d9af_16 20240229 20240228 := by
  unfold check_abc328e3d9af_16 reached
  decide
example : check_abc328e3d9af_16 20240229 20240229 ∧ check_abc328e3d9af_16 20240229 20240301 := by
  unfold check_abc328e3d9af_16 reached
  decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第五十九条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2445601d2c54_59 := reached 20100101
theorem rule_2445601d2c54_59 (d : Nat) (h : check_2445601d2c54_59 d) (later : Nat) (le : d ≤ later) :
    check_2445601d2c54_59 later := reached_later h le
example : ¬ check_2445601d2c54_59 20091231 ∧ check_2445601d2c54_59 20100101 := by
  unfold check_2445601d2c54_59 reached
  decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第五十三条（节选）　本办法自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c16cb11b4deb_53 := reached 20130301
theorem rule_c16cb11b4deb_53 (d : Nat) (h : check_c16cb11b4deb_53 d) (later : Nat) (le : d ≤ later) :
    check_c16cb11b4deb_53 later := reached_later h le
example : ¬ check_c16cb11b4deb_53 20130228 ∧ check_c16cb11b4deb_53 20130301 := by
  unfold check_c16cb11b4deb_53 reached
  decide

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二十四条（节选）　本办法自2000年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af53c6979373_24 := reached 20000201
theorem rule_af53c6979373_24 (d : Nat) (h : check_af53c6979373_24 d) (later : Nat) (le : d ≤ later) :
    check_af53c6979373_24 later := reached_later h le
example : ¬ check_af53c6979373_24 20000131 ∧ check_af53c6979373_24 20000201 := by
  unfold check_af53c6979373_24 reached
  decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第四十条（节选）　本办法自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_796684305ebc_40 := reached 20090301
theorem rule_796684305ebc_40 (d : Nat) (h : check_796684305ebc_40 d) (later : Nat) (le : d ≤ later) :
    check_796684305ebc_40 later := reached_later h le
example : ¬ check_796684305ebc_40 20090228 ∧ check_796684305ebc_40 20090301 := by
  unfold check_796684305ebc_40 reached
  decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十六条（节选）　本办法自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_232e4e643036_46 := reached 20121101
theorem rule_232e4e643036_46 (d : Nat) (h : check_232e4e643036_46 d) (later : Nat) (le : d ≤ later) :
    check_232e4e643036_46 later := reached_later h le
example : ¬ check_232e4e643036_46 20121031 ∧ check_232e4e643036_46 20121101 := by
  unfold check_232e4e643036_46 reached
  decide

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十六条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3af66db4b8d8_46 := reached 20100301
theorem rule_3af66db4b8d8_46 (d : Nat) (h : check_3af66db4b8d8_46 d) (later : Nat) (le : d ≤ later) :
    check_3af66db4b8d8_46 later := reached_later h le
example : ¬ check_3af66db4b8d8_46 20100228 ∧ check_3af66db4b8d8_46 20100301 := by
  unfold check_3af66db4b8d8_46 reached
  decide

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第三十二条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20b9e05bf9b0_32 := reached 20080101
theorem rule_20b9e05bf9b0_32 (d : Nat) (h : check_20b9e05bf9b0_32 d) (later : Nat) (le : d ≤ later) :
    check_20b9e05bf9b0_32 later := reached_later h le
example : ¬ check_20b9e05bf9b0_32 20071231 ∧ check_20b9e05bf9b0_32 20080101 := by
  unfold check_20b9e05bf9b0_32 reached
  decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b7ae1f89117_34 (published day : Nat) := reached published day
theorem rule_4b7ae1f89117_34 (published d later : Nat) (h : check_4b7ae1f89117_34 published d) (le : d ≤ later) :
    check_4b7ae1f89117_34 published later := reached_later h le
example : ¬ check_4b7ae1f89117_34 20240229 20240228 := by
  unfold check_4b7ae1f89117_34 reached
  decide
example : check_4b7ae1f89117_34 20240229 20240229 ∧ check_4b7ae1f89117_34 20240229 20240301 := by
  unfold check_4b7ae1f89117_34 reached
  decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二十八条（节选）　本办法自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0450a1482a92_28 := reached 19950101
theorem rule_0450a1482a92_28 (d : Nat) (h : check_0450a1482a92_28 d) (later : Nat) (le : d ≤ later) :
    check_0450a1482a92_28 later := reached_later h le
example : ¬ check_0450a1482a92_28 19941231 ∧ check_0450a1482a92_28 19950101 := by
  unfold check_0450a1482a92_28 reached
  decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第六十一条（节选）　本办法自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee598fe0c04e_61 := reached 20101001
theorem rule_ee598fe0c04e_61 (d : Nat) (h : check_ee598fe0c04e_61 d) (later : Nat) (le : d ≤ later) :
    check_ee598fe0c04e_61 later := reached_later h le
example : ¬ check_ee598fe0c04e_61 20100930 ∧ check_ee598fe0c04e_61 20101001 := by
  unfold check_ee598fe0c04e_61 reached
  decide

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第三十一条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5507fd7bc510_31 := reached 20080101
theorem rule_5507fd7bc510_31 (d : Nat) (h : check_5507fd7bc510_31 d) (later : Nat) (le : d ≤ later) :
    check_5507fd7bc510_31 later := reached_later h le
example : ¬ check_5507fd7bc510_31 20071231 ∧ check_5507fd7bc510_31 20080101 := by
  unfold check_5507fd7bc510_31 reached
  decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十六条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc79c915c2e6_66 := reached 20120101
theorem rule_bc79c915c2e6_66 (d : Nat) (h : check_bc79c915c2e6_66 d) (later : Nat) (le : d ≤ later) :
    check_bc79c915c2e6_66 later := reached_later h le
example : ¬ check_bc79c915c2e6_66 20111231 ∧ check_bc79c915c2e6_66 20120101 := by
  unfold check_bc79c915c2e6_66 reached
  decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第六十四条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9550d03b971_64 := reached 20050501
theorem rule_f9550d03b971_64 (d : Nat) (h : check_f9550d03b971_64 d) (later : Nat) (le : d ≤ later) :
    check_f9550d03b971_64 later := reached_later h le
example : ¬ check_f9550d03b971_64 20050430 ∧ check_f9550d03b971_64 20050501 := by
  unfold check_f9550d03b971_64 reached
  decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第三十三条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dc95508f848_33 := reached 20070601
theorem rule_7dc95508f848_33 (d : Nat) (h : check_7dc95508f848_33 d) (later : Nat) (le : d ≤ later) :
    check_7dc95508f848_33 later := reached_later h le
example : ¬ check_7dc95508f848_33 20070531 ∧ check_7dc95508f848_33 20070601 := by
  unfold check_7dc95508f848_33 reached
  decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十七条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd2496bc8ea2_57 := reached 20140301
theorem rule_fd2496bc8ea2_57 (d : Nat) (h : check_fd2496bc8ea2_57 d) (later : Nat) (le : d ≤ later) :
    check_fd2496bc8ea2_57 later := reached_later h le
example : ¬ check_fd2496bc8ea2_57 20140228 ∧ check_fd2496bc8ea2_57 20140301 := by
  unfold check_fd2496bc8ea2_57 reached
  decide

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5213b25b3178_9 (published day : Nat) := reached published day
theorem rule_5213b25b3178_9 (published d later : Nat) (h : check_5213b25b3178_9 published d) (le : d ≤ later) :
    check_5213b25b3178_9 published later := reached_later h le
example : ¬ check_5213b25b3178_9 20240229 20240228 := by
  unfold check_5213b25b3178_9 reached
  decide
example : check_5213b25b3178_9 20240229 20240229 ∧ check_5213b25b3178_9 20240229 20240301 := by
  unfold check_5213b25b3178_9 reached
  decide

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二十四条（节选）　本办法自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a17c065ff8c9_24 := reached 20020301
theorem rule_a17c065ff8c9_24 (d : Nat) (h : check_a17c065ff8c9_24 d) (later : Nat) (le : d ≤ later) :
    check_a17c065ff8c9_24 later := reached_later h le
example : ¬ check_a17c065ff8c9_24 20020228 ∧ check_a17c065ff8c9_24 20020301 := by
  unfold check_a17c065ff8c9_24 reached
  decide

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第九条（节选）　本办法自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62d26dceae56_9 := reached 19950101
theorem rule_62d26dceae56_9 (d : Nat) (h : check_62d26dceae56_9 d) (later : Nat) (le : d ≤ later) :
    check_62d26dceae56_9 later := reached_later h le
example : ¬ check_62d26dceae56_9 19941231 ∧ check_62d26dceae56_9 19950101 := by
  unfold check_62d26dceae56_9 reached
  decide

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第五十条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cddbaa8c4725_50 := reached 20260701
theorem rule_cddbaa8c4725_50 (d : Nat) (h : check_cddbaa8c4725_50 d) (later : Nat) (le : d ≤ later) :
    check_cddbaa8c4725_50 later := reached_later h le
example : ¬ check_cddbaa8c4725_50 20260630 ∧ check_cddbaa8c4725_50 20260701 := by
  unfold check_cddbaa8c4725_50 reached
  decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十九条（节选）　本条例自1994年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_975a2db0da3d_19 := reached 19940901
theorem rule_975a2db0da3d_19 (d : Nat) (h : check_975a2db0da3d_19 d) (later : Nat) (le : d ≤ later) :
    check_975a2db0da3d_19 later := reached_later h le
example : ¬ check_975a2db0da3d_19 19940831 ∧ check_975a2db0da3d_19 19940901 := by
  unfold check_975a2db0da3d_19 reached
  decide

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第三十四条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_296539ecca20_34 := reached 20050301
theorem rule_296539ecca20_34 (d : Nat) (h : check_296539ecca20_34 d) (later : Nat) (le : d ≤ later) :
    check_296539ecca20_34 later := reached_later h le
example : ¬ check_296539ecca20_34 20050228 ∧ check_296539ecca20_34 20050301 := by
  unfold check_296539ecca20_34 reached
  decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第六十五条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42272f657f0e_65 := reached 20171101
theorem rule_42272f657f0e_65 (d : Nat) (h : check_42272f657f0e_65 d) (later : Nat) (le : d ≤ later) :
    check_42272f657f0e_65 later := reached_later h le
example : ¬ check_42272f657f0e_65 20171031 ∧ check_42272f657f0e_65 20171101 := by
  unfold check_42272f657f0e_65 reached
  decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六十四条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2efe1393b67_64 := reached 20090101
theorem rule_a2efe1393b67_64 (d : Nat) (h : check_a2efe1393b67_64 d) (later : Nat) (le : d ≤ later) :
    check_a2efe1393b67_64 later := reached_later h le
example : ¬ check_a2efe1393b67_64 20081231 ∧ check_a2efe1393b67_64 20090101 := by
  unfold check_a2efe1393b67_64 reached
  decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第三十八条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_648788fd1c7e_38 := reached 20100901
theorem rule_648788fd1c7e_38 (d : Nat) (h : check_648788fd1c7e_38 d) (later : Nat) (le : d ≤ later) :
    check_648788fd1c7e_38 later := reached_later h le
example : ¬ check_648788fd1c7e_38 20100831 ∧ check_648788fd1c7e_38 20100901 := by
  unfold check_648788fd1c7e_38 reached
  decide

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cfec205f617_17 := reached 20150101
theorem rule_1cfec205f617_17 (d : Nat) (h : check_1cfec205f617_17 d) (later : Nat) (le : d ≤ later) :
    check_1cfec205f617_17 later := reached_later h le
example : ¬ check_1cfec205f617_17 20141231 ∧ check_1cfec205f617_17 20150101 := by
  unfold check_1cfec205f617_17 reached
  decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第五十二条（节选）　本办法自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7af62f10d57_52 := reached 20201101
theorem rule_d7af62f10d57_52 (d : Nat) (h : check_d7af62f10d57_52 d) (later : Nat) (le : d ≤ later) :
    check_d7af62f10d57_52 later := reached_later h le
example : ¬ check_d7af62f10d57_52 20201031 ∧ check_d7af62f10d57_52 20201101 := by
  unfold check_d7af62f10d57_52 reached
  decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十七条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49b213a3db02_57 := reached 20160501
theorem rule_49b213a3db02_57 (d : Nat) (h : check_49b213a3db02_57 d) (later : Nat) (le : d ≤ later) :
    check_49b213a3db02_57 later := reached_later h le
example : ¬ check_49b213a3db02_57 20160430 ∧ check_49b213a3db02_57 20160501 := by
  unfold check_49b213a3db02_57 reached
  decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十九条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc1bc7fc310f_69 := reached 20121101
theorem rule_cc1bc7fc310f_69 (d : Nat) (h : check_cc1bc7fc310f_69 d) (later : Nat) (le : d ≤ later) :
    check_cc1bc7fc310f_69 later := reached_later h le
example : ¬ check_cc1bc7fc310f_69 20121031 ∧ check_cc1bc7fc310f_69 20121101 := by
  unfold check_cc1bc7fc310f_69 reached
  decide

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第四十二条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0809deadbb0_42 := reached 20070901
theorem rule_a0809deadbb0_42 (d : Nat) (h : check_a0809deadbb0_42 d) (later : Nat) (le : d ≤ later) :
    check_a0809deadbb0_42 later := reached_later h le
example : ¬ check_a0809deadbb0_42 20070831 ∧ check_a0809deadbb0_42 20070901 := by
  unfold check_a0809deadbb0_42 reached
  decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十七条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3dc273cf44ae_67 := reached 20230701
theorem rule_3dc273cf44ae_67 (d : Nat) (h : check_3dc273cf44ae_67 d) (later : Nat) (le : d ≤ later) :
    check_3dc273cf44ae_67 later := reached_later h le
example : ¬ check_3dc273cf44ae_67 20230630 ∧ check_3dc273cf44ae_67 20230701 := by
  unfold check_3dc273cf44ae_67 reached
  decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第四十六条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c93d9065b1c4_46 := reached 20170901
theorem rule_c93d9065b1c4_46 (d : Nat) (h : check_c93d9065b1c4_46 d) (later : Nat) (le : d ≤ later) :
    check_c93d9065b1c4_46 later := reached_later h le
example : ¬ check_c93d9065b1c4_46 20170831 ∧ check_c93d9065b1c4_46 20170901 := by
  unfold check_c93d9065b1c4_46 reached
  decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77abbe477540_45 := reached 20180101
theorem rule_77abbe477540_45 (d : Nat) (h : check_77abbe477540_45 d) (later : Nat) (le : d ≤ later) :
    check_77abbe477540_45 later := reached_later h le
example : ¬ check_77abbe477540_45 20171231 ∧ check_77abbe477540_45 20180101 := by
  unfold check_77abbe477540_45 reached
  decide

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十七条（节选）　本规定自1997年3月23日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a929c6257c0_17 := reached 19970323
theorem rule_0a929c6257c0_17 (d : Nat) (h : check_0a929c6257c0_17 d) (later : Nat) (le : d ≤ later) :
    check_0a929c6257c0_17 later := reached_later h le
example : ¬ check_0a929c6257c0_17 19970322 ∧ check_0a929c6257c0_17 19970323 := by
  unfold check_0a929c6257c0_17 reached
  decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第五十三条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60ca16bfb4cf_53 := reached 20170901
theorem rule_60ca16bfb4cf_53 (d : Nat) (h : check_60ca16bfb4cf_53 d) (later : Nat) (le : d ≤ later) :
    check_60ca16bfb4cf_53 later := reached_later h le
example : ¬ check_60ca16bfb4cf_53 20170831 ∧ check_60ca16bfb4cf_53 20170901 := by
  unfold check_60ca16bfb4cf_53 reached
  decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_986893156eb5_37 (published day : Nat) := reached published day
theorem rule_986893156eb5_37 (published d later : Nat) (h : check_986893156eb5_37 published d) (le : d ≤ later) :
    check_986893156eb5_37 published later := reached_later h le
example : ¬ check_986893156eb5_37 20240229 20240228 := by
  unfold check_986893156eb5_37 reached
  decide
example : check_986893156eb5_37 20240229 20240229 ∧ check_986893156eb5_37 20240229 20240301 := by
  unfold check_986893156eb5_37 reached
  decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第四十三条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffbf3ebc24fb_43 := reached 20170101
theorem rule_ffbf3ebc24fb_43 (d : Nat) (h : check_ffbf3ebc24fb_43 d) (later : Nat) (le : d ≤ later) :
    check_ffbf3ebc24fb_43 later := reached_later h le
example : ¬ check_ffbf3ebc24fb_43 20161231 ∧ check_ffbf3ebc24fb_43 20170101 := by
  unfold check_ffbf3ebc24fb_43 reached
  decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第三十六条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1b48d54ba55_36 := reached 20130101
theorem rule_a1b48d54ba55_36 (d : Nat) (h : check_a1b48d54ba55_36 d) (later : Nat) (le : d ≤ later) :
    check_a1b48d54ba55_36 later := reached_later h le
example : ¬ check_a1b48d54ba55_36 20121231 ∧ check_a1b48d54ba55_36 20130101 := by
  unfold check_a1b48d54ba55_36 reached
  decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第三十二条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1097b28602ee_32 := reached 20010301
theorem rule_1097b28602ee_32 (d : Nat) (h : check_1097b28602ee_32 d) (later : Nat) (le : d ≤ later) :
    check_1097b28602ee_32 later := reached_later h le
example : ¬ check_1097b28602ee_32 20010228 ∧ check_1097b28602ee_32 20010301 := by
  unfold check_1097b28602ee_32 reached
  decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第四十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a4d2fb00dff_47 := reached 20200101
theorem rule_0a4d2fb00dff_47 (d : Nat) (h : check_0a4d2fb00dff_47 d) (later : Nat) (le : d ≤ later) :
    check_0a4d2fb00dff_47 later := reached_later h le
example : ¬ check_0a4d2fb00dff_47 20191231 ∧ check_0a4d2fb00dff_47 20200101 := by
  unfold check_0a4d2fb00dff_47 reached
  decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第五十二条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bdb86caab565_52 := reached 20190701
theorem rule_bdb86caab565_52 (d : Nat) (h : check_bdb86caab565_52 d) (later : Nat) (le : d ≤ later) :
    check_bdb86caab565_52 later := reached_later h le
example : ¬ check_bdb86caab565_52 20190630 ∧ check_bdb86caab565_52 20190701 := by
  unfold check_bdb86caab565_52 reached
  decide

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十九条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7dbaa5b76f6_29 := reached 20180501
theorem rule_b7dbaa5b76f6_29 (d : Nat) (h : check_b7dbaa5b76f6_29 d) (later : Nat) (le : d ≤ later) :
    check_b7dbaa5b76f6_29 later := reached_later h le
example : ¬ check_b7dbaa5b76f6_29 20180430 ∧ check_b7dbaa5b76f6_29 20180501 := by
  unfold check_b7dbaa5b76f6_29 reached
  decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第三十三条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6d1dc385501_33 := reached 20170901
theorem rule_a6d1dc385501_33 (d : Nat) (h : check_a6d1dc385501_33 d) (later : Nat) (le : d ≤ later) :
    check_a6d1dc385501_33 later := reached_later h le
example : ¬ check_a6d1dc385501_33 20170831 ∧ check_a6d1dc385501_33 20170901 := by
  unfold check_a6d1dc385501_33 reached
  decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十八条（节选）　本条例自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba3a17fc959b_48 := reached 20111101
theorem rule_ba3a17fc959b_48 (d : Nat) (h : check_ba3a17fc959b_48 d) (later : Nat) (le : d ≤ later) :
    check_ba3a17fc959b_48 later := reached_later h le
example : ¬ check_ba3a17fc959b_48 20111031 ∧ check_ba3a17fc959b_48 20111101 := by
  unfold check_ba3a17fc959b_48 reached
  decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第四十条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc170a2f30e4_40 := reached 20070301
theorem rule_fc170a2f30e4_40 (d : Nat) (h : check_fc170a2f30e4_40 d) (later : Nat) (le : d ≤ later) :
    check_fc170a2f30e4_40 later := reached_later h le
example : ¬ check_fc170a2f30e4_40 20070228 ∧ check_fc170a2f30e4_40 20070301 := by
  unfold check_fc170a2f30e4_40 reached
  decide

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十七条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47305c5ca850_47 := reached 20030901
theorem rule_47305c5ca850_47 (d : Nat) (h : check_47305c5ca850_47 d) (later : Nat) (le : d ≤ later) :
    check_47305c5ca850_47 later := reached_later h le
example : ¬ check_47305c5ca850_47 20030831 ∧ check_47305c5ca850_47 20030901 := by
  unfold check_47305c5ca850_47 reached
  decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第四十四条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f04223f90c3_44 := reached 20111201
theorem rule_1f04223f90c3_44 (d : Nat) (h : check_1f04223f90c3_44 d) (later : Nat) (le : d ≤ later) :
    check_1f04223f90c3_44 later := reached_later h le
example : ¬ check_1f04223f90c3_44 20111130 ∧ check_1f04223f90c3_44 20111201 := by
  unfold check_1f04223f90c3_44 reached
  decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十六条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cb5fa1f73a2_46 := reached 20070301
theorem rule_5cb5fa1f73a2_46 (d : Nat) (h : check_5cb5fa1f73a2_46 d) (later : Nat) (le : d ≤ later) :
    check_5cb5fa1f73a2_46 later := reached_later h le
example : ¬ check_5cb5fa1f73a2_46 20070228 ∧ check_5cb5fa1f73a2_46 20070301 := by
  unfold check_5cb5fa1f73a2_46 reached
  decide

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_282842e0aa2d_42 := reached 20210101
theorem rule_282842e0aa2d_42 (d : Nat) (h : check_282842e0aa2d_42 d) (later : Nat) (le : d ≤ later) :
    check_282842e0aa2d_42 later := reached_later h le
example : ¬ check_282842e0aa2d_42 20201231 ∧ check_282842e0aa2d_42 20210101 := by
  unfold check_282842e0aa2d_42 reached
  decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第七十一条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed8512bba398_71 := reached 20090301
theorem rule_ed8512bba398_71 (d : Nat) (h : check_ed8512bba398_71 d) (later : Nat) (le : d ≤ later) :
    check_ed8512bba398_71 later := reached_later h le
example : ¬ check_ed8512bba398_71 20090228 ∧ check_ed8512bba398_71 20090301 := by
  unfold check_ed8512bba398_71 reached
  decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第七十一条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ecbb29321be5_71 := reached 20151001
theorem rule_ecbb29321be5_71 (d : Nat) (h : check_ecbb29321be5_71 d) (later : Nat) (le : d ≤ later) :
    check_ecbb29321be5_71 later := reached_later h le
example : ¬ check_ecbb29321be5_71 20150930 ∧ check_ecbb29321be5_71 20151001 := by
  unfold check_ecbb29321be5_71 reached
  decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第四十二条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14da31b3fd67_42 := reached 20151001
theorem rule_14da31b3fd67_42 (d : Nat) (h : check_14da31b3fd67_42 d) (later : Nat) (le : d ≤ later) :
    check_14da31b3fd67_42 later := reached_later h le
example : ¬ check_14da31b3fd67_42 20150930 ∧ check_14da31b3fd67_42 20151001 := by
  unfold check_14da31b3fd67_42 reached
  decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十八条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7a0b5ac66f3_48 := reached 20000101
theorem rule_c7a0b5ac66f3_48 (d : Nat) (h : check_c7a0b5ac66f3_48 d) (later : Nat) (le : d ≤ later) :
    check_c7a0b5ac66f3_48 later := reached_later h le
example : ¬ check_c7a0b5ac66f3_48 19991231 ∧ check_c7a0b5ac66f3_48 20000101 := by
  unfold check_c7a0b5ac66f3_48 reached
  decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第七十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f31acfacfe0_71 := reached 20160701
theorem rule_1f31acfacfe0_71 (d : Nat) (h : check_1f31acfacfe0_71 d) (later : Nat) (le : d ≤ later) :
    check_1f31acfacfe0_71 later := reached_later h le
example : ¬ check_1f31acfacfe0_71 20160630 ∧ check_1f31acfacfe0_71 20160701 := by
  unfold check_1f31acfacfe0_71 reached
  decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十八条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f33edbcd2fa9_58 := reached 20210601
theorem rule_f33edbcd2fa9_58 (d : Nat) (h : check_f33edbcd2fa9_58 d) (later : Nat) (le : d ≤ later) :
    check_f33edbcd2fa9_58 later := reached_later h le
example : ¬ check_f33edbcd2fa9_58 20210531 ∧ check_f33edbcd2fa9_58 20210601 := by
  unfold check_f33edbcd2fa9_58 reached
  decide

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第四十条（节选）　本条例自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbc68c29efae_40 := reached 19981101
theorem rule_dbc68c29efae_40 (d : Nat) (h : check_dbc68c29efae_40 d) (later : Nat) (le : d ≤ later) :
    check_dbc68c29efae_40 later := reached_later h le
example : ¬ check_dbc68c29efae_40 19981031 ∧ check_dbc68c29efae_40 19981101 := by
  unfold check_dbc68c29efae_40 reached
  decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第三十四条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2602c837660d_34 := reached 20150601
theorem rule_2602c837660d_34 (d : Nat) (h : check_2602c837660d_34 d) (later : Nat) (le : d ≤ later) :
    check_2602c837660d_34 later := reached_later h le
example : ¬ check_2602c837660d_34 20150531 ∧ check_2602c837660d_34 20150601 := by
  unfold check_2602c837660d_34 reached
  decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九十四条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8df9b92c80c1_94 := reached 20170901
theorem rule_8df9b92c80c1_94 (d : Nat) (h : check_8df9b92c80c1_94 d) (later : Nat) (le : d ≤ later) :
    check_8df9b92c80c1_94 later := reached_later h le
example : ¬ check_8df9b92c80c1_94 20170831 ∧ check_8df9b92c80c1_94 20170901 := by
  unfold check_8df9b92c80c1_94 reached
  decide

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十五条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2e25f8bfe74_45 := reached 20140901
theorem rule_c2e25f8bfe74_45 (d : Nat) (h : check_c2e25f8bfe74_45 d) (later : Nat) (le : d ≤ later) :
    check_c2e25f8bfe74_45 later := reached_later h le
example : ¬ check_c2e25f8bfe74_45 20140831 ∧ check_c2e25f8bfe74_45 20140901 := by
  unfold check_c2e25f8bfe74_45 reached
  decide

end LocalLaw.Supplement
