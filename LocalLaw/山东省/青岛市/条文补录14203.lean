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

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二十六条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46af0c27b3cf_26 := reached 20050101
theorem rule_46af0c27b3cf_26 (d : Nat) (h : check_46af0c27b3cf_26 d) (later : Nat) (le : d ≤ later) :
    check_46af0c27b3cf_26 later := reached_later h le
example : ¬ check_46af0c27b3cf_26 20041231 ∧ check_46af0c27b3cf_26 20050101 := by
  unfold check_46af0c27b3cf_26 reached
  decide

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5bed2c6b44f_29 (published day : Nat) := reached published day
theorem rule_f5bed2c6b44f_29 (published d later : Nat) (h : check_f5bed2c6b44f_29 published d) (le : d ≤ later) :
    check_f5bed2c6b44f_29 published later := reached_later h le
example : ¬ check_f5bed2c6b44f_29 20240229 20240228 := by
  unfold check_f5bed2c6b44f_29 reached
  decide
example : check_f5bed2c6b44f_29 20240229 20240229 ∧ check_f5bed2c6b44f_29 20240229 20240301 := by
  unfold check_f5bed2c6b44f_29 reached
  decide

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第三十六条（节选）　本办法自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac34d7313b31_36 := reached 20100701
theorem rule_ac34d7313b31_36 (d : Nat) (h : check_ac34d7313b31_36 d) (later : Nat) (le : d ≤ later) :
    check_ac34d7313b31_36 later := reached_later h le
example : ¬ check_ac34d7313b31_36 20100630 ∧ check_ac34d7313b31_36 20100701 := by
  unfold check_ac34d7313b31_36 reached
  decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第三十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_236e3f1c5b66_33 := reached 20140101
theorem rule_236e3f1c5b66_33 (d : Nat) (h : check_236e3f1c5b66_33 d) (later : Nat) (le : d ≤ later) :
    check_236e3f1c5b66_33 later := reached_later h le
example : ¬ check_236e3f1c5b66_33 20131231 ∧ check_236e3f1c5b66_33 20140101 := by
  unfold check_236e3f1c5b66_33 reached
  decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第三十四条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_daec50664faf_34 := reached 20110101
theorem rule_daec50664faf_34 (d : Nat) (h : check_daec50664faf_34 d) (later : Nat) (le : d ≤ later) :
    check_daec50664faf_34 later := reached_later h le
example : ¬ check_daec50664faf_34 20101231 ∧ check_daec50664faf_34 20110101 := by
  unfold check_daec50664faf_34 reached
  decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第六十二条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ebeece0cf03_62 := reached 20150901
theorem rule_9ebeece0cf03_62 (d : Nat) (h : check_9ebeece0cf03_62 d) (later : Nat) (le : d ≤ later) :
    check_9ebeece0cf03_62 later := reached_later h le
example : ¬ check_9ebeece0cf03_62 20150831 ∧ check_9ebeece0cf03_62 20150901 := by
  unfold check_9ebeece0cf03_62 reached
  decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_709e18a77cb9_69 := reached 20230301
theorem rule_709e18a77cb9_69 (d : Nat) (h : check_709e18a77cb9_69 d) (later : Nat) (le : d ≤ later) :
    check_709e18a77cb9_69 later := reached_later h le
example : ¬ check_709e18a77cb9_69 20230228 ∧ check_709e18a77cb9_69 20230301 := by
  unfold check_709e18a77cb9_69 reached
  decide

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b79f90264988_22 (published day : Nat) := reached published day
theorem rule_b79f90264988_22 (published d later : Nat) (h : check_b79f90264988_22 published d) (le : d ≤ later) :
    check_b79f90264988_22 published later := reached_later h le
example : ¬ check_b79f90264988_22 20240229 20240228 := by
  unfold check_b79f90264988_22 reached
  decide
example : check_b79f90264988_22 20240229 20240229 ∧ check_b79f90264988_22 20240229 20240301 := by
  unfold check_b79f90264988_22 reached
  decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f40cfcc2e551_42 (published day : Nat) := reached published day
