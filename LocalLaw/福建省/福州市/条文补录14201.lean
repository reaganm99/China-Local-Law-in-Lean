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

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de36b2fe3259_35 (published day : Nat) := reached published day
theorem rule_de36b2fe3259_35 (published d later : Nat) (h : check_de36b2fe3259_35 published d) (le : d ≤ later) :
    check_de36b2fe3259_35 published later := reached_later h le
example : ¬ check_de36b2fe3259_35 20240229 20240228 := by
  unfold check_de36b2fe3259_35 reached
  decide
example : check_de36b2fe3259_35 20240229 20240229 ∧ check_de36b2fe3259_35 20240229 20240301 := by
  unfold check_de36b2fe3259_35 reached
  decide

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第二十二条（节选）　本规定自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d30c9db2523d_22 := reached 20090101
theorem rule_d30c9db2523d_22 (d : Nat) (h : check_d30c9db2523d_22 d) (later : Nat) (le : d ≤ later) :
    check_d30c9db2523d_22 later := reached_later h le
example : ¬ check_d30c9db2523d_22 20081231 ∧ check_d30c9db2523d_22 20090101 := by
  unfold check_d30c9db2523d_22 reached
  decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第三十四条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a35e949f4005_34 := reached 20060101
theorem rule_a35e949f4005_34 (d : Nat) (h : check_a35e949f4005_34 d) (later : Nat) (le : d ≤ later) :
    check_a35e949f4005_34 later := reached_later h le
example : ¬ check_a35e949f4005_34 20051231 ∧ check_a35e949f4005_34 20060101 := by
  unfold check_a35e949f4005_34 reached
  decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a18f0e06cd7_72 (published day : Nat) := reached published day
theorem rule_9a18f0e06cd7_72 (published d later : Nat) (h : check_9a18f0e06cd7_72 published d) (le : d ≤ later) :
    check_9a18f0e06cd7_72 published later := reached_later h le
example : ¬ check_9a18f0e06cd7_72 20240229 20240228 := by
  unfold check_9a18f0e06cd7_72 reached
  decide
example : check_9a18f0e06cd7_72 20240229 20240229 ∧ check_9a18f0e06cd7_72 20240229 20240301 := by
  unfold check_9a18f0e06cd7_72 reached
  decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十九条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06b594e3f5ab_29 := reached 20131201
theorem rule_06b594e3f5ab_29 (d : Nat) (h : check_06b594e3f5ab_29 d) (later : Nat) (le : d ≤ later) :
    check_06b594e3f5ab_29 later := reached_later h le
example : ¬ check_06b594e3f5ab_29 20131130 ∧ check_06b594e3f5ab_29 20131201 := by
  unfold check_06b594e3f5ab_29 reached
  decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第二十六条（节选）　本办法自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71a1000ee845_26 := reached 20031101
theorem rule_71a1000ee845_26 (d : Nat) (h : check_71a1000ee845_26 d) (later : Nat) (le : d ≤ later) :
    check_71a1000ee845_26 later := reached_later h le
example : ¬ check_71a1000ee845_26 20031031 ∧ check_71a1000ee845_26 20031101 := by
  unfold check_71a1000ee845_26 reached
  decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89354d4785b3_67 (published day : Nat) := reached published day
theorem rule_89354d4785b3_67 (published d later : Nat) (h : check_89354d4785b3_67 published d) (le : d ≤ later) :
    check_89354d4785b3_67 published later := reached_later h le
example : ¬ check_89354d4785b3_67 20240229 20240228 := by
  unfold check_89354d4785b3_67 reached
  decide
example : check_89354d4785b3_67 20240229 20240229 ∧ check_89354d4785b3_67 20240229 20240301 := by
  unfold check_89354d4785b3_67 reached
  decide

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1979440c2432_16 (published day : Nat) := reached published day
theorem rule_1979440c2432_16 (published d later : Nat) (h : check_1979440c2432_16 published d) (le : d ≤ later) :
    check_1979440c2432_16 published later := reached_later h le
example : ¬ check_1979440c2432_16 20240229 20240228 := by
  unfold check_1979440c2432_16 reached
  decide
example : check_1979440c2432_16 20240229 20240229 ∧ check_1979440c2432_16 20240229 20240301 := by
  unfold check_1979440c2432_16 reached
  decide

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十六条（节选）　本规定自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03b79c1e8901_36 := reached 20060601
theorem rule_03b79c1e8901_36 (d : Nat) (h : check_03b79c1e8901_36 d) (later : Nat) (le : d ≤ later) :
    check_03b79c1e8901_36 later := reached_later h le
