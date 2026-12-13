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

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第四十一条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a3560ea55e1_41 := reached 20200701
theorem rule_3a3560ea55e1_41 (d : Nat) (h : check_3a3560ea55e1_41 d) (later : Nat) (le : d ≤ later) :
    check_3a3560ea55e1_41 later := reached_later h le
example : ¬ check_3a3560ea55e1_41 20200630 ∧ check_3a3560ea55e1_41 20200701 := by
  unfold check_3a3560ea55e1_41 reached
  decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第八十条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33d26e8efb13_80 := reached 20160901
theorem rule_33d26e8efb13_80 (d : Nat) (h : check_33d26e8efb13_80 d) (later : Nat) (le : d ≤ later) :
    check_33d26e8efb13_80 later := reached_later h le
example : ¬ check_33d26e8efb13_80 20160831 ∧ check_33d26e8efb13_80 20160901 := by
  unfold check_33d26e8efb13_80 reached
  decide

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第二十四条（节选）　本条例自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3045d1dfb912_24 := reached 20020201
theorem rule_3045d1dfb912_24 (d : Nat) (h : check_3045d1dfb912_24 d) (later : Nat) (le : d ≤ later) :
    check_3045d1dfb912_24 later := reached_later h le
example : ¬ check_3045d1dfb912_24 20020131 ∧ check_3045d1dfb912_24 20020201 := by
  unfold check_3045d1dfb912_24 reached
  decide

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十五条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e1a026705c4_35 := reached 20251101
theorem rule_2e1a026705c4_35 (d : Nat) (h : check_2e1a026705c4_35 d) (later : Nat) (le : d ≤ later) :
    check_2e1a026705c4_35 later := reached_later h le
example : ¬ check_2e1a026705c4_35 20251031 ∧ check_2e1a026705c4_35 20251101 := by
  unfold check_2e1a026705c4_35 reached
  decide

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89eb8488d368_28 (published day : Nat) := reached published day
theorem rule_89eb8488d368_28 (published d later : Nat) (h : check_89eb8488d368_28 published d) (le : d ≤ later) :
    check_89eb8488d368_28 published later := reached_later h le
example : ¬ check_89eb8488d368_28 20240229 20240228 := by
  unfold check_89eb8488d368_28 reached
  decide
example : check_89eb8488d368_28 20240229 20240229 ∧ check_89eb8488d368_28 20240229 20240301 := by
  unfold check_89eb8488d368_28 reached
  decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第二十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97138df545c7_20 (published day : Nat) := reached published day
theorem rule_97138df545c7_20 (published d later : Nat) (h : check_97138df545c7_20 published d) (le : d ≤ later) :
    check_97138df545c7_20 published later := reached_later h le
example : ¬ check_97138df545c7_20 20240229 20240228 := by
  unfold check_97138df545c7_20 reached
  decide
example : check_97138df545c7_20 20240229 20240229 ∧ check_97138df545c7_20 20240229 20240301 := by
  unfold check_97138df545c7_20 reached
  decide

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第七十条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8975c7c9aa4_70 := reached 20211101
theorem rule_a8975c7c9aa4_70 (d : Nat) (h : check_a8975c7c9aa4_70 d) (later : Nat) (le : d ≤ later) :
    check_a8975c7c9aa4_70 later := reached_later h le
example : ¬ check_a8975c7c9aa4_70 20211031 ∧ check_a8975c7c9aa4_70 20211101 := by
  unfold check_a8975c7c9aa4_70 reached
  decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第三十条（节选）　本条例自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c412e2e5f2d1_30 := reached 20020201
theorem rule_c412e2e5f2d1_30 (d : Nat) (h : check_c412e2e5f2d1_30 d) (later : Nat) (le : d ≤ later) :
    check_c412e2e5f2d1_30 later := reached_later h le
example : ¬ check_c412e2e5f2d1_30 20020131 ∧ check_c412e2e5f2d1_30 20020201 := by
  unfold check_c412e2e5f2d1_30 reached
  decide

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第三十一条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d49b3a6daff5_31 := reached 20130301
theorem rule_d49b3a6daff5_31 (d : Nat) (h : check_d49b3a6daff5_31 d) (later : Nat) (le : d ≤ later) :
    check_d49b3a6daff5_31 later := reached_later h le
example : ¬ check_d49b3a6daff5_31 20130228 ∧ check_d49b3a6daff5_31 20130301 := by
  unfold check_d49b3a6daff5_31 reached
  decide

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第四十二条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0fc0b3c2f55_42 := reached 20030901
theorem rule_a0fc0b3c2f55_42 (d : Nat) (h : check_a0fc0b3c2f55_42 d) (later : Nat) (le : d ≤ later) :
    check_a0fc0b3c2f55_42 later := reached_later h le
example : ¬ check_a0fc0b3c2f55_42 20030831 ∧ check_a0fc0b3c2f55_42 20030901 := by
  unfold check_a0fc0b3c2f55_42 reached
  decide

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十六条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6cb13ad1e55_26 := reached 20170901
theorem rule_f6cb13ad1e55_26 (d : Nat) (h : check_f6cb13ad1e55_26 d) (later : Nat) (le : d ≤ later) :
    check_f6cb13ad1e55_26 later := reached_later h le
example : ¬ check_f6cb13ad1e55_26 20170831 ∧ check_f6cb13ad1e55_26 20170901 := by
  unfold check_f6cb13ad1e55_26 reached
  decide

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第六十一条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78f151ec4977_61 := reached 20240301
theorem rule_78f151ec4977_61 (d : Nat) (h : check_78f151ec4977_61 d) (later : Nat) (le : d ≤ later) :
    check_78f151ec4977_61 later := reached_later h le
example : ¬ check_78f151ec4977_61 20240229 ∧ check_78f151ec4977_61 20240301 := by
  unfold check_78f151ec4977_61 reached
  decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d1388a5ca37_38 := reached 20170301
theorem rule_6d1388a5ca37_38 (d : Nat) (h : check_6d1388a5ca37_38 d) (later : Nat) (le : d ≤ later) :
    check_6d1388a5ca37_38 later := reached_later h le