theorem rule_f40cfcc2e551_42 (published d later : Nat) (h : check_f40cfcc2e551_42 published d) (le : d ≤ later) :
    check_f40cfcc2e551_42 published later := reached_later h le
example : ¬ check_f40cfcc2e551_42 20240229 20240228 := by
  unfold check_f40cfcc2e551_42 reached
  decide
example : check_f40cfcc2e551_42 20240229 20240229 ∧ check_f40cfcc2e551_42 20240229 20240301 := by
  unfold check_f40cfcc2e551_42 reached
  decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第二十三条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c7afb5ef876_23 := reached 20161001
theorem rule_6c7afb5ef876_23 (d : Nat) (h : check_6c7afb5ef876_23 d) (later : Nat) (le : d ≤ later) :
    check_6c7afb5ef876_23 later := reached_later h le
example : ¬ check_6c7afb5ef876_23 20160930 ∧ check_6c7afb5ef876_23 20161001 := by
  unfold check_6c7afb5ef876_23 reached
  decide

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第五十二条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad080f2d3d6f_52 := reached 20150501
theorem rule_ad080f2d3d6f_52 (d : Nat) (h : check_ad080f2d3d6f_52 d) (later : Nat) (le : d ≤ later) :
    check_ad080f2d3d6f_52 later := reached_later h le
example : ¬ check_ad080f2d3d6f_52 20150430 ∧ check_ad080f2d3d6f_52 20150501 := by
  unfold check_ad080f2d3d6f_52 reached
  decide

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第二十二条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1673aa77b109_22 := reached 20000101
theorem rule_1673aa77b109_22 (d : Nat) (h : check_1673aa77b109_22 d) (later : Nat) (le : d ≤ later) :
    check_1673aa77b109_22 later := reached_later h le
example : ¬ check_1673aa77b109_22 19991231 ∧ check_1673aa77b109_22 20000101 := by
  unfold check_1673aa77b109_22 reached
  decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_031b63057dbd_48 (published day : Nat) := reached published day
theorem rule_031b63057dbd_48 (published d later : Nat) (h : check_031b63057dbd_48 published d) (le : d ≤ later) :
    check_031b63057dbd_48 published later := reached_later h le
example : ¬ check_031b63057dbd_48 20240229 20240228 := by
  unfold check_031b63057dbd_48 reached
  decide
example : check_031b63057dbd_48 20240229 20240229 ∧ check_031b63057dbd_48 20240229 20240301 := by
  unfold check_031b63057dbd_48 reached
  decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第五十条（节选）　本条例自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd76a97fb452_50 := reached 20111101
theorem rule_fd76a97fb452_50 (d : Nat) (h : check_fd76a97fb452_50 d) (later : Nat) (le : d ≤ later) :
    check_fd76a97fb452_50 later := reached_later h le
example : ¬ check_fd76a97fb452_50 20111031 ∧ check_fd76a97fb452_50 20111101 := by
  unfold check_fd76a97fb452_50 reached
  decide

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第二十条（节选）　本办法自1990年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a04b8594d5d_20 := reached 19900301
theorem rule_1a04b8594d5d_20 (d : Nat) (h : check_1a04b8594d5d_20 d) (later : Nat) (le : d ≤ later) :
    check_1a04b8594d5d_20 later := reached_later h le
example : ¬ check_1a04b8594d5d_20 19900228 ∧ check_1a04b8594d5d_20 19900301 := by
  unfold check_1a04b8594d5d_20 reached
  decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三十六条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6334d38d8d0a_36 := reached 20160301
theorem rule_6334d38d8d0a_36 (d : Nat) (h : check_6334d38d8d0a_36 d) (later : Nat) (le : d ≤ later) :
    check_6334d38d8d0a_36 later := reached_later h le
example : ¬ check_6334d38d8d0a_36 20160229 ∧ check_6334d38d8d0a_36 20160301 := by
  unfold check_6334d38d8d0a_36 reached
  decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第五十二条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5073362bb07_52 := reached 20130501
