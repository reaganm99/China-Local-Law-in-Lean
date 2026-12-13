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

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二十四条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12f93dcd5b03_24 := reached 20090101
theorem rule_12f93dcd5b03_24 (d : Nat) (h : check_12f93dcd5b03_24 d) (later : Nat) (le : d ≤ later) :
    check_12f93dcd5b03_24 later := reached_later h le
example : ¬ check_12f93dcd5b03_24 20081231 ∧ check_12f93dcd5b03_24 20090101 := by
  unfold check_12f93dcd5b03_24 reached
  decide

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第二十条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c92b2b524862_20 := reached 20060501
theorem rule_c92b2b524862_20 (d : Nat) (h : check_c92b2b524862_20 d) (later : Nat) (le : d ≤ later) :
    check_c92b2b524862_20 later := reached_later h le
example : ¬ check_c92b2b524862_20 20060430 ∧ check_c92b2b524862_20 20060501 := by
  unfold check_c92b2b524862_20 reached
  decide

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97021d2cfcef_40 (published day : Nat) := reached published day
theorem rule_97021d2cfcef_40 (published d later : Nat) (h : check_97021d2cfcef_40 published d) (le : d ≤ later) :
    check_97021d2cfcef_40 published later := reached_later h le
example : ¬ check_97021d2cfcef_40 20240229 20240228 := by
  unfold check_97021d2cfcef_40 reached
  decide
example : check_97021d2cfcef_40 20240229 20240229 ∧ check_97021d2cfcef_40 20240229 20240301 := by
  unfold check_97021d2cfcef_40 reached
  decide

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aaf19dfc6b17_29 (published day : Nat) := reached published day
theorem rule_aaf19dfc6b17_29 (published d later : Nat) (h : check_aaf19dfc6b17_29 published d) (le : d ≤ later) :
    check_aaf19dfc6b17_29 published later := reached_later h le
example : ¬ check_aaf19dfc6b17_29 20240229 20240228 := by
  unfold check_aaf19dfc6b17_29 reached
  decide
example : check_aaf19dfc6b17_29 20240229 20240229 ∧ check_aaf19dfc6b17_29 20240229 20240301 := by
  unfold check_aaf19dfc6b17_29 reached
  decide

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第三十条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_459260f1d5f9_30 := reached 20040101
theorem rule_459260f1d5f9_30 (d : Nat) (h : check_459260f1d5f9_30 d) (later : Nat) (le : d ≤ later) :
    check_459260f1d5f9_30 later := reached_later h le
example : ¬ check_459260f1d5f9_30 20031231 ∧ check_459260f1d5f9_30 20040101 := by
  unfold check_459260f1d5f9_30 reached
  decide

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a89cd1c9031c_41 (published day : Nat) := reached published day
theorem rule_a89cd1c9031c_41 (published d later : Nat) (h : check_a89cd1c9031c_41 published d) (le : d ≤ later) :
    check_a89cd1c9031c_41 published later := reached_later h le
example : ¬ check_a89cd1c9031c_41 20240229 20240228 := by
  unfold check_a89cd1c9031c_41 reached
  decide
example : check_a89cd1c9031c_41 20240229 20240229 ∧ check_a89cd1c9031c_41 20240229 20240301 := by
  unfold check_a89cd1c9031c_41 reached
  decide

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_254a9fbecb2d_36 (published day : Nat) := reached published day
theorem rule_254a9fbecb2d_36 (published d later : Nat) (h : check_254a9fbecb2d_36 published d) (le : d ≤ later) :
    check_254a9fbecb2d_36 published later := reached_later h le
example : ¬ check_254a9fbecb2d_36 20240229 20240228 := by
  unfold check_254a9fbecb2d_36 reached
  decide
example : check_254a9fbecb2d_36 20240229 20240229 ∧ check_254a9fbecb2d_36 20240229 20240301 := by
  unfold check_254a9fbecb2d_36 reached
  decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十六条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_059b6c9e0ed7_36 := reached 20150601
theorem rule_059b6c9e0ed7_36 (d : Nat) (h : check_059b6c9e0ed7_36 d) (later : Nat) (le : d ≤ later) :
    check_059b6c9e0ed7_36 later := reached_later h le