example : ¬ check_6d1388a5ca37_38 20170228 ∧ check_6d1388a5ca37_38 20170301 := by
  unfold check_6d1388a5ca37_38 reached
  decide

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b7fb74b7800_25 (published day : Nat) := reached published day
theorem rule_8b7fb74b7800_25 (published d later : Nat) (h : check_8b7fb74b7800_25 published d) (le : d ≤ later) :
    check_8b7fb74b7800_25 published later := reached_later h le
example : ¬ check_8b7fb74b7800_25 20240229 20240228 := by
  unfold check_8b7fb74b7800_25 reached
  decide
example : check_8b7fb74b7800_25 20240229 20240229 ∧ check_8b7fb74b7800_25 20240229 20240301 := by
  unfold check_8b7fb74b7800_25 reached
  decide

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十九条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_989fe93b7488_29 := reached 20140101
theorem rule_989fe93b7488_29 (d : Nat) (h : check_989fe93b7488_29 d) (later : Nat) (le : d ≤ later) :
    check_989fe93b7488_29 later := reached_later h le
example : ¬ check_989fe93b7488_29 20131231 ∧ check_989fe93b7488_29 20140101 := by
  unfold check_989fe93b7488_29 reached
  decide

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_732543c7aafd_12 (published day : Nat) := reached published day
theorem rule_732543c7aafd_12 (published d later : Nat) (h : check_732543c7aafd_12 published d) (le : d ≤ later) :
    check_732543c7aafd_12 published later := reached_later h le
example : ¬ check_732543c7aafd_12 20240229 20240228 := by
  unfold check_732543c7aafd_12 reached
  decide
example : check_732543c7aafd_12 20240229 20240229 ∧ check_732543c7aafd_12 20240229 20240301 := by
  unfold check_732543c7aafd_12 reached
  decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第二十一条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbb8d993db2b_21 := reached 20090101
theorem rule_cbb8d993db2b_21 (d : Nat) (h : check_cbb8d993db2b_21 d) (later : Nat) (le : d ≤ later) :
    check_cbb8d993db2b_21 later := reached_later h le
example : ¬ check_cbb8d993db2b_21 20081231 ∧ check_cbb8d993db2b_21 20090101 := by
  unfold check_cbb8d993db2b_21 reached
  decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五十五条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c36f6d1d318_55 := reached 20241101
theorem rule_0c36f6d1d318_55 (d : Nat) (h : check_0c36f6d1d318_55 d) (later : Nat) (le : d ≤ later) :
    check_0c36f6d1d318_55 later := reached_later h le
example : ¬ check_0c36f6d1d318_55 20241031 ∧ check_0c36f6d1d318_55 20241101 := by
  unfold check_0c36f6d1d318_55 reached
  decide

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b878f7b56ad_38 (published day : Nat) := reached published day
theorem rule_9b878f7b56ad_38 (published d later : Nat) (h : check_9b878f7b56ad_38 published d) (le : d ≤ later) :
    check_9b878f7b56ad_38 published later := reached_later h le
example : ¬ check_9b878f7b56ad_38 20240229 20240228 := by
  unfold check_9b878f7b56ad_38 reached
  decide
example : check_9b878f7b56ad_38 20240229 20240229 ∧ check_9b878f7b56ad_38 20240229 20240301 := by
  unfold check_9b878f7b56ad_38 reached
  decide

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6680a482672_15 (published day : Nat) := reached published day
theorem rule_a6680a482672_15 (published d later : Nat) (h : check_a6680a482672_15 published d) (le : d ≤ later) :
    check_a6680a482672_15 published later := reached_later h le
example : ¬ check_a6680a482672_15 20240229 20240228 := by
  unfold check_a6680a482672_15 reached
  decide
example : check_a6680a482672_15 20240229 20240229 ∧ check_a6680a482672_15 20240229 20240301 := by
  unfold check_a6680a482672_15 reached
  decide

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第二十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4c2df3fc5cd_21 (published day : Nat) := reached published day
theorem rule_d4c2df3fc5cd_21 (published d later : Nat) (h : check_d4c2df3fc5cd_21 published d) (le : d ≤ later) :
    check_d4c2df3fc5cd_21 published later := reached_later h le
example : ¬ check_d4c2df3fc5cd_21 20240229 20240228 := by
  unfold check_d4c2df3fc5cd_21 reached
  decide
example : check_d4c2df3fc5cd_21 20240229 20240229 ∧ check_d4c2df3fc5cd_21 20240229 20240301 := by
  unfold check_d4c2df3fc5cd_21 reached
  decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afc2181346ad_75 (published day : Nat) := reached published day
theorem rule_afc2181346ad_75 (published d later : Nat) (h : check_afc2181346ad_75 published d) (le : d ≤ later) :
    check_afc2181346ad_75 published later := reached_later h le
example : ¬ check_afc2181346ad_75 20240229 20240228 := by
  unfold check_afc2181346ad_75 reached
  decide
example : check_afc2181346ad_75 20240229 20240229 ∧ check_afc2181346ad_75 20240229 20240301 := by
  unfold check_afc2181346ad_75 reached
  decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第三十三条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47fa301e08d2_33 := reached 20100901
theorem rule_47fa301e08d2_33 (d : Nat) (h : check_47fa301e08d2_33 d) (later : Nat) (le : d ≤ later) :
    check_47fa301e08d2_33 later := reached_later h le
example : ¬ check_47fa301e08d2_33 20100831 ∧ check_47fa301e08d2_33 20100901 := by
  unfold check_47fa301e08d2_33 reached
  decide

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第二十四条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b0d181c5d4e_24 := reached 20080301
theorem rule_4b0d181c5d4e_24 (d : Nat) (h : check_4b0d181c5d4e_24 d) (later : Nat) (le : d ≤ later) :
    check_4b0d181c5d4e_24 later := reached_later h le
example : ¬ check_4b0d181c5d4e_24 20080229 ∧ check_4b0d181c5d4e_24 20080301 := by
  unfold check_4b0d181c5d4e_24 reached
  decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第七十三条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1fa9058ea0b_73 := reached 20190901
theorem rule_f1fa9058ea0b_73 (d : Nat) (h : check_f1fa9058ea0b_73 d) (later : Nat) (le : d ≤ later) :
    check_f1fa9058ea0b_73 later := reached_later h le