theorem rule_a5073362bb07_52 (d : Nat) (h : check_a5073362bb07_52 d) (later : Nat) (le : d ≤ later) :
    check_a5073362bb07_52 later := reached_later h le
example : ¬ check_a5073362bb07_52 20130430 ∧ check_a5073362bb07_52 20130501 := by
  unfold check_a5073362bb07_52 reached
  decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十九条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_757790bf5f3e_29 := reached 20010101
theorem rule_757790bf5f3e_29 (d : Nat) (h : check_757790bf5f3e_29 d) (later : Nat) (le : d ≤ later) :
    check_757790bf5f3e_29 later := reached_later h le
example : ¬ check_757790bf5f3e_29 20001231 ∧ check_757790bf5f3e_29 20010101 := by
  unfold check_757790bf5f3e_29 reached
  decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第八十一条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01de1bcc0d36_81 := reached 20110701
theorem rule_01de1bcc0d36_81 (d : Nat) (h : check_01de1bcc0d36_81 d) (later : Nat) (le : d ≤ later) :
    check_01de1bcc0d36_81 later := reached_later h le
example : ¬ check_01de1bcc0d36_81 20110630 ∧ check_01de1bcc0d36_81 20110701 := by
  unfold check_01de1bcc0d36_81 reached
  decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五十四条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b925ffb6665_54 := reached 20090101
theorem rule_4b925ffb6665_54 (d : Nat) (h : check_4b925ffb6665_54 d) (later : Nat) (le : d ≤ later) :
    check_4b925ffb6665_54 later := reached_later h le
example : ¬ check_4b925ffb6665_54 20081231 ∧ check_4b925ffb6665_54 20090101 := by
  unfold check_4b925ffb6665_54 reached
  decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第四十四条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aad1d9883f2f_44 := reached 20051001
theorem rule_aad1d9883f2f_44 (d : Nat) (h : check_aad1d9883f2f_44 d) (later : Nat) (le : d ≤ later) :
    check_aad1d9883f2f_44 later := reached_later h le
example : ¬ check_aad1d9883f2f_44 20050930 ∧ check_aad1d9883f2f_44 20051001 := by
  unfold check_aad1d9883f2f_44 reached
  decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第五十七条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73108cbece54_57 := reached 20161101
theorem rule_73108cbece54_57 (d : Nat) (h : check_73108cbece54_57 d) (later : Nat) (le : d ≤ later) :
    check_73108cbece54_57 later := reached_later h le
example : ¬ check_73108cbece54_57 20161031 ∧ check_73108cbece54_57 20161101 := by
  unfold check_73108cbece54_57 reached
  decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第四十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3758a3a7b6e2_40 := reached 20160701
theorem rule_3758a3a7b6e2_40 (d : Nat) (h : check_3758a3a7b6e2_40 d) (later : Nat) (le : d ≤ later) :
    check_3758a3a7b6e2_40 later := reached_later h le
example : ¬ check_3758a3a7b6e2_40 20160630 ∧ check_3758a3a7b6e2_40 20160701 := by
  unfold check_3758a3a7b6e2_40 reached
  decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第四十三条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_606dcbaa7d03_43 := reached 20240101
theorem rule_606dcbaa7d03_43 (d : Nat) (h : check_606dcbaa7d03_43 d) (later : Nat) (le : d ≤ later) :
    check_606dcbaa7d03_43 later := reached_later h le
example : ¬ check_606dcbaa7d03_43 20231231 ∧ check_606dcbaa7d03_43 20240101 := by
  unfold check_606dcbaa7d03_43 reached
  decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第五十三条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12abdb80a507_53 := reached 20120101
theorem rule_12abdb80a507_53 (d : Nat) (h : check_12abdb80a507_53 d) (later : Nat) (le : d ≤ later) :
    check_12abdb80a507_53 later := reached_later h le
example : ¬ check_12abdb80a507_53 20111231 ∧ check_12abdb80a507_53 20120101 := by
  unfold check_12abdb80a507_53 reached
  decide

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d2331ec7b76_34 (published day : Nat) := reached published day
theorem rule_4d2331ec7b76_34 (published d later : Nat) (h : check_4d2331ec7b76_34 published d) (le : d ≤ later) :
    check_4d2331ec7b76_34 published later := reached_later h le