example : ¬ check_059b6c9e0ed7_36 20150531 ∧ check_059b6c9e0ed7_36 20150601 := by
  unfold check_059b6c9e0ed7_36 reached
  decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第九十八条（节选）　本条例自2022年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4d71d310d83_98 := reached 20220401
theorem rule_b4d71d310d83_98 (d : Nat) (h : check_b4d71d310d83_98 d) (later : Nat) (le : d ≤ later) :
    check_b4d71d310d83_98 later := reached_later h le
example : ¬ check_b4d71d310d83_98 20220331 ∧ check_b4d71d310d83_98 20220401 := by
  unfold check_b4d71d310d83_98 reached
  decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第三十三条（节选）　本条例自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ffaadf3ac04_33 := reached 19951001
theorem rule_9ffaadf3ac04_33 (d : Nat) (h : check_9ffaadf3ac04_33 d) (later : Nat) (le : d ≤ later) :
    check_9ffaadf3ac04_33 later := reached_later h le
example : ¬ check_9ffaadf3ac04_33 19950930 ∧ check_9ffaadf3ac04_33 19951001 := by
  unfold check_9ffaadf3ac04_33 reached
  decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第五十条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a34b440c0dd_50 := reached 20230701
theorem rule_6a34b440c0dd_50 (d : Nat) (h : check_6a34b440c0dd_50 d) (later : Nat) (le : d ≤ later) :
    check_6a34b440c0dd_50 later := reached_later h le
example : ¬ check_6a34b440c0dd_50 20230630 ∧ check_6a34b440c0dd_50 20230701 := by
  unfold check_6a34b440c0dd_50 reached
  decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第四十三条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee8ab006d478_43 := reached 20070601
theorem rule_ee8ab006d478_43 (d : Nat) (h : check_ee8ab006d478_43 d) (later : Nat) (le : d ≤ later) :
    check_ee8ab006d478_43 later := reached_later h le
example : ¬ check_ee8ab006d478_43 20070531 ∧ check_ee8ab006d478_43 20070601 := by
  unfold check_ee8ab006d478_43 reached
  decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第四十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26dac7a75827_47 := reached 20120101
theorem rule_26dac7a75827_47 (d : Nat) (h : check_26dac7a75827_47 d) (later : Nat) (le : d ≤ later) :
    check_26dac7a75827_47 later := reached_later h le
example : ¬ check_26dac7a75827_47 20111231 ∧ check_26dac7a75827_47 20120101 := by
  unfold check_26dac7a75827_47 reached
  decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第四十五条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c395085d9ab_45 := reached 20050701
theorem rule_0c395085d9ab_45 (d : Nat) (h : check_0c395085d9ab_45 d) (later : Nat) (le : d ≤ later) :
    check_0c395085d9ab_45 later := reached_later h le
example : ¬ check_0c395085d9ab_45 20050630 ∧ check_0c395085d9ab_45 20050701 := by
  unfold check_0c395085d9ab_45 reached
  decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第五十三条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b35da58f37a_53 := reached 20200601
theorem rule_7b35da58f37a_53 (d : Nat) (h : check_7b35da58f37a_53 d) (later : Nat) (le : d ≤ later) :
    check_7b35da58f37a_53 later := reached_later h le
example : ¬ check_7b35da58f37a_53 20200531 ∧ check_7b35da58f37a_53 20200601 := by
  unfold check_7b35da58f37a_53 reached
  decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第三十三条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c123555cc00_33 := reached 20051101
theorem rule_4c123555cc00_33 (d : Nat) (h : check_4c123555cc00_33 d) (later : Nat) (le : d ≤ later) :
    check_4c123555cc00_33 later := reached_later h le
example : ¬ check_4c123555cc00_33 20051031 ∧ check_4c123555cc00_33 20051101 := by
  unfold check_4c123555cc00_33 reached
  decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6b6ef9adba5_38 (published day : Nat) := reached published day
theorem rule_c6b6ef9adba5_38 (published d later : Nat) (h : check_c6b6ef9adba5_38 published d) (le : d ≤ later) :
    check_c6b6ef9adba5_38 published later := reached_later h le