example : ¬ check_f1fa9058ea0b_73 20190831 ∧ check_f1fa9058ea0b_73 20190901 := by
  unfold check_f1fa9058ea0b_73 reached
  decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十七条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_545467a8a381_57 := reached 20171001
theorem rule_545467a8a381_57 (d : Nat) (h : check_545467a8a381_57 d) (later : Nat) (le : d ≤ later) :
    check_545467a8a381_57 later := reached_later h le
example : ¬ check_545467a8a381_57 20170930 ∧ check_545467a8a381_57 20171001 := by
  unfold check_545467a8a381_57 reached
  decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第四十五条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ce0f903c0b2_45 := reached 20100601
theorem rule_0ce0f903c0b2_45 (d : Nat) (h : check_0ce0f903c0b2_45 d) (later : Nat) (le : d ≤ later) :
    check_0ce0f903c0b2_45 later := reached_later h le
example : ¬ check_0ce0f903c0b2_45 20100531 ∧ check_0ce0f903c0b2_45 20100601 := by
  unfold check_0ce0f903c0b2_45 reached
  decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第五十二条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1932c9dd51bc_52 := reached 20071101
theorem rule_1932c9dd51bc_52 (d : Nat) (h : check_1932c9dd51bc_52 d) (later : Nat) (le : d ≤ later) :
    check_1932c9dd51bc_52 later := reached_later h le
example : ¬ check_1932c9dd51bc_52 20071031 ∧ check_1932c9dd51bc_52 20071101 := by
  unfold check_1932c9dd51bc_52 reached
  decide

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第五十三条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd08311c2ccb_53 := reached 20140701
theorem rule_fd08311c2ccb_53 (d : Nat) (h : check_fd08311c2ccb_53 d) (later : Nat) (le : d ≤ later) :
    check_fd08311c2ccb_53 later := reached_later h le
example : ¬ check_fd08311c2ccb_53 20140630 ∧ check_fd08311c2ccb_53 20140701 := by
  unfold check_fd08311c2ccb_53 reached
  decide

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02801c824f6b_53 (published day : Nat) := reached published day
theorem rule_02801c824f6b_53 (published d later : Nat) (h : check_02801c824f6b_53 published d) (le : d ≤ later) :
    check_02801c824f6b_53 published later := reached_later h le
example : ¬ check_02801c824f6b_53 20240229 20240228 := by
  unfold check_02801c824f6b_53 reached
  decide
example : check_02801c824f6b_53 20240229 20240229 ∧ check_02801c824f6b_53 20240229 20240301 := by
  unfold check_02801c824f6b_53 reached
  decide

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十七条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e318fffd971c_37 := reached 20211101
theorem rule_e318fffd971c_37 (d : Nat) (h : check_e318fffd971c_37 d) (later : Nat) (le : d ≤ later) :
    check_e318fffd971c_37 later := reached_later h le
example : ¬ check_e318fffd971c_37 20211031 ∧ check_e318fffd971c_37 20211101 := by
  unfold check_e318fffd971c_37 reached
  decide

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第二十二条（节选）　本规定自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dd19bbaff8f_22 := reached 20220301
theorem rule_7dd19bbaff8f_22 (d : Nat) (h : check_7dd19bbaff8f_22 d) (later : Nat) (le : d ≤ later) :
    check_7dd19bbaff8f_22 later := reached_later h le
example : ¬ check_7dd19bbaff8f_22 20220228 ∧ check_7dd19bbaff8f_22 20220301 := by
  unfold check_7dd19bbaff8f_22 reached
  decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十九条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fa23c517bf7_49 := reached 20170901
theorem rule_6fa23c517bf7_49 (d : Nat) (h : check_6fa23c517bf7_49 d) (later : Nat) (le : d ≤ later) :
    check_6fa23c517bf7_49 later := reached_later h le
example : ¬ check_6fa23c517bf7_49 20170831 ∧ check_6fa23c517bf7_49 20170901 := by
  unfold check_6fa23c517bf7_49 reached
  decide

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11b3d906f18f_54 := reached 20190101
theorem rule_11b3d906f18f_54 (d : Nat) (h : check_11b3d906f18f_54 d) (later : Nat) (le : d ≤ later) :
    check_11b3d906f18f_54 later := reached_later h le
example : ¬ check_11b3d906f18f_54 20181231 ∧ check_11b3d906f18f_54 20190101 := by
  unfold check_11b3d906f18f_54 reached
  decide

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第五十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccea61a72eec_50 := reached 20230101
theorem rule_ccea61a72eec_50 (d : Nat) (h : check_ccea61a72eec_50 d) (later : Nat) (le : d ≤ later) :
    check_ccea61a72eec_50 later := reached_later h le
example : ¬ check_ccea61a72eec_50 20221231 ∧ check_ccea61a72eec_50 20230101 := by
  unfold check_ccea61a72eec_50 reached
  decide

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十八条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41fc1e2ce7db_58 := reached 20181101
theorem rule_41fc1e2ce7db_58 (d : Nat) (h : check_41fc1e2ce7db_58 d) (later : Nat) (le : d ≤ later) :
    check_41fc1e2ce7db_58 later := reached_later h le
example : ¬ check_41fc1e2ce7db_58 20181031 ∧ check_41fc1e2ce7db_58 20181101 := by
  unfold check_41fc1e2ce7db_58 reached
  decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第二十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee90328799ee_29 := reached 20180101
theorem rule_ee90328799ee_29 (d : Nat) (h : check_ee90328799ee_29 d) (later : Nat) (le : d ≤ later) :
    check_ee90328799ee_29 later := reached_later h le
example : ¬ check_ee90328799ee_29 20171231 ∧ check_ee90328799ee_29 20180101 := by
  unfold check_ee90328799ee_29 reached
  decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十七条（节选）　本条例自2011年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f36e820925ef_37 := reached 20110401
theorem rule_f36e820925ef_37 (d : Nat) (h : check_f36e820925ef_37 d) (later : Nat) (le : d ≤ later) :
    check_f36e820925ef_37 later := reached_later h le