example : ¬ check_4d2331ec7b76_34 20240229 20240228 := by
  unfold check_4d2331ec7b76_34 reached
  decide
example : check_4d2331ec7b76_34 20240229 20240229 ∧ check_4d2331ec7b76_34 20240229 20240301 := by
  unfold check_4d2331ec7b76_34 reached
  decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十七条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b3429cc2146_57 := reached 20250301
theorem rule_4b3429cc2146_57 (d : Nat) (h : check_4b3429cc2146_57 d) (later : Nat) (le : d ≤ later) :
    check_4b3429cc2146_57 later := reached_later h le
example : ¬ check_4b3429cc2146_57 20250228 ∧ check_4b3429cc2146_57 20250301 := by
  unfold check_4b3429cc2146_57 reached
  decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第三十一条（节选）　本条例自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f8d1c09cb9c_31 (published day : Nat) := reached published day
theorem rule_1f8d1c09cb9c_31 (published d later : Nat) (h : check_1f8d1c09cb9c_31 published d) (le : d ≤ later) :
    check_1f8d1c09cb9c_31 published later := reached_later h le
example : ¬ check_1f8d1c09cb9c_31 20240229 20240228 := by
  unfold check_1f8d1c09cb9c_31 reached
  decide
example : check_1f8d1c09cb9c_31 20240229 20240229 ∧ check_1f8d1c09cb9c_31 20240229 20240301 := by
  unfold check_1f8d1c09cb9c_31 reached
  decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2ace94286c2_60 (published day : Nat) := reached published day
theorem rule_a2ace94286c2_60 (published d later : Nat) (h : check_a2ace94286c2_60 published d) (le : d ≤ later) :
    check_a2ace94286c2_60 published later := reached_later h le
example : ¬ check_a2ace94286c2_60 20240229 20240228 := by
  unfold check_a2ace94286c2_60 reached
  decide
example : check_a2ace94286c2_60 20240229 20240229 ∧ check_a2ace94286c2_60 20240229 20240301 := by
  unfold check_a2ace94286c2_60 reached
  decide

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第五十二条（节选）　本办法自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aecad8dee743_52 := reached 20101101
theorem rule_aecad8dee743_52 (d : Nat) (h : check_aecad8dee743_52 d) (later : Nat) (le : d ≤ later) :
    check_aecad8dee743_52 later := reached_later h le
example : ¬ check_aecad8dee743_52 20101031 ∧ check_aecad8dee743_52 20101101 := by
  unfold check_aecad8dee743_52 reached
  decide

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第二十条（节选）　本规定自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95d79d4d917f_20 := reached 20040101
theorem rule_95d79d4d917f_20 (d : Nat) (h : check_95d79d4d917f_20 d) (later : Nat) (le : d ≤ later) :
    check_95d79d4d917f_20 later := reached_later h le
example : ¬ check_95d79d4d917f_20 20031231 ∧ check_95d79d4d917f_20 20040101 := by
  unfold check_95d79d4d917f_20 reached
  decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第三十一条（节选）　本办法自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05729b110018_31 := reached 20090501
theorem rule_05729b110018_31 (d : Nat) (h : check_05729b110018_31 d) (later : Nat) (le : d ≤ later) :
    check_05729b110018_31 later := reached_later h le
example : ¬ check_05729b110018_31 20090430 ∧ check_05729b110018_31 20090501 := by
  unfold check_05729b110018_31 reached
  decide

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十九条（节选）　本办法自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c68bfe09d54_19 := reached 20050101
theorem rule_0c68bfe09d54_19 (d : Nat) (h : check_0c68bfe09d54_19 d) (later : Nat) (le : d ≤ later) :
    check_0c68bfe09d54_19 later := reached_later h le