example : ¬ check_c6b6ef9adba5_38 20240229 20240228 := by
  unfold check_c6b6ef9adba5_38 reached
  decide
example : check_c6b6ef9adba5_38 20240229 20240229 ∧ check_c6b6ef9adba5_38 20240229 20240301 := by
  unfold check_c6b6ef9adba5_38 reached
  decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第四十七条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3235b669d0ec_47 := reached 20130101
theorem rule_3235b669d0ec_47 (d : Nat) (h : check_3235b669d0ec_47 d) (later : Nat) (le : d ≤ later) :
    check_3235b669d0ec_47 later := reached_later h le
example : ¬ check_3235b669d0ec_47 20121231 ∧ check_3235b669d0ec_47 20130101 := by
  unfold check_3235b669d0ec_47 reached
  decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六十五条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff1c158752a9_65 := reached 20170701
theorem rule_ff1c158752a9_65 (d : Nat) (h : check_ff1c158752a9_65 d) (later : Nat) (le : d ≤ later) :
    check_ff1c158752a9_65 later := reached_later h le
example : ¬ check_ff1c158752a9_65 20170630 ∧ check_ff1c158752a9_65 20170701 := by
  unfold check_ff1c158752a9_65 reached
  decide

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3009c9eba3c9_30 (published day : Nat) := reached published day
theorem rule_3009c9eba3c9_30 (published d later : Nat) (h : check_3009c9eba3c9_30 published d) (le : d ≤ later) :
    check_3009c9eba3c9_30 published later := reached_later h le
example : ¬ check_3009c9eba3c9_30 20240229 20240228 := by
  unfold check_3009c9eba3c9_30 reached
  decide
example : check_3009c9eba3c9_30 20240229 20240229 ∧ check_3009c9eba3c9_30 20240229 20240301 := by
  unfold check_3009c9eba3c9_30 reached
  decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第七十二条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3a1bd18e58b_72 := reached 20211201
theorem rule_b3a1bd18e58b_72 (d : Nat) (h : check_b3a1bd18e58b_72 d) (later : Nat) (le : d ≤ later) :
    check_b3a1bd18e58b_72 later := reached_later h le
example : ¬ check_b3a1bd18e58b_72 20211130 ∧ check_b3a1bd18e58b_72 20211201 := by
  unfold check_b3a1bd18e58b_72 reached
  decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第四十四条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0863ea7d5ca_44 := reached 20200501
theorem rule_f0863ea7d5ca_44 (d : Nat) (h : check_f0863ea7d5ca_44 d) (later : Nat) (le : d ≤ later) :
    check_f0863ea7d5ca_44 later := reached_later h le
example : ¬ check_f0863ea7d5ca_44 20200430 ∧ check_f0863ea7d5ca_44 20200501 := by
  unfold check_f0863ea7d5ca_44 reached
  decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第六十二条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2106932b6914_62 := reached 20160101
theorem rule_2106932b6914_62 (d : Nat) (h : check_2106932b6914_62 d) (later : Nat) (le : d ≤ later) :
    check_2106932b6914_62 later := reached_later h le
example : ¬ check_2106932b6914_62 20151231 ∧ check_2106932b6914_62 20160101 := by
  unfold check_2106932b6914_62 reached
  decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第六十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32273f68a95a_65 := reached 20160701
theorem rule_32273f68a95a_65 (d : Nat) (h : check_32273f68a95a_65 d) (later : Nat) (le : d ≤ later) :
    check_32273f68a95a_65 later := reached_later h le
example : ¬ check_32273f68a95a_65 20160630 ∧ check_32273f68a95a_65 20160701 := by
  unfold check_32273f68a95a_65 reached
  decide

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第五十条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fec29b3729d_50 := reached 20120701
theorem rule_7fec29b3729d_50 (d : Nat) (h : check_7fec29b3729d_50 d) (later : Nat) (le : d ≤ later) :
    check_7fec29b3729d_50 later := reached_later h le