example : ¬ check_03b79c1e8901_36 20060531 ∧ check_03b79c1e8901_36 20060601 := by
  unfold check_03b79c1e8901_36 reached
  decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第二十一条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c628b85c2c8b_21 := reached 20150801
theorem rule_c628b85c2c8b_21 (d : Nat) (h : check_c628b85c2c8b_21 d) (later : Nat) (le : d ≤ later) :
    check_c628b85c2c8b_21 later := reached_later h le
example : ¬ check_c628b85c2c8b_21 20150731 ∧ check_c628b85c2c8b_21 20150801 := by
  unfold check_c628b85c2c8b_21 reached
  decide

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第二十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10ebe3a58610_22 (published day : Nat) := reached published day
theorem rule_10ebe3a58610_22 (published d later : Nat) (h : check_10ebe3a58610_22 published d) (le : d ≤ later) :
    check_10ebe3a58610_22 published later := reached_later h le
example : ¬ check_10ebe3a58610_22 20240229 20240228 := by
  unfold check_10ebe3a58610_22 reached
  decide
example : check_10ebe3a58610_22 20240229 20240229 ∧ check_10ebe3a58610_22 20240229 20240301 := by
  unfold check_10ebe3a58610_22 reached
  decide

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四十七条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25f57fdafde8_47 := reached 20131001
theorem rule_25f57fdafde8_47 (d : Nat) (h : check_25f57fdafde8_47 d) (later : Nat) (le : d ≤ later) :
    check_25f57fdafde8_47 later := reached_later h le
example : ¬ check_25f57fdafde8_47 20130930 ∧ check_25f57fdafde8_47 20131001 := by
  unfold check_25f57fdafde8_47 reached
  decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第四十三条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29311054c9b5_43 := reached 20150801
theorem rule_29311054c9b5_43 (d : Nat) (h : check_29311054c9b5_43 d) (later : Nat) (le : d ≤ later) :
    check_29311054c9b5_43 later := reached_later h le
example : ¬ check_29311054c9b5_43 20150731 ∧ check_29311054c9b5_43 20150801 := by
  unfold check_29311054c9b5_43 reached
  decide

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd06532b5e90_31 (published day : Nat) := reached published day
theorem rule_dd06532b5e90_31 (published d later : Nat) (h : check_dd06532b5e90_31 published d) (le : d ≤ later) :
    check_dd06532b5e90_31 published later := reached_later h le
example : ¬ check_dd06532b5e90_31 20240229 20240228 := by
  unfold check_dd06532b5e90_31 reached
  decide
example : check_dd06532b5e90_31 20240229 20240229 ∧ check_dd06532b5e90_31 20240229 20240301 := by
  unfold check_dd06532b5e90_31 reached
  decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第四十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d57f67a8d2c5_44 (published day : Nat) := reached published day
theorem rule_d57f67a8d2c5_44 (published d later : Nat) (h : check_d57f67a8d2c5_44 published d) (le : d ≤ later) :
    check_d57f67a8d2c5_44 published later := reached_later h le
example : ¬ check_d57f67a8d2c5_44 20240229 20240228 := by
  unfold check_d57f67a8d2c5_44 reached
  decide
example : check_d57f67a8d2c5_44 20240229 20240229 ∧ check_d57f67a8d2c5_44 20240229 20240301 := by
  unfold check_d57f67a8d2c5_44 reached
  decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db2744900f6b_33 (published day : Nat) := reached published day
theorem rule_db2744900f6b_33 (published d later : Nat) (h : check_db2744900f6b_33 published d) (le : d ≤ later) :
    check_db2744900f6b_33 published later := reached_later h le
example : ¬ check_db2744900f6b_33 20240229 20240228 := by
  unfold check_db2744900f6b_33 reached
  decide
example : check_db2744900f6b_33 20240229 20240229 ∧ check_db2744900f6b_33 20240229 20240301 := by
  unfold check_db2744900f6b_33 reached
  decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第三十五条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b6be2c98b9b_35 := reached 20190601
theorem rule_4b6be2c98b9b_35 (d : Nat) (h : check_4b6be2c98b9b_35 d) (later : Nat) (le : d ≤ later) :
    check_4b6be2c98b9b_35 later := reached_later h le
example : ¬ check_4b6be2c98b9b_35 20190531 ∧ check_4b6be2c98b9b_35 20190601 := by
  unfold check_4b6be2c98b9b_35 reached
  decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_148c18c0bd02_33 (published day : Nat) := reached published day
theorem rule_148c18c0bd02_33 (published d later : Nat) (h : check_148c18c0bd02_33 published d) (le : d ≤ later) :
    check_148c18c0bd02_33 published later := reached_later h le