example : ¬ check_f36e820925ef_37 20110331 ∧ check_f36e820925ef_37 20110401 := by
  unfold check_f36e820925ef_37 reached
  decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第六十条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14204e7dde11_60 := reached 20180201
theorem rule_14204e7dde11_60 (d : Nat) (h : check_14204e7dde11_60 d) (later : Nat) (le : d ≤ later) :
    check_14204e7dde11_60 later := reached_later h le
example : ¬ check_14204e7dde11_60 20180131 ∧ check_14204e7dde11_60 20180201 := by
  unfold check_14204e7dde11_60 reached
  decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47538edad17c_34 (published day : Nat) := reached published day
theorem rule_47538edad17c_34 (published d later : Nat) (h : check_47538edad17c_34 published d) (le : d ≤ later) :
    check_47538edad17c_34 published later := reached_later h le
example : ¬ check_47538edad17c_34 20240229 20240228 := by
  unfold check_47538edad17c_34 reached
  decide
example : check_47538edad17c_34 20240229 20240229 ∧ check_47538edad17c_34 20240229 20240301 := by
  unfold check_47538edad17c_34 reached
  decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第五十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_140d55b85f46_54 := reached 20200101
theorem rule_140d55b85f46_54 (d : Nat) (h : check_140d55b85f46_54 d) (later : Nat) (le : d ≤ later) :
    check_140d55b85f46_54 later := reached_later h le
example : ¬ check_140d55b85f46_54 20191231 ∧ check_140d55b85f46_54 20200101 := by
  unfold check_140d55b85f46_54 reached
  decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3983896a840e_29 (published day : Nat) := reached published day
theorem rule_3983896a840e_29 (published d later : Nat) (h : check_3983896a840e_29 published d) (le : d ≤ later) :
    check_3983896a840e_29 published later := reached_later h le
example : ¬ check_3983896a840e_29 20240229 20240228 := by
  unfold check_3983896a840e_29 reached
  decide
example : check_3983896a840e_29 20240229 20240229 ∧ check_3983896a840e_29 20240229 20240301 := by
  unfold check_3983896a840e_29 reached
  decide

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第四十条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0155772349b_40 := reached 20141001
theorem rule_d0155772349b_40 (d : Nat) (h : check_d0155772349b_40 d) (later : Nat) (le : d ≤ later) :
    check_d0155772349b_40 later := reached_later h le
example : ¬ check_d0155772349b_40 20140930 ∧ check_d0155772349b_40 20141001 := by
  unfold check_d0155772349b_40 reached
  decide

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第二十四条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cf63227d35b_24 := reached 20100801
theorem rule_4cf63227d35b_24 (d : Nat) (h : check_4cf63227d35b_24 d) (later : Nat) (le : d ≤ later) :
    check_4cf63227d35b_24 later := reached_later h le
example : ¬ check_4cf63227d35b_24 20100731 ∧ check_4cf63227d35b_24 20100801 := by
  unfold check_4cf63227d35b_24 reached
  decide

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第二十四条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e57897d929e7_24 := reached 20070101
theorem rule_e57897d929e7_24 (d : Nat) (h : check_e57897d929e7_24 d) (later : Nat) (le : d ≤ later) :
    check_e57897d929e7_24 later := reached_later h le
example : ¬ check_e57897d929e7_24 20061231 ∧ check_e57897d929e7_24 20070101 := by
  unfold check_e57897d929e7_24 reached
  decide

/- 《天津市制定规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f993e8cfc3b_5 (published day : Nat) := reached published day
theorem rule_5f993e8cfc3b_5 (published d later : Nat) (h : check_5f993e8cfc3b_5 published d) (le : d ≤ later) :
    check_5f993e8cfc3b_5 published later := reached_later h le
example : ¬ check_5f993e8cfc3b_5 20240229 20240228 := by
  unfold check_5f993e8cfc3b_5 reached
  decide
example : check_5f993e8cfc3b_5 20240229 20240229 ∧ check_5f993e8cfc3b_5 20240229 20240301 := by
  unfold check_5f993e8cfc3b_5 reached
  decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第三十二条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdd56c4e47df_32 := reached 20030301
theorem rule_fdd56c4e47df_32 (d : Nat) (h : check_fdd56c4e47df_32 d) (later : Nat) (le : d ≤ later) :
    check_fdd56c4e47df_32 later := reached_later h le
example : ¬ check_fdd56c4e47df_32 20030228 ∧ check_fdd56c4e47df_32 20030301 := by
  unfold check_fdd56c4e47df_32 reached
  decide

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce5d489fbbe3_24 (published day : Nat) := reached published day
theorem rule_ce5d489fbbe3_24 (published d later : Nat) (h : check_ce5d489fbbe3_24 published d) (le : d ≤ later) :
    check_ce5d489fbbe3_24 published later := reached_later h le
example : ¬ check_ce5d489fbbe3_24 20240229 20240228 := by
  unfold check_ce5d489fbbe3_24 reached
  decide
example : check_ce5d489fbbe3_24 20240229 20240229 ∧ check_ce5d489fbbe3_24 20240229 20240301 := by
  unfold check_ce5d489fbbe3_24 reached
  decide

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十九条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fec6f709158_29 := reached 20170301
theorem rule_2fec6f709158_29 (d : Nat) (h : check_2fec6f709158_29 d) (later : Nat) (le : d ≤ later) :
    check_2fec6f709158_29 later := reached_later h le
example : ¬ check_2fec6f709158_29 20170228 ∧ check_2fec6f709158_29 20170301 := by
  unfold check_2fec6f709158_29 reached
  decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十九条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69180cb24895_49 := reached 20050901
theorem rule_69180cb24895_49 (d : Nat) (h : check_69180cb24895_49 d) (later : Nat) (le : d ≤ later) :
    check_69180cb24895_49 later := reached_later h le
example : ¬ check_69180cb24895_49 20050831 ∧ check_69180cb24895_49 20050901 := by
  unfold check_69180cb24895_49 reached
  decide

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第三十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a6e1f1f0643_34 (published day : Nat) := reached published day
theorem rule_6a6e1f1f0643_34 (published d later : Nat) (h : check_6a6e1f1f0643_34 published d) (le : d ≤ later) :
    check_6a6e1f1f0643_34 published later := reached_later h le