example : ¬ check_7fec29b3729d_50 20120630 ∧ check_7fec29b3729d_50 20120701 := by
  unfold check_7fec29b3729d_50 reached
  decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十八条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0bbd11e06a9_48 := reached 20040101
theorem rule_d0bbd11e06a9_48 (d : Nat) (h : check_d0bbd11e06a9_48 d) (later : Nat) (le : d ≤ later) :
    check_d0bbd11e06a9_48 later := reached_later h le
example : ¬ check_d0bbd11e06a9_48 20031231 ∧ check_d0bbd11e06a9_48 20040101 := by
  unfold check_d0bbd11e06a9_48 reached
  decide

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_674c77bc9eb8_29 (published day : Nat) := reached published day
theorem rule_674c77bc9eb8_29 (published d later : Nat) (h : check_674c77bc9eb8_29 published d) (le : d ≤ later) :
    check_674c77bc9eb8_29 published later := reached_later h le
example : ¬ check_674c77bc9eb8_29 20240229 20240228 := by
  unfold check_674c77bc9eb8_29 reached
  decide
example : check_674c77bc9eb8_29 20240229 20240229 ∧ check_674c77bc9eb8_29 20240229 20240301 := by
  unfold check_674c77bc9eb8_29 reached
  decide

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第三十条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_832f856add25_30 := reached 20070101
theorem rule_832f856add25_30 (d : Nat) (h : check_832f856add25_30 d) (later : Nat) (le : d ≤ later) :
    check_832f856add25_30 later := reached_later h le
example : ¬ check_832f856add25_30 20061231 ∧ check_832f856add25_30 20070101 := by
  unfold check_832f856add25_30 reached
  decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七十四条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df9634484fae_74 := reached 20130701
theorem rule_df9634484fae_74 (d : Nat) (h : check_df9634484fae_74 d) (later : Nat) (le : d ≤ later) :
    check_df9634484fae_74 later := reached_later h le
example : ¬ check_df9634484fae_74 20130630 ∧ check_df9634484fae_74 20130701 := by
  unfold check_df9634484fae_74 reached
  decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第五十五条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9814042bbfa_55 := reached 20160501
theorem rule_d9814042bbfa_55 (d : Nat) (h : check_d9814042bbfa_55 d) (later : Nat) (le : d ≤ later) :
    check_d9814042bbfa_55 later := reached_later h le
example : ¬ check_d9814042bbfa_55 20160430 ∧ check_d9814042bbfa_55 20160501 := by
  unfold check_d9814042bbfa_55 reached
  decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第三十五条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_645e77e2a964_35 := reached 20180601
theorem rule_645e77e2a964_35 (d : Nat) (h : check_645e77e2a964_35 d) (later : Nat) (le : d ≤ later) :
    check_645e77e2a964_35 later := reached_later h le
example : ¬ check_645e77e2a964_35 20180531 ∧ check_645e77e2a964_35 20180601 := by
  unfold check_645e77e2a964_35 reached
  decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第五十四条（节选）　本条例自2026年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c9aab94460e_54 := reached 20260601
theorem rule_1c9aab94460e_54 (d : Nat) (h : check_1c9aab94460e_54 d) (later : Nat) (le : d ≤ later) :
    check_1c9aab94460e_54 later := reached_later h le
example : ¬ check_1c9aab94460e_54 20260531 ∧ check_1c9aab94460e_54 20260601 := by
  unfold check_1c9aab94460e_54 reached
  decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第四十条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d7238f19493_40 := reached 20101001
theorem rule_8d7238f19493_40 (d : Nat) (h : check_8d7238f19493_40 d) (later : Nat) (le : d ≤ later) :
    check_8d7238f19493_40 later := reached_later h le
example : ¬ check_8d7238f19493_40 20100930 ∧ check_8d7238f19493_40 20101001 := by
  unfold check_8d7238f19493_40 reached
  decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_985123821291_23 (published day : Nat) := reached published day
theorem rule_985123821291_23 (published d later : Nat) (h : check_985123821291_23 published d) (le : d ≤ later) :
    check_985123821291_23 published later := reached_later h le
example : ¬ check_985123821291_23 20240229 20240228 := by
  unfold check_985123821291_23 reached
  decide