example : ¬ check_148c18c0bd02_33 20240229 20240228 := by
  unfold check_148c18c0bd02_33 reached
  decide
example : check_148c18c0bd02_33 20240229 20240229 ∧ check_148c18c0bd02_33 20240229 20240301 := by
  unfold check_148c18c0bd02_33 reached
  decide

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e974e3eb899a_15 (published day : Nat) := reached published day
theorem rule_e974e3eb899a_15 (published d later : Nat) (h : check_e974e3eb899a_15 published d) (le : d ≤ later) :
    check_e974e3eb899a_15 published later := reached_later h le
example : ¬ check_e974e3eb899a_15 20240229 20240228 := by
  unfold check_e974e3eb899a_15 reached
  decide
example : check_e974e3eb899a_15 20240229 20240229 ∧ check_e974e3eb899a_15 20240229 20240301 := by
  unfold check_e974e3eb899a_15 reached
  decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第四十一条（节选）　本办法自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6b2df6b6a33_41 := reached 20230801
theorem rule_d6b2df6b6a33_41 (d : Nat) (h : check_d6b2df6b6a33_41 d) (later : Nat) (le : d ≤ later) :
    check_d6b2df6b6a33_41 later := reached_later h le
example : ¬ check_d6b2df6b6a33_41 20230731 ∧ check_d6b2df6b6a33_41 20230801 := by
  unfold check_d6b2df6b6a33_41 reached
  decide

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第二十条（节选）　本办法自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48bfa20e89df_20 := reached 20030301
theorem rule_48bfa20e89df_20 (d : Nat) (h : check_48bfa20e89df_20 d) (later : Nat) (le : d ≤ later) :
    check_48bfa20e89df_20 later := reached_later h le
example : ¬ check_48bfa20e89df_20 20030228 ∧ check_48bfa20e89df_20 20030301 := by
  unfold check_48bfa20e89df_20 reached
  decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第四十一条（节选）　本办法自1992年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37220ab34002_41 := reached 19921101
theorem rule_37220ab34002_41 (d : Nat) (h : check_37220ab34002_41 d) (later : Nat) (le : d ≤ later) :
    check_37220ab34002_41 later := reached_later h le
example : ¬ check_37220ab34002_41 19921031 ∧ check_37220ab34002_41 19921101 := by
  unfold check_37220ab34002_41 reached
  decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第二十五条（节选）　本规定自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30e244866e2f_25 := reached 20041001
theorem rule_30e244866e2f_25 (d : Nat) (h : check_30e244866e2f_25 d) (later : Nat) (le : d ≤ later) :
    check_30e244866e2f_25 later := reached_later h le
example : ¬ check_30e244866e2f_25 20040930 ∧ check_30e244866e2f_25 20041001 := by
  unfold check_30e244866e2f_25 reached
  decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十八条（节选）　本规定自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4ed72f05a64_28 := reached 20190101
theorem rule_f4ed72f05a64_28 (d : Nat) (h : check_f4ed72f05a64_28 d) (later : Nat) (le : d ≤ later) :
    check_f4ed72f05a64_28 later := reached_later h le
example : ¬ check_f4ed72f05a64_28 20181231 ∧ check_f4ed72f05a64_28 20190101 := by
  unfold check_f4ed72f05a64_28 reached
  decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十六条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7493a0f21be0_36 := reached 20141201
theorem rule_7493a0f21be0_36 (d : Nat) (h : check_7493a0f21be0_36 d) (later : Nat) (le : d ≤ later) :
    check_7493a0f21be0_36 later := reached_later h le
example : ¬ check_7493a0f21be0_36 20141130 ∧ check_7493a0f21be0_36 20141201 := by
  unfold check_7493a0f21be0_36 reached
  decide

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76ae26ece708_25 (published day : Nat) := reached published day
theorem rule_76ae26ece708_25 (published d later : Nat) (h : check_76ae26ece708_25 published d) (le : d ≤ later) :
    check_76ae26ece708_25 published later := reached_later h le
example : ¬ check_76ae26ece708_25 20240229 20240228 := by
  unfold check_76ae26ece708_25 reached
  decide
example : check_76ae26ece708_25 20240229 20240229 ∧ check_76ae26ece708_25 20240229 20240301 := by
  unfold check_76ae26ece708_25 reached
  decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第三十七条（节选）　本条例自2002年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a1923a44b40_37 := reached 20020601
theorem rule_2a1923a44b40_37 (d : Nat) (h : check_2a1923a44b40_37 d) (later : Nat) (le : d ≤ later) :
    check_2a1923a44b40_37 later := reached_later h le