example : ¬ check_0c68bfe09d54_19 20041231 ∧ check_0c68bfe09d54_19 20050101 := by
  unfold check_0c68bfe09d54_19 reached
  decide

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十七条（节选）　本规定自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18ac2ae92b39_27 := reached 20050701
theorem rule_18ac2ae92b39_27 (d : Nat) (h : check_18ac2ae92b39_27 d) (later : Nat) (le : d ≤ later) :
    check_18ac2ae92b39_27 later := reached_later h le
example : ¬ check_18ac2ae92b39_27 20050630 ∧ check_18ac2ae92b39_27 20050701 := by
  unfold check_18ac2ae92b39_27 reached
  decide

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十五条（节选）　本条例自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4da8b1917eb_55 := reached 20151101
theorem rule_f4da8b1917eb_55 (d : Nat) (h : check_f4da8b1917eb_55 d) (later : Nat) (le : d ≤ later) :
    check_f4da8b1917eb_55 later := reached_later h le
example : ¬ check_f4da8b1917eb_55 20151031 ∧ check_f4da8b1917eb_55 20151101 := by
  unfold check_f4da8b1917eb_55 reached
  decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第五十一条（节选）　本条例自2021年6月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad6801cd932a_51 := reached 20210615
theorem rule_ad6801cd932a_51 (d : Nat) (h : check_ad6801cd932a_51 d) (later : Nat) (le : d ≤ later) :
    check_ad6801cd932a_51 later := reached_later h le
example : ¬ check_ad6801cd932a_51 20210614 ∧ check_ad6801cd932a_51 20210615 := by
  unfold check_ad6801cd932a_51 reached
  decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eabe4aa2086b_65 := reached 20180101
theorem rule_eabe4aa2086b_65 (d : Nat) (h : check_eabe4aa2086b_65 d) (later : Nat) (le : d ≤ later) :
    check_eabe4aa2086b_65 later := reached_later h le
example : ¬ check_eabe4aa2086b_65 20171231 ∧ check_eabe4aa2086b_65 20180101 := by
  unfold check_eabe4aa2086b_65 reached
  decide

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d24206c59446_14 (published day : Nat) := reached published day
theorem rule_d24206c59446_14 (published d later : Nat) (h : check_d24206c59446_14 published d) (le : d ≤ later) :
    check_d24206c59446_14 published later := reached_later h le
example : ¬ check_d24206c59446_14 20240229 20240228 := by
  unfold check_d24206c59446_14 reached
  decide
example : check_d24206c59446_14 20240229 20240229 ∧ check_d24206c59446_14 20240229 20240301 := by
  unfold check_d24206c59446_14 reached
  decide

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第二十五条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47a0a6bebe7d_25 := reached 20130101
theorem rule_47a0a6bebe7d_25 (d : Nat) (h : check_47a0a6bebe7d_25 d) (later : Nat) (le : d ≤ later) :
    check_47a0a6bebe7d_25 later := reached_later h le
example : ¬ check_47a0a6bebe7d_25 20121231 ∧ check_47a0a6bebe7d_25 20130101 := by
  unfold check_47a0a6bebe7d_25 reached
  decide

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c01f934b1eb_32 (published day : Nat) := reached published day
theorem rule_7c01f934b1eb_32 (published d later : Nat) (h : check_7c01f934b1eb_32 published d) (le : d ≤ later) :
    check_7c01f934b1eb_32 published later := reached_later h le
example : ¬ check_7c01f934b1eb_32 20240229 20240228 := by
  unfold check_7c01f934b1eb_32 reached
  decide
example : check_7c01f934b1eb_32 20240229 20240229 ∧ check_7c01f934b1eb_32 20240229 20240301 := by
  unfold check_7c01f934b1eb_32 reached
  decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第五十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_967f3f687f43_50 := reached 20150101
theorem rule_967f3f687f43_50 (d : Nat) (h : check_967f3f687f43_50 d) (later : Nat) (le : d ≤ later) :
    check_967f3f687f43_50 later := reached_later h le