example : check_985123821291_23 20240229 20240229 ∧ check_985123821291_23 20240229 20240301 := by
  unfold check_985123821291_23 reached
  decide

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第二十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3bba3643b31_24 := reached 20220301
theorem rule_d3bba3643b31_24 (d : Nat) (h : check_d3bba3643b31_24 d) (later : Nat) (le : d ≤ later) :
    check_d3bba3643b31_24 later := reached_later h le
example : ¬ check_d3bba3643b31_24 20220228 ∧ check_d3bba3643b31_24 20220301 := by
  unfold check_d3bba3643b31_24 reached
  decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第四十三条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c76c2ac3b521_43 := reached 20170701
theorem rule_c76c2ac3b521_43 (d : Nat) (h : check_c76c2ac3b521_43 d) (later : Nat) (le : d ≤ later) :
    check_c76c2ac3b521_43 later := reached_later h le
example : ¬ check_c76c2ac3b521_43 20170630 ∧ check_c76c2ac3b521_43 20170701 := by
  unfold check_c76c2ac3b521_43 reached
  decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第二十九条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d78dbc6c625a_29 := reached 20080101
theorem rule_d78dbc6c625a_29 (d : Nat) (h : check_d78dbc6c625a_29 d) (later : Nat) (le : d ≤ later) :
    check_d78dbc6c625a_29 later := reached_later h le
example : ¬ check_d78dbc6c625a_29 20071231 ∧ check_d78dbc6c625a_29 20080101 := by
  unfold check_d78dbc6c625a_29 reached
  decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第三十条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0620c51a80d2_30 := reached 20090601
theorem rule_0620c51a80d2_30 (d : Nat) (h : check_0620c51a80d2_30 d) (later : Nat) (le : d ≤ later) :
    check_0620c51a80d2_30 later := reached_later h le
example : ¬ check_0620c51a80d2_30 20090531 ∧ check_0620c51a80d2_30 20090601 := by
  unfold check_0620c51a80d2_30 reached
  decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第三十四条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3973bc4a6843_34 := reached 20110501
theorem rule_3973bc4a6843_34 (d : Nat) (h : check_3973bc4a6843_34 d) (later : Nat) (le : d ≤ later) :
    check_3973bc4a6843_34 later := reached_later h le
example : ¬ check_3973bc4a6843_34 20110430 ∧ check_3973bc4a6843_34 20110501 := by
  unfold check_3973bc4a6843_34 reached
  decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第三十二条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9bcf2b6665a_32 := reached 20050101
theorem rule_f9bcf2b6665a_32 (d : Nat) (h : check_f9bcf2b6665a_32 d) (later : Nat) (le : d ≤ later) :
    check_f9bcf2b6665a_32 later := reached_later h le
example : ¬ check_f9bcf2b6665a_32 20041231 ∧ check_f9bcf2b6665a_32 20050101 := by
  unfold check_f9bcf2b6665a_32 reached
  decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十五条（节选）　本条例自1997年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cae32e0732e_45 := reached 19970901
theorem rule_3cae32e0732e_45 (d : Nat) (h : check_3cae32e0732e_45 d) (later : Nat) (le : d ≤ later) :
    check_3cae32e0732e_45 later := reached_later h le
example : ¬ check_3cae32e0732e_45 19970831 ∧ check_3cae32e0732e_45 19970901 := by
  unfold check_3cae32e0732e_45 reached
  decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第三十三条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75aea8d96bfc_33 := reached 20030101
theorem rule_75aea8d96bfc_33 (d : Nat) (h : check_75aea8d96bfc_33 d) (later : Nat) (le : d ≤ later) :
    check_75aea8d96bfc_33 later := reached_later h le
example : ¬ check_75aea8d96bfc_33 20021231 ∧ check_75aea8d96bfc_33 20030101 := by
  unfold check_75aea8d96bfc_33 reached
  decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第四十条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ee3c60b51c1_40 := reached 20070101
theorem rule_3ee3c60b51c1_40 (d : Nat) (h : check_3ee3c60b51c1_40 d) (later : Nat) (le : d ≤ later) :
    check_3ee3c60b51c1_40 later := reached_later h le