example : ¬ check_2a1923a44b40_37 20020531 ∧ check_2a1923a44b40_37 20020601 := by
  unfold check_2a1923a44b40_37 reached
  decide

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_934be0f954a0_25 (published day : Nat) := reached published day
theorem rule_934be0f954a0_25 (published d later : Nat) (h : check_934be0f954a0_25 published d) (le : d ≤ later) :
    check_934be0f954a0_25 published later := reached_later h le
example : ¬ check_934be0f954a0_25 20240229 20240228 := by
  unfold check_934be0f954a0_25 reached
  decide
example : check_934be0f954a0_25 20240229 20240229 ∧ check_934be0f954a0_25 20240229 20240301 := by
  unfold check_934be0f954a0_25 reached
  decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第四十六条（节选）　本办法自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39f63e2f1184_46 := reached 20250701
theorem rule_39f63e2f1184_46 (d : Nat) (h : check_39f63e2f1184_46 d) (later : Nat) (le : d ≤ later) :
    check_39f63e2f1184_46 later := reached_later h le
example : ¬ check_39f63e2f1184_46 20250630 ∧ check_39f63e2f1184_46 20250701 := by
  unfold check_39f63e2f1184_46 reached
  decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第四十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_101afdfa5aa6_43 (published day : Nat) := reached published day
theorem rule_101afdfa5aa6_43 (published d later : Nat) (h : check_101afdfa5aa6_43 published d) (le : d ≤ later) :
    check_101afdfa5aa6_43 published later := reached_later h le
example : ¬ check_101afdfa5aa6_43 20240229 20240228 := by
  unfold check_101afdfa5aa6_43 reached
  decide
example : check_101afdfa5aa6_43 20240229 20240229 ∧ check_101afdfa5aa6_43 20240229 20240301 := by
  unfold check_101afdfa5aa6_43 reached
  decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十八条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2cc5eec283e_48 := reached 20050101
theorem rule_e2cc5eec283e_48 (d : Nat) (h : check_e2cc5eec283e_48 d) (later : Nat) (le : d ≤ later) :
    check_e2cc5eec283e_48 later := reached_later h le
example : ¬ check_e2cc5eec283e_48 20041231 ∧ check_e2cc5eec283e_48 20050101 := by
  unfold check_e2cc5eec283e_48 reached
  decide

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第二十一条（节选）　本规定自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64e94754a8af_21 := reached 20080501
theorem rule_64e94754a8af_21 (d : Nat) (h : check_64e94754a8af_21 d) (later : Nat) (le : d ≤ later) :
    check_64e94754a8af_21 later := reached_later h le
example : ¬ check_64e94754a8af_21 20080430 ∧ check_64e94754a8af_21 20080501 := by
  unfold check_64e94754a8af_21 reached
  decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第五十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7489d76a3d3_55 := reached 20200101
theorem rule_f7489d76a3d3_55 (d : Nat) (h : check_f7489d76a3d3_55 d) (later : Nat) (le : d ≤ later) :
    check_f7489d76a3d3_55 later := reached_later h le
example : ¬ check_f7489d76a3d3_55 20191231 ∧ check_f7489d76a3d3_55 20200101 := by
  unfold check_f7489d76a3d3_55 reached
  decide

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第二十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fb2c26f7de6_23 (published day : Nat) := reached published day
theorem rule_5fb2c26f7de6_23 (published d later : Nat) (h : check_5fb2c26f7de6_23 published d) (le : d ≤ later) :
    check_5fb2c26f7de6_23 published later := reached_later h le
example : ¬ check_5fb2c26f7de6_23 20240229 20240228 := by
  unfold check_5fb2c26f7de6_23 reached
  decide
example : check_5fb2c26f7de6_23 20240229 20240229 ∧ check_5fb2c26f7de6_23 20240229 20240301 := by
  unfold check_5fb2c26f7de6_23 reached
  decide

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25865606be1a_30 (published day : Nat) := reached published day
theorem rule_25865606be1a_30 (published d later : Nat) (h : check_25865606be1a_30 published d) (le : d ≤ later) :
    check_25865606be1a_30 published later := reached_later h le
example : ¬ check_25865606be1a_30 20240229 20240228 := by
  unfold check_25865606be1a_30 reached
  decide
example : check_25865606be1a_30 20240229 20240229 ∧ check_25865606be1a_30 20240229 20240301 := by
  unfold check_25865606be1a_30 reached
  decide

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第二十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22c06a0b0122_25 (published day : Nat) := reached published day
theorem rule_22c06a0b0122_25 (published d later : Nat) (h : check_22c06a0b0122_25 published d) (le : d ≤ later) :
    check_22c06a0b0122_25 published later := reached_later h le