example : ¬ check_967f3f687f43_50 20141231 ∧ check_967f3f687f43_50 20150101 := by
  unfold check_967f3f687f43_50 reached
  decide

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10df6be815cc_17 (published day : Nat) := reached published day
theorem rule_10df6be815cc_17 (published d later : Nat) (h : check_10df6be815cc_17 published d) (le : d ≤ later) :
    check_10df6be815cc_17 published later := reached_later h le
example : ¬ check_10df6be815cc_17 20240229 20240228 := by
  unfold check_10df6be815cc_17 reached
  decide
example : check_10df6be815cc_17 20240229 20240229 ∧ check_10df6be815cc_17 20240229 20240301 := by
  unfold check_10df6be815cc_17 reached
  decide

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十六条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21266bedeb7d_16 := reached 20130901
theorem rule_21266bedeb7d_16 (d : Nat) (h : check_21266bedeb7d_16 d) (later : Nat) (le : d ≤ later) :
    check_21266bedeb7d_16 later := reached_later h le
example : ¬ check_21266bedeb7d_16 20130831 ∧ check_21266bedeb7d_16 20130901 := by
  unfold check_21266bedeb7d_16 reached
  decide

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d9f38e8a458_38 := reached 20170101
theorem rule_4d9f38e8a458_38 (d : Nat) (h : check_4d9f38e8a458_38 d) (later : Nat) (le : d ≤ later) :
    check_4d9f38e8a458_38 later := reached_later h le
example : ¬ check_4d9f38e8a458_38 20161231 ∧ check_4d9f38e8a458_38 20170101 := by
  unfold check_4d9f38e8a458_38 reached
  decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第五十一条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b9ed1827e16_51 := reached 20120301
theorem rule_9b9ed1827e16_51 (d : Nat) (h : check_9b9ed1827e16_51 d) (later : Nat) (le : d ≤ later) :
    check_9b9ed1827e16_51 later := reached_later h le
example : ¬ check_9b9ed1827e16_51 20120229 ∧ check_9b9ed1827e16_51 20120301 := by
  unfold check_9b9ed1827e16_51 reached
  decide

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第四十七条（节选）　本条例自1997年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51c366a4ef51_47 := reached 19970701
theorem rule_51c366a4ef51_47 (d : Nat) (h : check_51c366a4ef51_47 d) (later : Nat) (le : d ≤ later) :
    check_51c366a4ef51_47 later := reached_later h le
example : ¬ check_51c366a4ef51_47 19970630 ∧ check_51c366a4ef51_47 19970701 := by
  unfold check_51c366a4ef51_47 reached
  decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第三十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2dab0be2905e_32 := reached 20070101
theorem rule_2dab0be2905e_32 (d : Nat) (h : check_2dab0be2905e_32 d) (later : Nat) (le : d ≤ later) :
    check_2dab0be2905e_32 later := reached_later h le
example : ¬ check_2dab0be2905e_32 20061231 ∧ check_2dab0be2905e_32 20070101 := by
  unfold check_2dab0be2905e_32 reached
  decide

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第五十二条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99d386e0fb91_52 := reached 20160901
theorem rule_99d386e0fb91_52 (d : Nat) (h : check_99d386e0fb91_52 d) (later : Nat) (le : d ≤ later) :
    check_99d386e0fb91_52 later := reached_later h le
example : ¬ check_99d386e0fb91_52 20160831 ∧ check_99d386e0fb91_52 20160901 := by
  unfold check_99d386e0fb91_52 reached
  decide

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第四十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f571ba7bf12b_43 := reached 20100101
theorem rule_f571ba7bf12b_43 (d : Nat) (h : check_f571ba7bf12b_43 d) (later : Nat) (le : d ≤ later) :
    check_f571ba7bf12b_43 later := reached_later h le
example : ¬ check_f571ba7bf12b_43 20091231 ∧ check_f571ba7bf12b_43 20100101 := by
  unfold check_f571ba7bf12b_43 reached
  decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第五十条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4849ce809c9_50 := reached 20101001
theorem rule_a4849ce809c9_50 (d : Nat) (h : check_a4849ce809c9_50 d) (later : Nat) (le : d ≤ later) :
    check_a4849ce809c9_50 later := reached_later h le