example : ¬ check_3ee3c60b51c1_40 20061231 ∧ check_3ee3c60b51c1_40 20070101 := by
  unfold check_3ee3c60b51c1_40 reached
  decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第三十五条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8699ace607c4_35 := reached 20100301
theorem rule_8699ace607c4_35 (d : Nat) (h : check_8699ace607c4_35 d) (later : Nat) (le : d ≤ later) :
    check_8699ace607c4_35 later := reached_later h le
example : ¬ check_8699ace607c4_35 20100228 ∧ check_8699ace607c4_35 20100301 := by
  unfold check_8699ace607c4_35 reached
  decide

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十八条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_684860845023_38 := reached 19981001
theorem rule_684860845023_38 (d : Nat) (h : check_684860845023_38 d) (later : Nat) (le : d ≤ later) :
    check_684860845023_38 later := reached_later h le
example : ¬ check_684860845023_38 19980930 ∧ check_684860845023_38 19981001 := by
  unfold check_684860845023_38 reached
  decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第四十条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b613b7f200e_40 := reached 20191001
theorem rule_4b613b7f200e_40 (d : Nat) (h : check_4b613b7f200e_40 d) (later : Nat) (le : d ≤ later) :
    check_4b613b7f200e_40 later := reached_later h le
example : ¬ check_4b613b7f200e_40 20190930 ∧ check_4b613b7f200e_40 20191001 := by
  unfold check_4b613b7f200e_40 reached
  decide

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十九条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad434c1bc0a2_29 := reached 20100601
theorem rule_ad434c1bc0a2_29 (d : Nat) (h : check_ad434c1bc0a2_29 d) (later : Nat) (le : d ≤ later) :
    check_ad434c1bc0a2_29 later := reached_later h le
example : ¬ check_ad434c1bc0a2_29 20100531 ∧ check_ad434c1bc0a2_29 20100601 := by
  unfold check_ad434c1bc0a2_29 reached
  decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第六十一条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96e9ff15fea7_61 := reached 20140501
theorem rule_96e9ff15fea7_61 (d : Nat) (h : check_96e9ff15fea7_61 d) (later : Nat) (le : d ≤ later) :
    check_96e9ff15fea7_61 later := reached_later h le
example : ¬ check_96e9ff15fea7_61 20140430 ∧ check_96e9ff15fea7_61 20140501 := by
  unfold check_96e9ff15fea7_61 reached
  decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第二十九条（节选）　本条例自2007年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6189c2d16e07_29 := reached 20070401
theorem rule_6189c2d16e07_29 (d : Nat) (h : check_6189c2d16e07_29 d) (later : Nat) (le : d ≤ later) :
    check_6189c2d16e07_29 later := reached_later h le
example : ¬ check_6189c2d16e07_29 20070331 ∧ check_6189c2d16e07_29 20070401 := by
  unfold check_6189c2d16e07_29 reached
  decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第三十三条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34e2718ac47e_33 := reached 20130301
theorem rule_34e2718ac47e_33 (d : Nat) (h : check_34e2718ac47e_33 d) (later : Nat) (le : d ≤ later) :
    check_34e2718ac47e_33 later := reached_later h le
example : ¬ check_34e2718ac47e_33 20130228 ∧ check_34e2718ac47e_33 20130301 := by
  unfold check_34e2718ac47e_33 reached
  decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第三十六条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_786be5bc8a2a_36 := reached 20140501
theorem rule_786be5bc8a2a_36 (d : Nat) (h : check_786be5bc8a2a_36 d) (later : Nat) (le : d ≤ later) :
    check_786be5bc8a2a_36 later := reached_later h le
example : ¬ check_786be5bc8a2a_36 20140430 ∧ check_786be5bc8a2a_36 20140501 := by
  unfold check_786be5bc8a2a_36 reached
  decide

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六十五条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_934c12544aa9_65 := reached 20250601
theorem rule_934c12544aa9_65 (d : Nat) (h : check_934c12544aa9_65 d) (later : Nat) (le : d ≤ later) :
    check_934c12544aa9_65 later := reached_later h le