example : ¬ check_6a6e1f1f0643_34 20240229 20240228 := by
  unfold check_6a6e1f1f0643_34 reached
  decide
example : check_6a6e1f1f0643_34 20240229 20240229 ∧ check_6a6e1f1f0643_34 20240229 20240301 := by
  unfold check_6a6e1f1f0643_34 reached
  decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第四十六条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee98dc9bc782_46 := reached 20191101
theorem rule_ee98dc9bc782_46 (d : Nat) (h : check_ee98dc9bc782_46 d) (later : Nat) (le : d ≤ later) :
    check_ee98dc9bc782_46 later := reached_later h le
example : ¬ check_ee98dc9bc782_46 20191031 ∧ check_ee98dc9bc782_46 20191101 := by
  unfold check_ee98dc9bc782_46 reached
  decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第四十四条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e9379235293_44 := reached 20021201
theorem rule_9e9379235293_44 (d : Nat) (h : check_9e9379235293_44 d) (later : Nat) (le : d ≤ later) :
    check_9e9379235293_44 later := reached_later h le
example : ¬ check_9e9379235293_44 20021130 ∧ check_9e9379235293_44 20021201 := by
  unfold check_9e9379235293_44 reached
  decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b45572ad6059_38 (published day : Nat) := reached published day
theorem rule_b45572ad6059_38 (published d later : Nat) (h : check_b45572ad6059_38 published d) (le : d ≤ later) :
    check_b45572ad6059_38 published later := reached_later h le
example : ¬ check_b45572ad6059_38 20240229 20240228 := by
  unfold check_b45572ad6059_38 reached
  decide
example : check_b45572ad6059_38 20240229 20240229 ∧ check_b45572ad6059_38 20240229 20240301 := by
  unfold check_b45572ad6059_38 reached
  decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第八十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4b35057b5bb_81 := reached 20220101
theorem rule_a4b35057b5bb_81 (d : Nat) (h : check_a4b35057b5bb_81 d) (later : Nat) (le : d ≤ later) :
    check_a4b35057b5bb_81 later := reached_later h le
example : ¬ check_a4b35057b5bb_81 20211231 ∧ check_a4b35057b5bb_81 20220101 := by
  unfold check_a4b35057b5bb_81 reached
  decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3edf90c2581f_59 := reached 20200101
theorem rule_3edf90c2581f_59 (d : Nat) (h : check_3edf90c2581f_59 d) (later : Nat) (le : d ≤ later) :
    check_3edf90c2581f_59 later := reached_later h le
example : ¬ check_3edf90c2581f_59 20191231 ∧ check_3edf90c2581f_59 20200101 := by
  unfold check_3edf90c2581f_59 reached
  decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第五十三条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d03b7849f840_53 := reached 20090301
theorem rule_d03b7849f840_53 (d : Nat) (h : check_d03b7849f840_53 d) (later : Nat) (le : d ≤ later) :
    check_d03b7849f840_53 later := reached_later h le
example : ¬ check_d03b7849f840_53 20090228 ∧ check_d03b7849f840_53 20090301 := by
  unfold check_d03b7849f840_53 reached
  decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第三十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1deeda4d6617_32 := reached 20190301
theorem rule_1deeda4d6617_32 (d : Nat) (h : check_1deeda4d6617_32 d) (later : Nat) (le : d ≤ later) :
    check_1deeda4d6617_32 later := reached_later h le
example : ¬ check_1deeda4d6617_32 20190228 ∧ check_1deeda4d6617_32 20190301 := by
  unfold check_1deeda4d6617_32 reached
  decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f5eb3d9452c_69 (published day : Nat) := reached published day
theorem rule_2f5eb3d9452c_69 (published d later : Nat) (h : check_2f5eb3d9452c_69 published d) (le : d ≤ later) :
    check_2f5eb3d9452c_69 published later := reached_later h le
example : ¬ check_2f5eb3d9452c_69 20240229 20240228 := by
  unfold check_2f5eb3d9452c_69 reached
  decide
example : check_2f5eb3d9452c_69 20240229 20240229 ∧ check_2f5eb3d9452c_69 20240229 20240301 := by
  unfold check_2f5eb3d9452c_69 reached
  decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第四十四条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6df7d35eabf_44 := reached 20190701
theorem rule_c6df7d35eabf_44 (d : Nat) (h : check_c6df7d35eabf_44 d) (later : Nat) (le : d ≤ later) :
    check_c6df7d35eabf_44 later := reached_later h le
example : ¬ check_c6df7d35eabf_44 20190630 ∧ check_c6df7d35eabf_44 20190701 := by
  unfold check_c6df7d35eabf_44 reached
  decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十九条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2f1437f4504_89 := reached 20100301
theorem rule_c2f1437f4504_89 (d : Nat) (h : check_c2f1437f4504_89 d) (later : Nat) (le : d ≤ later) :
    check_c2f1437f4504_89 later := reached_later h le
example : ¬ check_c2f1437f4504_89 20100228 ∧ check_c2f1437f4504_89 20100301 := by
  unfold check_c2f1437f4504_89 reached
  decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第六十一条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbd99c4fbf77_61 := reached 20060901
theorem rule_bbd99c4fbf77_61 (d : Nat) (h : check_bbd99c4fbf77_61 d) (later : Nat) (le : d ≤ later) :
    check_bbd99c4fbf77_61 later := reached_later h le
example : ¬ check_bbd99c4fbf77_61 20060831 ∧ check_bbd99c4fbf77_61 20060901 := by
  unfold check_bbd99c4fbf77_61 reached
  decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第五十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bb03f697d33_51 (published day : Nat) := reached published day
theorem rule_8bb03f697d33_51 (published d later : Nat) (h : check_8bb03f697d33_51 published d) (le : d ≤ later) :
    check_8bb03f697d33_51 published later := reached_later h le
example : ¬ check_8bb03f697d33_51 20240229 20240228 := by
  unfold check_8bb03f697d33_51 reached
  decide