example : ¬ check_22c06a0b0122_25 20240229 20240228 := by
  unfold check_22c06a0b0122_25 reached
  decide
example : check_22c06a0b0122_25 20240229 20240229 ∧ check_22c06a0b0122_25 20240229 20240301 := by
  unfold check_22c06a0b0122_25 reached
  decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92a800910462_23 (published day : Nat) := reached published day
theorem rule_92a800910462_23 (published d later : Nat) (h : check_92a800910462_23 published d) (le : d ≤ later) :
    check_92a800910462_23 published later := reached_later h le
example : ¬ check_92a800910462_23 20240229 20240228 := by
  unfold check_92a800910462_23 reached
  decide
example : check_92a800910462_23 20240229 20240229 ∧ check_92a800910462_23 20240229 20240301 := by
  unfold check_92a800910462_23 reached
  decide

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第二十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7de1b83eb1d_22 (published day : Nat) := reached published day
theorem rule_f7de1b83eb1d_22 (published d later : Nat) (h : check_f7de1b83eb1d_22 published d) (le : d ≤ later) :
    check_f7de1b83eb1d_22 published later := reached_later h le
example : ¬ check_f7de1b83eb1d_22 20240229 20240228 := by
  unfold check_f7de1b83eb1d_22 reached
  decide
example : check_f7de1b83eb1d_22 20240229 20240229 ∧ check_f7de1b83eb1d_22 20240229 20240301 := by
  unfold check_f7de1b83eb1d_22 reached
  decide

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32a5609c54be_33 (published day : Nat) := reached published day
theorem rule_32a5609c54be_33 (published d later : Nat) (h : check_32a5609c54be_33 published d) (le : d ≤ later) :
    check_32a5609c54be_33 published later := reached_later h le
example : ¬ check_32a5609c54be_33 20240229 20240228 := by
  unfold check_32a5609c54be_33 reached
  decide
example : check_32a5609c54be_33 20240229 20240229 ∧ check_32a5609c54be_33 20240229 20240301 := by
  unfold check_32a5609c54be_33 reached
  decide

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十九条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4bce5fd1a53_29 := reached 20041101
theorem rule_d4bce5fd1a53_29 (d : Nat) (h : check_d4bce5fd1a53_29 d) (later : Nat) (le : d ≤ later) :
    check_d4bce5fd1a53_29 later := reached_later h le
example : ¬ check_d4bce5fd1a53_29 20041031 ∧ check_d4bce5fd1a53_29 20041101 := by
  unfold check_d4bce5fd1a53_29 reached
  decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二十五条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bb53ac0bd19_25 := reached 20050101
theorem rule_3bb53ac0bd19_25 (d : Nat) (h : check_3bb53ac0bd19_25 d) (later : Nat) (le : d ≤ later) :
    check_3bb53ac0bd19_25 later := reached_later h le
example : ¬ check_3bb53ac0bd19_25 20041231 ∧ check_3bb53ac0bd19_25 20050101 := by
  unfold check_3bb53ac0bd19_25 reached
  decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第三十七条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0449ff03fe0_37 := reached 20050501
theorem rule_f0449ff03fe0_37 (d : Nat) (h : check_f0449ff03fe0_37 d) (later : Nat) (le : d ≤ later) :
    check_f0449ff03fe0_37 later := reached_later h le
example : ¬ check_f0449ff03fe0_37 20050430 ∧ check_f0449ff03fe0_37 20050501 := by
  unfold check_f0449ff03fe0_37 reached
  decide

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第二十八条（节选）　本办法自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6bc89bb9f93_28 := reached 20030901
theorem rule_f6bc89bb9f93_28 (d : Nat) (h : check_f6bc89bb9f93_28 d) (later : Nat) (le : d ≤ later) :
    check_f6bc89bb9f93_28 later := reached_later h le
example : ¬ check_f6bc89bb9f93_28 20030831 ∧ check_f6bc89bb9f93_28 20030901 := by
  unfold check_f6bc89bb9f93_28 reached
  decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十七条（节选）　本条例自2002年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e74110da441e_37 := reached 20020801
theorem rule_e74110da441e_37 (d : Nat) (h : check_e74110da441e_37 d) (later : Nat) (le : d ≤ later) :
    check_e74110da441e_37 later := reached_later h le
example : ¬ check_e74110da441e_37 20020731 ∧ check_e74110da441e_37 20020801 := by
  unfold check_e74110da441e_37 reached
  decide

end LocalLaw.Supplement