example : ¬ check_934c12544aa9_65 20250531 ∧ check_934c12544aa9_65 20250601 := by
  unfold check_934c12544aa9_65 reached
  decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第五十条（节选）　本条例自2006年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37398e1d1bef_50 := reached 20060401
theorem rule_37398e1d1bef_50 (d : Nat) (h : check_37398e1d1bef_50 d) (later : Nat) (le : d ≤ later) :
    check_37398e1d1bef_50 later := reached_later h le
example : ¬ check_37398e1d1bef_50 20060331 ∧ check_37398e1d1bef_50 20060401 := by
  unfold check_37398e1d1bef_50 reached
  decide

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第三十三条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6d7483ef278_33 := reached 20150301
theorem rule_c6d7483ef278_33 (d : Nat) (h : check_c6d7483ef278_33 d) (later : Nat) (le : d ≤ later) :
    check_c6d7483ef278_33 later := reached_later h le
example : ¬ check_c6d7483ef278_33 20150228 ∧ check_c6d7483ef278_33 20150301 := by
  unfold check_c6d7483ef278_33 reached
  decide

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十七条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e16403980e23_27 := reached 20090301
theorem rule_e16403980e23_27 (d : Nat) (h : check_e16403980e23_27 d) (later : Nat) (le : d ≤ later) :
    check_e16403980e23_27 later := reached_later h le
example : ¬ check_e16403980e23_27 20090228 ∧ check_e16403980e23_27 20090301 := by
  unfold check_e16403980e23_27 reached
  decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第四十九条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1787aa1f89ec_49 := reached 20100301
theorem rule_1787aa1f89ec_49 (d : Nat) (h : check_1787aa1f89ec_49 d) (later : Nat) (le : d ≤ later) :
    check_1787aa1f89ec_49 later := reached_later h le
example : ¬ check_1787aa1f89ec_49 20100228 ∧ check_1787aa1f89ec_49 20100301 := by
  unfold check_1787aa1f89ec_49 reached
  decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第五十四条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28c97f0a803d_54 := reached 20050701
theorem rule_28c97f0a803d_54 (d : Nat) (h : check_28c97f0a803d_54 d) (later : Nat) (le : d ≤ later) :
    check_28c97f0a803d_54 later := reached_later h le
example : ¬ check_28c97f0a803d_54 20050630 ∧ check_28c97f0a803d_54 20050701 := by
  unfold check_28c97f0a803d_54 reached
  decide

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第二十三条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b3b24247644_23 := reached 20030101
theorem rule_9b3b24247644_23 (d : Nat) (h : check_9b3b24247644_23 d) (later : Nat) (le : d ≤ later) :
    check_9b3b24247644_23 later := reached_later h le
example : ¬ check_9b3b24247644_23 20021231 ∧ check_9b3b24247644_23 20030101 := by
  unfold check_9b3b24247644_23 reached
  decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第三十九条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80df588a594a_39 := reached 20010101
theorem rule_80df588a594a_39 (d : Nat) (h : check_80df588a594a_39 d) (later : Nat) (le : d ≤ later) :
    check_80df588a594a_39 later := reached_later h le
example : ¬ check_80df588a594a_39 20001231 ∧ check_80df588a594a_39 20010101 := by
  unfold check_80df588a594a_39 reached
  decide

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第二十三条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a390109c28f6_23 := reached 20070101
theorem rule_a390109c28f6_23 (d : Nat) (h : check_a390109c28f6_23 d) (later : Nat) (le : d ≤ later) :
    check_a390109c28f6_23 later := reached_later h le
example : ¬ check_a390109c28f6_23 20061231 ∧ check_a390109c28f6_23 20070101 := by
  unfold check_a390109c28f6_23 reached
  decide

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第三十二条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_434b2668630b_32 := reached 20150501
theorem rule_434b2668630b_32 (d : Nat) (h : check_434b2668630b_32 d) (later : Nat) (le : d ≤ later) :
    check_434b2668630b_32 later := reached_later h le
example : ¬ check_434b2668630b_32 20150430 ∧ check_434b2668630b_32 20150501 := by
  unfold check_434b2668630b_32 reached
  decide

end LocalLaw.Supplement