example : check_8bb03f697d33_51 20240229 20240229 ∧ check_8bb03f697d33_51 20240229 20240301 := by
  unfold check_8bb03f697d33_51 reached
  decide

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f06f2d45a09_42 (published day : Nat) := reached published day
theorem rule_8f06f2d45a09_42 (published d later : Nat) (h : check_8f06f2d45a09_42 published d) (le : d ≤ later) :
    check_8f06f2d45a09_42 published later := reached_later h le
example : ¬ check_8f06f2d45a09_42 20240229 20240228 := by
  unfold check_8f06f2d45a09_42 reached
  decide
example : check_8f06f2d45a09_42 20240229 20240229 ∧ check_8f06f2d45a09_42 20240229 20240301 := by
  unfold check_8f06f2d45a09_42 reached
  decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第七十二条（节选）　本条例自2024年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4973dc53ebc4_72 := reached 20240401
theorem rule_4973dc53ebc4_72 (d : Nat) (h : check_4973dc53ebc4_72 d) (later : Nat) (le : d ≤ later) :
    check_4973dc53ebc4_72 later := reached_later h le
example : ¬ check_4973dc53ebc4_72 20240331 ∧ check_4973dc53ebc4_72 20240401 := by
  unfold check_4973dc53ebc4_72 reached
  decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b05ff8383ac8_35 (published day : Nat) := reached published day
theorem rule_b05ff8383ac8_35 (published d later : Nat) (h : check_b05ff8383ac8_35 published d) (le : d ≤ later) :
    check_b05ff8383ac8_35 published later := reached_later h le
example : ¬ check_b05ff8383ac8_35 20240229 20240228 := by
  unfold check_b05ff8383ac8_35 reached
  decide
example : check_b05ff8383ac8_35 20240229 20240229 ∧ check_b05ff8383ac8_35 20240229 20240301 := by
  unfold check_b05ff8383ac8_35 reached
  decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十七条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a0d228dba15_97 := reached 20150301
theorem rule_9a0d228dba15_97 (d : Nat) (h : check_9a0d228dba15_97 d) (later : Nat) (le : d ≤ later) :
    check_9a0d228dba15_97 later := reached_later h le
example : ¬ check_9a0d228dba15_97 20150228 ∧ check_9a0d228dba15_97 20150301 := by
  unfold check_9a0d228dba15_97 reached
  decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第三十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e62550966361_30 := reached 20150101
theorem rule_e62550966361_30 (d : Nat) (h : check_e62550966361_30 d) (later : Nat) (le : d ≤ later) :
    check_e62550966361_30 later := reached_later h le
example : ¬ check_e62550966361_30 20141231 ∧ check_e62550966361_30 20150101 := by
  unfold check_e62550966361_30 reached
  decide

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十六条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14e681cbdce0_46 := reached 20160901
theorem rule_14e681cbdce0_46 (d : Nat) (h : check_14e681cbdce0_46 d) (later : Nat) (le : d ≤ later) :
    check_14e681cbdce0_46 later := reached_later h le
example : ¬ check_14e681cbdce0_46 20160831 ∧ check_14e681cbdce0_46 20160901 := by
  unfold check_14e681cbdce0_46 reached
  decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第五十条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3812ede41d41_50 := reached 20150901
theorem rule_3812ede41d41_50 (d : Nat) (h : check_3812ede41d41_50 d) (later : Nat) (le : d ≤ later) :
    check_3812ede41d41_50 later := reached_later h le
example : ¬ check_3812ede41d41_50 20150831 ∧ check_3812ede41d41_50 20150901 := by
  unfold check_3812ede41d41_50 reached
  decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第六十四条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b3b780d39d7_64 := reached 20200901
theorem rule_8b3b780d39d7_64 (d : Nat) (h : check_8b3b780d39d7_64 d) (later : Nat) (le : d ≤ later) :
    check_8b3b780d39d7_64 later := reached_later h le
example : ¬ check_8b3b780d39d7_64 20200831 ∧ check_8b3b780d39d7_64 20200901 := by
  unfold check_8b3b780d39d7_64 reached
  decide

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第五十四条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5d0d9d206bc_54 := reached 20130101
theorem rule_a5d0d9d206bc_54 (d : Nat) (h : check_a5d0d9d206bc_54 d) (later : Nat) (le : d ≤ later) :
    check_a5d0d9d206bc_54 later := reached_later h le
example : ¬ check_a5d0d9d206bc_54 20121231 ∧ check_a5d0d9d206bc_54 20130101 := by
  unfold check_a5d0d9d206bc_54 reached
  decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第三十八条（节选）　本办法自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c64f659481e4_38 := reached 19991201
theorem rule_c64f659481e4_38 (d : Nat) (h : check_c64f659481e4_38 d) (later : Nat) (le : d ≤ later) :
    check_c64f659481e4_38 later := reached_later h le
example : ¬ check_c64f659481e4_38 19991130 ∧ check_c64f659481e4_38 19991201 := by
  unfold check_c64f659481e4_38 reached
  decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第六十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05ecc0f8c64e_61 (published day : Nat) := reached published day
theorem rule_05ecc0f8c64e_61 (published d later : Nat) (h : check_05ecc0f8c64e_61 published d) (le : d ≤ later) :
    check_05ecc0f8c64e_61 published later := reached_later h le
example : ¬ check_05ecc0f8c64e_61 20240229 20240228 := by
  unfold check_05ecc0f8c64e_61 reached
  decide
example : check_05ecc0f8c64e_61 20240229 20240229 ∧ check_05ecc0f8c64e_61 20240229 20240301 := by
  unfold check_05ecc0f8c64e_61 reached
  decide

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第四十一条（节选）　本办法自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbe5e9489fa4_41 := reached 20170301
theorem rule_dbe5e9489fa4_41 (d : Nat) (h : check_dbe5e9489fa4_41 d) (later : Nat) (le : d ≤ later) :
    check_dbe5e9489fa4_41 later := reached_later h le
example : ¬ check_dbe5e9489fa4_41 20170228 ∧ check_dbe5e9489fa4_41 20170301 := by
  unfold check_dbe5e9489fa4_41 reached
  decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0eb69eaf61a_36 (published day : Nat) := reached published day