example : ¬ check_a4849ce809c9_50 20100930 ∧ check_a4849ce809c9_50 20101001 := by
  unfold check_a4849ce809c9_50 reached
  decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第六十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4af96de9cfd_60 := reached 20200101
theorem rule_c4af96de9cfd_60 (d : Nat) (h : check_c4af96de9cfd_60 d) (later : Nat) (le : d ≤ later) :
    check_c4af96de9cfd_60 later := reached_later h le
example : ¬ check_c4af96de9cfd_60 20191231 ∧ check_c4af96de9cfd_60 20200101 := by
  unfold check_c4af96de9cfd_60 reached
  decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十九条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0072a0012f50_49 := reached 20040301
theorem rule_0072a0012f50_49 (d : Nat) (h : check_0072a0012f50_49 d) (later : Nat) (le : d ≤ later) :
    check_0072a0012f50_49 later := reached_later h le
example : ¬ check_0072a0012f50_49 20040229 ∧ check_0072a0012f50_49 20040301 := by
  unfold check_0072a0012f50_49 reached
  decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第四十条（节选）　本规定自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aaa49c3aa5b6_40 := reached 20100501
theorem rule_aaa49c3aa5b6_40 (d : Nat) (h : check_aaa49c3aa5b6_40 d) (later : Nat) (le : d ≤ later) :
    check_aaa49c3aa5b6_40 later := reached_later h le
example : ¬ check_aaa49c3aa5b6_40 20100430 ∧ check_aaa49c3aa5b6_40 20100501 := by
  unfold check_aaa49c3aa5b6_40 reached
  decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第五十六条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_802428894222_56 := reached 20190901
theorem rule_802428894222_56 (d : Nat) (h : check_802428894222_56 d) (later : Nat) (le : d ≤ later) :
    check_802428894222_56 later := reached_later h le
example : ¬ check_802428894222_56 20190831 ∧ check_802428894222_56 20190901 := by
  unfold check_802428894222_56 reached
  decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第九十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8eaa158c8689_92 := reached 20210501
theorem rule_8eaa158c8689_92 (d : Nat) (h : check_8eaa158c8689_92 d) (later : Nat) (le : d ≤ later) :
    check_8eaa158c8689_92 later := reached_later h le
example : ¬ check_8eaa158c8689_92 20210430 ∧ check_8eaa158c8689_92 20210501 := by
  unfold check_8eaa158c8689_92 reached
  decide

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第三十一条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e90c60df0fb_31 := reached 20071101
theorem rule_9e90c60df0fb_31 (d : Nat) (h : check_9e90c60df0fb_31 d) (later : Nat) (le : d ≤ later) :
    check_9e90c60df0fb_31 later := reached_later h le
example : ¬ check_9e90c60df0fb_31 20071031 ∧ check_9e90c60df0fb_31 20071101 := by
  unfold check_9e90c60df0fb_31 reached
  decide

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第十二条（节选）　本规定自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6e3c9b6baa3_12 := reached 20200901
theorem rule_c6e3c9b6baa3_12 (d : Nat) (h : check_c6e3c9b6baa3_12 d) (later : Nat) (le : d ≤ later) :
    check_c6e3c9b6baa3_12 later := reached_later h le
example : ¬ check_c6e3c9b6baa3_12 20200831 ∧ check_c6e3c9b6baa3_12 20200901 := by
  unfold check_c6e3c9b6baa3_12 reached
  decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第二十条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d320533aa587_20 := reached 20140301
theorem rule_d320533aa587_20 (d : Nat) (h : check_d320533aa587_20 d) (later : Nat) (le : d ≤ later) :
    check_d320533aa587_20 later := reached_later h le
example : ¬ check_d320533aa587_20 20140228 ∧ check_d320533aa587_20 20140301 := by
  unfold check_d320533aa587_20 reached
  decide

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第四十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f178e0000861_40 := reached 20260101
theorem rule_f178e0000861_40 (d : Nat) (h : check_f178e0000861_40 d) (later : Nat) (le : d ≤ later) :
    check_f178e0000861_40 later := reached_later h le