theorem rule_c0eb69eaf61a_36 (published d later : Nat) (h : check_c0eb69eaf61a_36 published d) (le : d ≤ later) :
    check_c0eb69eaf61a_36 published later := reached_later h le
example : ¬ check_c0eb69eaf61a_36 20240229 20240228 := by
  unfold check_c0eb69eaf61a_36 reached
  decide
example : check_c0eb69eaf61a_36 20240229 20240229 ∧ check_c0eb69eaf61a_36 20240229 20240301 := by
  unfold check_c0eb69eaf61a_36 reached
  decide

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第二十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b8fd15e81d3_21 (published day : Nat) := reached published day
theorem rule_4b8fd15e81d3_21 (published d later : Nat) (h : check_4b8fd15e81d3_21 published d) (le : d ≤ later) :
    check_4b8fd15e81d3_21 published later := reached_later h le
example : ¬ check_4b8fd15e81d3_21 20240229 20240228 := by
  unfold check_4b8fd15e81d3_21 reached
  decide
example : check_4b8fd15e81d3_21 20240229 20240229 ∧ check_4b8fd15e81d3_21 20240229 20240301 := by
  unfold check_4b8fd15e81d3_21 reached
  decide

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20c636b1e497_28 (published day : Nat) := reached published day
theorem rule_20c636b1e497_28 (published d later : Nat) (h : check_20c636b1e497_28 published d) (le : d ≤ later) :
    check_20c636b1e497_28 published later := reached_later h le
example : ¬ check_20c636b1e497_28 20240229 20240228 := by
  unfold check_20c636b1e497_28 reached
  decide
example : check_20c636b1e497_28 20240229 20240229 ∧ check_20c636b1e497_28 20240229 20240301 := by
  unfold check_20c636b1e497_28 reached
  decide

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十六条（节选）　本办法自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c74f1b2cd4e7_26 := reached 20121101
theorem rule_c74f1b2cd4e7_26 (d : Nat) (h : check_c74f1b2cd4e7_26 d) (later : Nat) (le : d ≤ later) :
    check_c74f1b2cd4e7_26 later := reached_later h le
example : ¬ check_c74f1b2cd4e7_26 20121031 ∧ check_c74f1b2cd4e7_26 20121101 := by
  unfold check_c74f1b2cd4e7_26 reached
  decide

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十六条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cb8576f97a7_26 := reached 20130101
theorem rule_0cb8576f97a7_26 (d : Nat) (h : check_0cb8576f97a7_26 d) (later : Nat) (le : d ≤ later) :
    check_0cb8576f97a7_26 later := reached_later h le
example : ¬ check_0cb8576f97a7_26 20121231 ∧ check_0cb8576f97a7_26 20130101 := by
  unfold check_0cb8576f97a7_26 reached
  decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第五十一条（节选）　本办法自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e2c415bb730_51 := reached 20040101
theorem rule_2e2c415bb730_51 (d : Nat) (h : check_2e2c415bb730_51 d) (later : Nat) (le : d ≤ later) :
    check_2e2c415bb730_51 later := reached_later h le
example : ¬ check_2e2c415bb730_51 20031231 ∧ check_2e2c415bb730_51 20040101 := by
  unfold check_2e2c415bb730_51 reached
  decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第二十八条（节选）　本办法自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f837aac0764_28 := reached 20140301
theorem rule_7f837aac0764_28 (d : Nat) (h : check_7f837aac0764_28 d) (later : Nat) (le : d ≤ later) :
    check_7f837aac0764_28 later := reached_later h le
example : ¬ check_7f837aac0764_28 20140228 ∧ check_7f837aac0764_28 20140301 := by
  unfold check_7f837aac0764_28 reached
  decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第四十九条（节选）　本办法自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47bcc89184c6_49 := reached 20061201
theorem rule_47bcc89184c6_49 (d : Nat) (h : check_47bcc89184c6_49 d) (later : Nat) (le : d ≤ later) :
    check_47bcc89184c6_49 later := reached_later h le
example : ¬ check_47bcc89184c6_49 20061130 ∧ check_47bcc89184c6_49 20061201 := by
  unfold check_47bcc89184c6_49 reached
  decide

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第二十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfb3ec064d78_21 (published day : Nat) := reached published day
theorem rule_cfb3ec064d78_21 (published d later : Nat) (h : check_cfb3ec064d78_21 published d) (le : d ≤ later) :
    check_cfb3ec064d78_21 published later := reached_later h le
example : ¬ check_cfb3ec064d78_21 20240229 20240228 := by
  unfold check_cfb3ec064d78_21 reached
  decide
example : check_cfb3ec064d78_21 20240229 20240229 ∧ check_cfb3ec064d78_21 20240229 20240301 := by
  unfold check_cfb3ec064d78_21 reached
  decide

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8f99820d071_10 := reached 20160101
theorem rule_f8f99820d071_10 (d : Nat) (h : check_f8f99820d071_10 d) (later : Nat) (le : d ≤ later) :
    check_f8f99820d071_10 later := reached_later h le
example : ¬ check_f8f99820d071_10 20151231 ∧ check_f8f99820d071_10 20160101 := by
  unfold check_f8f99820d071_10 reached
  decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三十四条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a4c89ac941f_34 := reached 20100301
theorem rule_6a4c89ac941f_34 (d : Nat) (h : check_6a4c89ac941f_34 d) (later : Nat) (le : d ≤ later) :
    check_6a4c89ac941f_34 later := reached_later h le
example : ¬ check_6a4c89ac941f_34 20100228 ∧ check_6a4c89ac941f_34 20100301 := by
  unfold check_6a4c89ac941f_34 reached
  decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第四十六条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c2db3962bd1_46 := reached 20151201
theorem rule_1c2db3962bd1_46 (d : Nat) (h : check_1c2db3962bd1_46 d) (later : Nat) (le : d ≤ later) :
    check_1c2db3962bd1_46 later := reached_later h le
example : ¬ check_1c2db3962bd1_46 20151130 ∧ check_1c2db3962bd1_46 20151201 := by
  unfold check_1c2db3962bd1_46 reached
  decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十八条（节选）　本条例自2005年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dfc1a041c05_38 := reached 20050601
theorem rule_1dfc1a041c05_38 (d : Nat) (h : check_1dfc1a041c05_38 d) (later : Nat) (le : d ≤ later) :
    check_1dfc1a041c05_38 later := reached_later h le
example : ¬ check_1dfc1a041c05_38 20050531 ∧ check_1dfc1a041c05_38 20050601 := by
  unfold check_1dfc1a041c05_38 reached
  decide

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十九条（节选）　本规定自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fb6a990c229_19 := reached 20230101
theorem rule_6fb6a990c229_19 (d : Nat) (h : check_6fb6a990c229_19 d) (later : Nat) (le : d ≤ later) :
    check_6fb6a990c229_19 later := reached_later h le
example : ¬ check_6fb6a990c229_19 20221231 ∧ check_6fb6a990c229_19 20230101 := by
  unfold check_6fb6a990c229_19 reached
  decide

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十九条（节选）　本规定自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff8bfe264e50_29 := reached 20140101
theorem rule_ff8bfe264e50_29 (d : Nat) (h : check_ff8bfe264e50_29 d) (later : Nat) (le : d ≤ later) :
    check_ff8bfe264e50_29 later := reached_later h le
example : ¬ check_ff8bfe264e50_29 20131231 ∧ check_ff8bfe264e50_29 20140101 := by
  unfold check_ff8bfe264e50_29 reached
  decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十八条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afe5a4bb5fd6_38 := reached 20090301
theorem rule_afe5a4bb5fd6_38 (d : Nat) (h : check_afe5a4bb5fd6_38 d) (later : Nat) (le : d ≤ later) :
    check_afe5a4bb5fd6_38 later := reached_later h le
example : ¬ check_afe5a4bb5fd6_38 20090228 ∧ check_afe5a4bb5fd6_38 20090301 := by
  unfold check_afe5a4bb5fd6_38 reached
  decide

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十九条（节选）　本规定自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ca75783b055_19 := reached 20220301
theorem rule_7ca75783b055_19 (d : Nat) (h : check_7ca75783b055_19 d) (later : Nat) (le : d ≤ later) :
    check_7ca75783b055_19 later := reached_later h le
example : ¬ check_7ca75783b055_19 20220228 ∧ check_7ca75783b055_19 20220301 := by
  unfold check_7ca75783b055_19 reached
  decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第七十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d33e5e249ba3_78 (published day : Nat) := reached published day
theorem rule_d33e5e249ba3_78 (published d later : Nat) (h : check_d33e5e249ba3_78 published d) (le : d ≤ later) :
    check_d33e5e249ba3_78 published later := reached_later h le
example : ¬ check_d33e5e249ba3_78 20240229 20240228 := by
  unfold check_d33e5e249ba3_78 reached
  decide
example : check_d33e5e249ba3_78 20240229 20240229 ∧ check_d33e5e249ba3_78 20240229 20240301 := by
  unfold check_d33e5e249ba3_78 reached
  decide

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十六条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28bde0b0a6f8_66 := reached 20220801
theorem rule_28bde0b0a6f8_66 (d : Nat) (h : check_28bde0b0a6f8_66 d) (later : Nat) (le : d ≤ later) :
    check_28bde0b0a6f8_66 later := reached_later h le
example : ¬ check_28bde0b0a6f8_66 20220731 ∧ check_28bde0b0a6f8_66 20220801 := by
  unfold check_28bde0b0a6f8_66 reached
  decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五十五条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11269947277d_55 := reached 20110901
theorem rule_11269947277d_55 (d : Nat) (h : check_11269947277d_55 d) (later : Nat) (le : d ≤ later) :
    check_11269947277d_55 later := reached_later h le
example : ¬ check_11269947277d_55 20110831 ∧ check_11269947277d_55 20110901 := by
  unfold check_11269947277d_55 reached
  decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第五十八条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_733c1a1fa6bb_58 := reached 20120701
theorem rule_733c1a1fa6bb_58 (d : Nat) (h : check_733c1a1fa6bb_58 d) (later : Nat) (le : d ≤ later) :
    check_733c1a1fa6bb_58 later := reached_later h le
example : ¬ check_733c1a1fa6bb_58 20120630 ∧ check_733c1a1fa6bb_58 20120701 := by
  unfold check_733c1a1fa6bb_58 reached
  decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十九条（节选）　本条例自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0e88c5e36be_59 := reached 20130401
theorem rule_a0e88c5e36be_59 (d : Nat) (h : check_a0e88c5e36be_59 d) (later : Nat) (le : d ≤ later) :
    check_a0e88c5e36be_59 later := reached_later h le
example : ¬ check_a0e88c5e36be_59 20130331 ∧ check_a0e88c5e36be_59 20130401 := by
  unfold check_a0e88c5e36be_59 reached
  decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第五十条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_300eb0c46c61_50 := reached 20110901
theorem rule_300eb0c46c61_50 (d : Nat) (h : check_300eb0c46c61_50 d) (later : Nat) (le : d ≤ later) :
    check_300eb0c46c61_50 later := reached_later h le
example : ¬ check_300eb0c46c61_50 20110831 ∧ check_300eb0c46c61_50 20110901 := by
  unfold check_300eb0c46c61_50 reached
  decide

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十五条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b53dc4842997_45 := reached 20171201
theorem rule_b53dc4842997_45 (d : Nat) (h : check_b53dc4842997_45 d) (later : Nat) (le : d ≤ later) :
    check_b53dc4842997_45 later := reached_later h le
example : ¬ check_b53dc4842997_45 20171130 ∧ check_b53dc4842997_45 20171201 := by
  unfold check_b53dc4842997_45 reached
  decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十五条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd2c5a07b0f7_45 := reached 20071001
theorem rule_fd2c5a07b0f7_45 (d : Nat) (h : check_fd2c5a07b0f7_45 d) (later : Nat) (le : d ≤ later) :
    check_fd2c5a07b0f7_45 later := reached_later h le
example : ¬ check_fd2c5a07b0f7_45 20070930 ∧ check_fd2c5a07b0f7_45 20071001 := by
  unfold check_fd2c5a07b0f7_45 reached
  decide

end LocalLaw.Supplement