example : ¬ check_f178e0000861_40 20251231 ∧ check_f178e0000861_40 20260101 := by
  unfold check_f178e0000861_40 reached
  decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十九条（节选）　本条例自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b4a8b7eb0a5_59 := reached 20151101
theorem rule_7b4a8b7eb0a5_59 (d : Nat) (h : check_7b4a8b7eb0a5_59 d) (later : Nat) (le : d ≤ later) :
    check_7b4a8b7eb0a5_59 later := reached_later h le
example : ¬ check_7b4a8b7eb0a5_59 20151031 ∧ check_7b4a8b7eb0a5_59 20151101 := by
  unfold check_7b4a8b7eb0a5_59 reached
  decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第六十九条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d42550b1628a_69 := reached 20140901
theorem rule_d42550b1628a_69 (d : Nat) (h : check_d42550b1628a_69 d) (later : Nat) (le : d ≤ later) :
    check_d42550b1628a_69 later := reached_later h le
example : ¬ check_d42550b1628a_69 20140831 ∧ check_d42550b1628a_69 20140901 := by
  unfold check_d42550b1628a_69 reached
  decide

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e96743a807c9_17 (published day : Nat) := reached published day
theorem rule_e96743a807c9_17 (published d later : Nat) (h : check_e96743a807c9_17 published d) (le : d ≤ later) :
    check_e96743a807c9_17 published later := reached_later h le
example : ¬ check_e96743a807c9_17 20240229 20240228 := by
  unfold check_e96743a807c9_17 reached
  decide
example : check_e96743a807c9_17 20240229 20240229 ∧ check_e96743a807c9_17 20240229 20240301 := by
  unfold check_e96743a807c9_17 reached
  decide

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三十五条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7aa265ed432_35 := reached 20121101
theorem rule_c7aa265ed432_35 (d : Nat) (h : check_c7aa265ed432_35 d) (later : Nat) (le : d ≤ later) :
    check_c7aa265ed432_35 later := reached_later h le
example : ¬ check_c7aa265ed432_35 20121031 ∧ check_c7aa265ed432_35 20121101 := by
  unfold check_c7aa265ed432_35 reached
  decide

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第二十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17611a428358_24 (published day : Nat) := reached published day
theorem rule_17611a428358_24 (published d later : Nat) (h : check_17611a428358_24 published d) (le : d ≤ later) :
    check_17611a428358_24 published later := reached_later h le
example : ¬ check_17611a428358_24 20240229 20240228 := by
  unfold check_17611a428358_24 reached
  decide
example : check_17611a428358_24 20240229 20240229 ∧ check_17611a428358_24 20240229 20240301 := by
  unfold check_17611a428358_24 reached
  decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第五十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6efe121ab1a_52 := reached 20200101
theorem rule_b6efe121ab1a_52 (d : Nat) (h : check_b6efe121ab1a_52 d) (later : Nat) (le : d ≤ later) :
    check_b6efe121ab1a_52 later := reached_later h le
example : ¬ check_b6efe121ab1a_52 20191231 ∧ check_b6efe121ab1a_52 20200101 := by
  unfold check_b6efe121ab1a_52 reached
  decide

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十六条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4cb8e30f921_36 := reached 20141101
theorem rule_a4cb8e30f921_36 (d : Nat) (h : check_a4cb8e30f921_36 d) (later : Nat) (le : d ≤ later) :
    check_a4cb8e30f921_36 later := reached_later h le
example : ¬ check_a4cb8e30f921_36 20141031 ∧ check_a4cb8e30f921_36 20141101 := by
  unfold check_a4cb8e30f921_36 reached
  decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_018cd44129b4_48 := reached 20220101
theorem rule_018cd44129b4_48 (d : Nat) (h : check_018cd44129b4_48 d) (later : Nat) (le : d ≤ later) :
    check_018cd44129b4_48 later := reached_later h le
example : ¬ check_018cd44129b4_48 20211231 ∧ check_018cd44129b4_48 20220101 := by
  unfold check_018cd44129b4_48 reached
  decide

end LocalLaw.Supplement
