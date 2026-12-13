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

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第四十三条（节选）　本条例自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ecad950d4b36_43 := reached 20060801
theorem rule_ecad950d4b36_43 (d : Nat) (h : check_ecad950d4b36_43 d) (later : Nat) (le : d ≤ later) :
    check_ecad950d4b36_43 later := reached_later h le
example : ¬ check_ecad950d4b36_43 20060731 ∧ check_ecad950d4b36_43 20060801 := by
  unfold check_ecad950d4b36_43 reached
  decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四十六条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0df11f840b3_46 := reached 20100101
theorem rule_a0df11f840b3_46 (d : Nat) (h : check_a0df11f840b3_46 d) (later : Nat) (le : d ≤ later) :
    check_a0df11f840b3_46 later := reached_later h le
example : ¬ check_a0df11f840b3_46 20091231 ∧ check_a0df11f840b3_46 20100101 := by
  unfold check_a0df11f840b3_46 reached
  decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第六十五条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2df52d3c7884_65 := reached 20120201
theorem rule_2df52d3c7884_65 (d : Nat) (h : check_2df52d3c7884_65 d) (later : Nat) (le : d ≤ later) :
    check_2df52d3c7884_65 later := reached_later h le
example : ¬ check_2df52d3c7884_65 20120131 ∧ check_2df52d3c7884_65 20120201 := by
  unfold check_2df52d3c7884_65 reached
  decide

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7056a9596333_31 (published day : Nat) := reached published day
theorem rule_7056a9596333_31 (published d later : Nat) (h : check_7056a9596333_31 published d) (le : d ≤ later) :
    check_7056a9596333_31 published later := reached_later h le
example : ¬ check_7056a9596333_31 20240229 20240228 := by
  unfold check_7056a9596333_31 reached
  decide
example : check_7056a9596333_31 20240229 20240229 ∧ check_7056a9596333_31 20240229 20240301 := by
  unfold check_7056a9596333_31 reached
  decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第四十一条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_764ab554921e_41 := reached 20121001
theorem rule_764ab554921e_41 (d : Nat) (h : check_764ab554921e_41 d) (later : Nat) (le : d ≤ later) :
    check_764ab554921e_41 later := reached_later h le
example : ¬ check_764ab554921e_41 20120930 ∧ check_764ab554921e_41 20121001 := by
  unfold check_764ab554921e_41 reached
  decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第五十六条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27bf1934bd0d_56 := reached 20170701
theorem rule_27bf1934bd0d_56 (d : Nat) (h : check_27bf1934bd0d_56 d) (later : Nat) (le : d ≤ later) :
    check_27bf1934bd0d_56 later := reached_later h le
example : ¬ check_27bf1934bd0d_56 20170630 ∧ check_27bf1934bd0d_56 20170701 := by
  unfold check_27bf1934bd0d_56 reached
  decide

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四十四条（节选）　本条例自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fa737f7272e_44 := reached 19950101
theorem rule_4fa737f7272e_44 (d : Nat) (h : check_4fa737f7272e_44 d) (later : Nat) (le : d ≤ later) :
    check_4fa737f7272e_44 later := reached_later h le
example : ¬ check_4fa737f7272e_44 19941231 ∧ check_4fa737f7272e_44 19950101 := by
  unfold check_4fa737f7272e_44 reached
  decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第五十七条（节选）　本条例自2021年6月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c209d22cd7_57 := reached 20210630
theorem rule_c2c209d22cd7_57 (d : Nat) (h : check_c2c209d22cd7_57 d) (later : Nat) (le : d ≤ later) :
    check_c2c209d22cd7_57 later := reached_later h le
example : ¬ check_c2c209d22cd7_57 20210629 ∧ check_c2c209d22cd7_57 20210630 := by
  unfold check_c2c209d22cd7_57 reached
  decide

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第十三条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd2936a0c4cb_13 (published day : Nat) := reached published day
theorem rule_cd2936a0c4cb_13 (published d later : Nat) (h : check_cd2936a0c4cb_13 published d) (le : d ≤ later) :
    check_cd2936a0c4cb_13 published later := reached_later h le
example : ¬ check_cd2936a0c4cb_13 20240229 20240228 := by
  unfold check_cd2936a0c4cb_13 reached
  decide
example : check_cd2936a0c4cb_13 20240229 20240229 ∧ check_cd2936a0c4cb_13 20240229 20240301 := by
  unfold check_cd2936a0c4cb_13 reached
  decide

/- 《江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0e45163ae4
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2e202db301c_5 (published day : Nat) := reached published day
theorem rule_e2e202db301c_5 (published d later : Nat) (h : check_e2e202db301c_5 published d) (le : d ≤ later) :
    check_e2e202db301c_5 published later := reached_later h le
example : ¬ check_e2e202db301c_5 20240229 20240228 := by
  unfold check_e2e202db301c_5 reached
  decide
example : check_e2e202db301c_5 20240229 20240229 ∧ check_e2e202db301c_5 20240229 20240301 := by
  unfold check_e2e202db301c_5 reached
  decide

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b9d75f7c1e4_37 (published day : Nat) := reached published day
theorem rule_5b9d75f7c1e4_37 (published d later : Nat) (h : check_5b9d75f7c1e4_37 published d) (le : d ≤ later) :
    check_5b9d75f7c1e4_37 published later := reached_later h le
example : ¬ check_5b9d75f7c1e4_37 20240229 20240228 := by
  unfold check_5b9d75f7c1e4_37 reached
  decide
example : check_5b9d75f7c1e4_37 20240229 20240229 ∧ check_5b9d75f7c1e4_37 20240229 20240301 := by
  unfold check_5b9d75f7c1e4_37 reached
  decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c00bf9c04d49_66 (published day : Nat) := reached published day
theorem rule_c00bf9c04d49_66 (published d later : Nat) (h : check_c00bf9c04d49_66 published d) (le : d ≤ later) :
    check_c00bf9c04d49_66 published later := reached_later h le
example : ¬ check_c00bf9c04d49_66 20240229 20240228 := by
  unfold check_c00bf9c04d49_66 reached
  decide
example : check_c00bf9c04d49_66 20240229 20240229 ∧ check_c00bf9c04d49_66 20240229 20240301 := by
  unfold check_c00bf9c04d49_66 reached
  decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第四十三条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_835ef11d152a_43 := reached 20131101
theorem rule_835ef11d152a_43 (d : Nat) (h : check_835ef11d152a_43 d) (later : Nat) (le : d ≤ later) :
    check_835ef11d152a_43 later := reached_later h le
example : ¬ check_835ef11d152a_43 20131031 ∧ check_835ef11d152a_43 20131101 := by
  unfold check_835ef11d152a_43 reached
  decide

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第三十条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b1dfaaef8bd_30 := reached 20140101
theorem rule_0b1dfaaef8bd_30 (d : Nat) (h : check_0b1dfaaef8bd_30 d) (later : Nat) (le : d ≤ later) :
    check_0b1dfaaef8bd_30 later := reached_later h le
example : ¬ check_0b1dfaaef8bd_30 20131231 ∧ check_0b1dfaaef8bd_30 20140101 := by
  unfold check_0b1dfaaef8bd_30 reached
  decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第三十四条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c6fca3bdf23_34 := reached 20060101
theorem rule_9c6fca3bdf23_34 (d : Nat) (h : check_9c6fca3bdf23_34 d) (later : Nat) (le : d ≤ later) :
    check_9c6fca3bdf23_34 later := reached_later h le
example : ¬ check_9c6fca3bdf23_34 20051231 ∧ check_9c6fca3bdf23_34 20060101 := by
  unfold check_9c6fca3bdf23_34 reached
  decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十七条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec49ceb88006_57 := reached 20161201
theorem rule_ec49ceb88006_57 (d : Nat) (h : check_ec49ceb88006_57 d) (later : Nat) (le : d ≤ later) :
    check_ec49ceb88006_57 later := reached_later h le
example : ¬ check_ec49ceb88006_57 20161130 ∧ check_ec49ceb88006_57 20161201 := by
  unfold check_ec49ceb88006_57 reached
  decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第二十五条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d2f0703a737_25 := reached 20040901
theorem rule_5d2f0703a737_25 (d : Nat) (h : check_5d2f0703a737_25 d) (later : Nat) (le : d ≤ later) :
    check_5d2f0703a737_25 later := reached_later h le
example : ¬ check_5d2f0703a737_25 20040831 ∧ check_5d2f0703a737_25 20040901 := by
  unfold check_5d2f0703a737_25 reached
  decide

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第二十条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9342f51833b_20 := reached 20080701
theorem rule_e9342f51833b_20 (d : Nat) (h : check_e9342f51833b_20 d) (later : Nat) (le : d ≤ later) :
    check_e9342f51833b_20 later := reached_later h le
example : ¬ check_e9342f51833b_20 20080630 ∧ check_e9342f51833b_20 20080701 := by
  unfold check_e9342f51833b_20 reached
  decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第三十五条（节选）　本条例自2000年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_496b06ea21d0_35 := reached 20000801
theorem rule_496b06ea21d0_35 (d : Nat) (h : check_496b06ea21d0_35 d) (later : Nat) (le : d ≤ later) :
    check_496b06ea21d0_35 later := reached_later h le
example : ¬ check_496b06ea21d0_35 20000731 ∧ check_496b06ea21d0_35 20000801 := by
  unfold check_496b06ea21d0_35 reached
  decide

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_884a6399b243_11 (published day : Nat) := reached published day
theorem rule_884a6399b243_11 (published d later : Nat) (h : check_884a6399b243_11 published d) (le : d ≤ later) :
    check_884a6399b243_11 published later := reached_later h le
example : ¬ check_884a6399b243_11 20240229 20240228 := by
  unfold check_884a6399b243_11 reached
  decide
example : check_884a6399b243_11 20240229 20240229 ∧ check_884a6399b243_11 20240229 20240301 := by
  unfold check_884a6399b243_11 reached
  decide

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a748fcf009d4_19 (published day : Nat) := reached published day
theorem rule_a748fcf009d4_19 (published d later : Nat) (h : check_a748fcf009d4_19 published d) (le : d ≤ later) :
    check_a748fcf009d4_19 published later := reached_later h le
example : ¬ check_a748fcf009d4_19 20240229 20240228 := by
  unfold check_a748fcf009d4_19 reached
  decide
example : check_a748fcf009d4_19 20240229 20240229 ∧ check_a748fcf009d4_19 20240229 20240301 := by
  unfold check_a748fcf009d4_19 reached
  decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二十八条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c0f1066c9fe_28 := reached 20050101
theorem rule_8c0f1066c9fe_28 (d : Nat) (h : check_8c0f1066c9fe_28 d) (later : Nat) (le : d ≤ later) :
    check_8c0f1066c9fe_28 later := reached_later h le
example : ¬ check_8c0f1066c9fe_28 20041231 ∧ check_8c0f1066c9fe_28 20050101 := by
  unfold check_8c0f1066c9fe_28 reached
  decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第五十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8654a3aeaf9c_52 := reached 20220101
theorem rule_8654a3aeaf9c_52 (d : Nat) (h : check_8654a3aeaf9c_52 d) (later : Nat) (le : d ≤ later) :
    check_8654a3aeaf9c_52 later := reached_later h le
example : ¬ check_8654a3aeaf9c_52 20211231 ∧ check_8654a3aeaf9c_52 20220101 := by
  unfold check_8654a3aeaf9c_52 reached
  decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第二十一条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2928b3afe208_21 := reached 19971001
theorem rule_2928b3afe208_21 (d : Nat) (h : check_2928b3afe208_21 d) (later : Nat) (le : d ≤ later) :
    check_2928b3afe208_21 later := reached_later h le
example : ¬ check_2928b3afe208_21 19970930 ∧ check_2928b3afe208_21 19971001 := by
  unfold check_2928b3afe208_21 reached
  decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五十四条（节选）　本条例自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce5dd1c93fb7_54 := reached 20080901
theorem rule_ce5dd1c93fb7_54 (d : Nat) (h : check_ce5dd1c93fb7_54 d) (later : Nat) (le : d ≤ later) :
    check_ce5dd1c93fb7_54 later := reached_later h le
example : ¬ check_ce5dd1c93fb7_54 20080831 ∧ check_ce5dd1c93fb7_54 20080901 := by
  unfold check_ce5dd1c93fb7_54 reached
  decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第五十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da1a1e9ed21e_56 := reached 20080101
theorem rule_da1a1e9ed21e_56 (d : Nat) (h : check_da1a1e9ed21e_56 d) (later : Nat) (le : d ≤ later) :
    check_da1a1e9ed21e_56 later := reached_later h le
example : ¬ check_da1a1e9ed21e_56 20071231 ∧ check_da1a1e9ed21e_56 20080101 := by
  unfold check_da1a1e9ed21e_56 reached
  decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第六十条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9daca2d18a89_60 := reached 20171001
theorem rule_9daca2d18a89_60 (d : Nat) (h : check_9daca2d18a89_60 d) (later : Nat) (le : d ≤ later) :
    check_9daca2d18a89_60 later := reached_later h le
example : ¬ check_9daca2d18a89_60 20170930 ∧ check_9daca2d18a89_60 20171001 := by
  unfold check_9daca2d18a89_60 reached
  decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第五十一条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71ae564d8fc3_51 := reached 20240301
theorem rule_71ae564d8fc3_51 (d : Nat) (h : check_71ae564d8fc3_51 d) (later : Nat) (le : d ≤ later) :
    check_71ae564d8fc3_51 later := reached_later h le
example : ¬ check_71ae564d8fc3_51 20240229 ∧ check_71ae564d8fc3_51 20240301 := by
  unfold check_71ae564d8fc3_51 reached
  decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十六条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3e0c991adfe_46 := reached 20120101
theorem rule_b3e0c991adfe_46 (d : Nat) (h : check_b3e0c991adfe_46 d) (later : Nat) (le : d ≤ later) :
    check_b3e0c991adfe_46 later := reached_later h le
example : ¬ check_b3e0c991adfe_46 20111231 ∧ check_b3e0c991adfe_46 20120101 := by
  unfold check_b3e0c991adfe_46 reached
  decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第三十三条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56059db365a8_33 := reached 20081101
theorem rule_56059db365a8_33 (d : Nat) (h : check_56059db365a8_33 d) (later : Nat) (le : d ≤ later) :
    check_56059db365a8_33 later := reached_later h le
example : ¬ check_56059db365a8_33 20081031 ∧ check_56059db365a8_33 20081101 := by
  unfold check_56059db365a8_33 reached
  decide

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第三十一条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be3134af0827_31 := reached 20141001
theorem rule_be3134af0827_31 (d : Nat) (h : check_be3134af0827_31 d) (later : Nat) (le : d ≤ later) :
    check_be3134af0827_31 later := reached_later h le
example : ¬ check_be3134af0827_31 20140930 ∧ check_be3134af0827_31 20141001 := by
  unfold check_be3134af0827_31 reached
  decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第五十五条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_246ea1019564_55 := reached 20050901
theorem rule_246ea1019564_55 (d : Nat) (h : check_246ea1019564_55 d) (later : Nat) (le : d ≤ later) :
    check_246ea1019564_55 later := reached_later h le
example : ¬ check_246ea1019564_55 20050831 ∧ check_246ea1019564_55 20050901 := by
  unfold check_246ea1019564_55 reached
  decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第三十七条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03cd4416a7de_37 := reached 20031101
theorem rule_03cd4416a7de_37 (d : Nat) (h : check_03cd4416a7de_37 d) (later : Nat) (le : d ≤ later) :
    check_03cd4416a7de_37 later := reached_later h le
example : ¬ check_03cd4416a7de_37 20031031 ∧ check_03cd4416a7de_37 20031101 := by
  unfold check_03cd4416a7de_37 reached
  decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第十八条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_414b86f3c3b1_18 := reached 20071001
theorem rule_414b86f3c3b1_18 (d : Nat) (h : check_414b86f3c3b1_18 d) (later : Nat) (le : d ≤ later) :
    check_414b86f3c3b1_18 later := reached_later h le
example : ¬ check_414b86f3c3b1_18 20070930 ∧ check_414b86f3c3b1_18 20071001 := by
  unfold check_414b86f3c3b1_18 reached
  decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第三十四条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0bce740ef96_34 := reached 20130101
theorem rule_d0bce740ef96_34 (d : Nat) (h : check_d0bce740ef96_34 d) (later : Nat) (le : d ≤ later) :
    check_d0bce740ef96_34 later := reached_later h le
example : ¬ check_d0bce740ef96_34 20121231 ∧ check_d0bce740ef96_34 20130101 := by
  unfold check_d0bce740ef96_34 reached
  decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第三十七条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68b5880eb965_37 := reached 20030901
theorem rule_68b5880eb965_37 (d : Nat) (h : check_68b5880eb965_37 d) (later : Nat) (le : d ≤ later) :
    check_68b5880eb965_37 later := reached_later h le
example : ¬ check_68b5880eb965_37 20030831 ∧ check_68b5880eb965_37 20030901 := by
  unfold check_68b5880eb965_37 reached
  decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第三十条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eebe8a9883e1_30 := reached 20050101
theorem rule_eebe8a9883e1_30 (d : Nat) (h : check_eebe8a9883e1_30 d) (later : Nat) (le : d ≤ later) :
    check_eebe8a9883e1_30 later := reached_later h le
example : ¬ check_eebe8a9883e1_30 20041231 ∧ check_eebe8a9883e1_30 20050101 := by
  unfold check_eebe8a9883e1_30 reached
  decide

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第二十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19dd859fe38f_20 := reached 20160101
theorem rule_19dd859fe38f_20 (d : Nat) (h : check_19dd859fe38f_20 d) (later : Nat) (le : d ≤ later) :
    check_19dd859fe38f_20 later := reached_later h le
example : ¬ check_19dd859fe38f_20 20151231 ∧ check_19dd859fe38f_20 20160101 := by
  unfold check_19dd859fe38f_20 reached
  decide

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb2e093ab1c9_17 (published day : Nat) := reached published day
theorem rule_fb2e093ab1c9_17 (published d later : Nat) (h : check_fb2e093ab1c9_17 published d) (le : d ≤ later) :
    check_fb2e093ab1c9_17 published later := reached_later h le
example : ¬ check_fb2e093ab1c9_17 20240229 20240228 := by
  unfold check_fb2e093ab1c9_17 reached
  decide
example : check_fb2e093ab1c9_17 20240229 20240229 ∧ check_fb2e093ab1c9_17 20240229 20240301 := by
  unfold check_fb2e093ab1c9_17 reached
  decide

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十八条（节选）　本条例自1997年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7380a93e5b7d_28 := reached 19970301
theorem rule_7380a93e5b7d_28 (d : Nat) (h : check_7380a93e5b7d_28 d) (later : Nat) (le : d ≤ later) :
    check_7380a93e5b7d_28 later := reached_later h le
example : ¬ check_7380a93e5b7d_28 19970228 ∧ check_7380a93e5b7d_28 19970301 := by
  unfold check_7380a93e5b7d_28 reached
  decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第五十二条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ae6630cecfb_52 := reached 20131001
theorem rule_7ae6630cecfb_52 (d : Nat) (h : check_7ae6630cecfb_52 d) (later : Nat) (le : d ≤ later) :
    check_7ae6630cecfb_52 later := reached_later h le
example : ¬ check_7ae6630cecfb_52 20130930 ∧ check_7ae6630cecfb_52 20131001 := by
  unfold check_7ae6630cecfb_52 reached
  decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十七条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1b3cf9d3cad_77 := reached 20100801
theorem rule_e1b3cf9d3cad_77 (d : Nat) (h : check_e1b3cf9d3cad_77 d) (later : Nat) (le : d ≤ later) :
    check_e1b3cf9d3cad_77 later := reached_later h le
example : ¬ check_e1b3cf9d3cad_77 20100731 ∧ check_e1b3cf9d3cad_77 20100801 := by
  unfold check_e1b3cf9d3cad_77 reached
  decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第三十一条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_466bca7dd46a_31 := reached 20080301
theorem rule_466bca7dd46a_31 (d : Nat) (h : check_466bca7dd46a_31 d) (later : Nat) (le : d ≤ later) :
    check_466bca7dd46a_31 later := reached_later h le
example : ¬ check_466bca7dd46a_31 20080229 ∧ check_466bca7dd46a_31 20080301 := by
  unfold check_466bca7dd46a_31 reached
  decide

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第四十三条（节选）　本条例自1995年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a05f7f7fd9a_43 := reached 19950601
theorem rule_0a05f7f7fd9a_43 (d : Nat) (h : check_0a05f7f7fd9a_43 d) (later : Nat) (le : d ≤ later) :
    check_0a05f7f7fd9a_43 later := reached_later h le
example : ¬ check_0a05f7f7fd9a_43 19950531 ∧ check_0a05f7f7fd9a_43 19950601 := by
  unfold check_0a05f7f7fd9a_43 reached
  decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第八十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22c0a992b1de_82 := reached 20170301
theorem rule_22c0a992b1de_82 (d : Nat) (h : check_22c0a992b1de_82 d) (later : Nat) (le : d ≤ later) :
    check_22c0a992b1de_82 later := reached_later h le
example : ¬ check_22c0a992b1de_82 20170228 ∧ check_22c0a992b1de_82 20170301 := by
  unfold check_22c0a992b1de_82 reached
  decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第四十条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d7e5fd787dc_40 := reached 20070701
theorem rule_6d7e5fd787dc_40 (d : Nat) (h : check_6d7e5fd787dc_40 d) (later : Nat) (le : d ≤ later) :
    check_6d7e5fd787dc_40 later := reached_later h le
example : ¬ check_6d7e5fd787dc_40 20070630 ∧ check_6d7e5fd787dc_40 20070701 := by
  unfold check_6d7e5fd787dc_40 reached
  decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十六条（节选）　本办法自1999年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_313f0374b5f5_46 := reached 19990801
theorem rule_313f0374b5f5_46 (d : Nat) (h : check_313f0374b5f5_46 d) (later : Nat) (le : d ≤ later) :
    check_313f0374b5f5_46 later := reached_later h le
example : ¬ check_313f0374b5f5_46 19990731 ∧ check_313f0374b5f5_46 19990801 := by
  unfold check_313f0374b5f5_46 reached
  decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第四十条（节选）　本办法自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_306f0468118d_40 := reached 20020301
theorem rule_306f0468118d_40 (d : Nat) (h : check_306f0468118d_40 d) (later : Nat) (le : d ≤ later) :
    check_306f0468118d_40 later := reached_later h le
example : ¬ check_306f0468118d_40 20020228 ∧ check_306f0468118d_40 20020301 := by
  unfold check_306f0468118d_40 reached
  decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第四十二条（节选）　本办法自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edbfb52739d6_42 := reached 20120801
theorem rule_edbfb52739d6_42 (d : Nat) (h : check_edbfb52739d6_42 d) (later : Nat) (le : d ≤ later) :
    check_edbfb52739d6_42 later := reached_later h le
example : ¬ check_edbfb52739d6_42 20120731 ∧ check_edbfb52739d6_42 20120801 := by
  unfold check_edbfb52739d6_42 reached
  decide

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十五条（节选）　本办法自1995年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87477599c5d5_35 := reached 19950201
theorem rule_87477599c5d5_35 (d : Nat) (h : check_87477599c5d5_35 d) (later : Nat) (le : d ≤ later) :
    check_87477599c5d5_35 later := reached_later h le
example : ¬ check_87477599c5d5_35 19950131 ∧ check_87477599c5d5_35 19950201 := by
  unfold check_87477599c5d5_35 reached
  decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十五条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e091b4510f99_55 := reached 20071001
theorem rule_e091b4510f99_55 (d : Nat) (h : check_e091b4510f99_55 d) (later : Nat) (le : d ≤ later) :
    check_e091b4510f99_55 later := reached_later h le
example : ¬ check_e091b4510f99_55 20070930 ∧ check_e091b4510f99_55 20071001 := by
  unfold check_e091b4510f99_55 reached
  decide

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第三十条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5347b250296c_30 := reached 20110101
theorem rule_5347b250296c_30 (d : Nat) (h : check_5347b250296c_30 d) (later : Nat) (le : d ≤ later) :
    check_5347b250296c_30 later := reached_later h le
example : ¬ check_5347b250296c_30 20101231 ∧ check_5347b250296c_30 20110101 := by
  unfold check_5347b250296c_30 reached
  decide

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第三十三条（节选）　本办法自1995年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd1eb8dfc463_33 := reached 19950201
theorem rule_cd1eb8dfc463_33 (d : Nat) (h : check_cd1eb8dfc463_33 d) (later : Nat) (le : d ≤ later) :
    check_cd1eb8dfc463_33 later := reached_later h le
example : ¬ check_cd1eb8dfc463_33 19950131 ∧ check_cd1eb8dfc463_33 19950201 := by
  unfold check_cd1eb8dfc463_33 reached
  decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d0fd4af6e80_48 (published day : Nat) := reached published day
theorem rule_3d0fd4af6e80_48 (published d later : Nat) (h : check_3d0fd4af6e80_48 published d) (le : d ≤ later) :
    check_3d0fd4af6e80_48 published later := reached_later h le
example : ¬ check_3d0fd4af6e80_48 20240229 20240228 := by
  unfold check_3d0fd4af6e80_48 reached
  decide
example : check_3d0fd4af6e80_48 20240229 20240229 ∧ check_3d0fd4af6e80_48 20240229 20240301 := by
  unfold check_3d0fd4af6e80_48 reached
  decide

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fac66943432_28 (published day : Nat) := reached published day
theorem rule_4fac66943432_28 (published d later : Nat) (h : check_4fac66943432_28 published d) (le : d ≤ later) :
    check_4fac66943432_28 published later := reached_later h le
example : ¬ check_4fac66943432_28 20240229 20240228 := by
  unfold check_4fac66943432_28 reached
  decide
example : check_4fac66943432_28 20240229 20240229 ∧ check_4fac66943432_28 20240229 20240301 := by
  unfold check_4fac66943432_28 reached
  decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第七十一条（节选）　本办法自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db8c38cd5f79_71 := reached 20141001
theorem rule_db8c38cd5f79_71 (d : Nat) (h : check_db8c38cd5f79_71 d) (later : Nat) (le : d ≤ later) :
    check_db8c38cd5f79_71 later := reached_later h le
example : ¬ check_db8c38cd5f79_71 20140930 ∧ check_db8c38cd5f79_71 20141001 := by
  unfold check_db8c38cd5f79_71 reached
  decide

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_653be1cb680f_32 (published day : Nat) := reached published day
theorem rule_653be1cb680f_32 (published d later : Nat) (h : check_653be1cb680f_32 published d) (le : d ≤ later) :
    check_653be1cb680f_32 published later := reached_later h le
example : ¬ check_653be1cb680f_32 20240229 20240228 := by
  unfold check_653be1cb680f_32 reached
  decide
example : check_653be1cb680f_32 20240229 20240229 ∧ check_653be1cb680f_32 20240229 20240301 := by
  unfold check_653be1cb680f_32 reached
  decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a76189e16ff2_26 (published day : Nat) := reached published day
theorem rule_a76189e16ff2_26 (published d later : Nat) (h : check_a76189e16ff2_26 published d) (le : d ≤ later) :
    check_a76189e16ff2_26 published later := reached_later h le
example : ¬ check_a76189e16ff2_26 20240229 20240228 := by
  unfold check_a76189e16ff2_26 reached
  decide
example : check_a76189e16ff2_26 20240229 20240229 ∧ check_a76189e16ff2_26 20240229 20240301 := by
  unfold check_a76189e16ff2_26 reached
  decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三十四条（节选）　本办法自1999年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_930992925cd6_34 := reached 19990601
theorem rule_930992925cd6_34 (d : Nat) (h : check_930992925cd6_34 d) (later : Nat) (le : d ≤ later) :
    check_930992925cd6_34 later := reached_later h le
example : ¬ check_930992925cd6_34 19990531 ∧ check_930992925cd6_34 19990601 := by
  unfold check_930992925cd6_34 reached
  decide

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十七条（节选）　本办法自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9cd050fb1b9_37 := reached 20011201
theorem rule_f9cd050fb1b9_37 (d : Nat) (h : check_f9cd050fb1b9_37 d) (later : Nat) (le : d ≤ later) :
    check_f9cd050fb1b9_37 later := reached_later h le
example : ¬ check_f9cd050fb1b9_37 20011130 ∧ check_f9cd050fb1b9_37 20011201 := by
  unfold check_f9cd050fb1b9_37 reached
  decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第四十五条（节选）　本办法自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9635c3aa9001_45 := reached 20120901
theorem rule_9635c3aa9001_45 (d : Nat) (h : check_9635c3aa9001_45 d) (later : Nat) (le : d ≤ later) :
    check_9635c3aa9001_45 later := reached_later h le
example : ¬ check_9635c3aa9001_45 20120831 ∧ check_9635c3aa9001_45 20120901 := by
  unfold check_9635c3aa9001_45 reached
  decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第七十六条（节选）　本办法自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35382b1984c0_76 := reached 20151201
theorem rule_35382b1984c0_76 (d : Nat) (h : check_35382b1984c0_76 d) (later : Nat) (le : d ≤ later) :
    check_35382b1984c0_76 later := reached_later h le
example : ¬ check_35382b1984c0_76 20151130 ∧ check_35382b1984c0_76 20151201 := by
  unfold check_35382b1984c0_76 reached
  decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第三十四条（节选）　本办法自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_837e4969f6ce_34 := reached 20001201
theorem rule_837e4969f6ce_34 (d : Nat) (h : check_837e4969f6ce_34 d) (later : Nat) (le : d ≤ later) :
    check_837e4969f6ce_34 later := reached_later h le
example : ¬ check_837e4969f6ce_34 20001130 ∧ check_837e4969f6ce_34 20001201 := by
  unfold check_837e4969f6ce_34 reached
  decide

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_161d08e058a3_29 (published day : Nat) := reached published day
theorem rule_161d08e058a3_29 (published d later : Nat) (h : check_161d08e058a3_29 published d) (le : d ≤ later) :
    check_161d08e058a3_29 published later := reached_later h le
example : ¬ check_161d08e058a3_29 20240229 20240228 := by
  unfold check_161d08e058a3_29 reached
  decide
example : check_161d08e058a3_29 20240229 20240229 ∧ check_161d08e058a3_29 20240229 20240301 := by
  unfold check_161d08e058a3_29 reached
  decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第六十四条（节选）　本办法自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0a3e8b3a550_64 := reached 20170101
theorem rule_a0a3e8b3a550_64 (d : Nat) (h : check_a0a3e8b3a550_64 d) (later : Nat) (le : d ≤ later) :
    check_a0a3e8b3a550_64 later := reached_later h le
example : ¬ check_a0a3e8b3a550_64 20161231 ∧ check_a0a3e8b3a550_64 20170101 := by
  unfold check_a0a3e8b3a550_64 reached
  decide

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第四十三条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c18e0e5a40f5_43 := reached 20131001
theorem rule_c18e0e5a40f5_43 (d : Nat) (h : check_c18e0e5a40f5_43 d) (later : Nat) (le : d ≤ later) :
    check_c18e0e5a40f5_43 later := reached_later h le
example : ¬ check_c18e0e5a40f5_43 20130930 ∧ check_c18e0e5a40f5_43 20131001 := by
  unfold check_c18e0e5a40f5_43 reached
  decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一百零八条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_618dfc6ecd17_108 := reached 20090101
theorem rule_618dfc6ecd17_108 (d : Nat) (h : check_618dfc6ecd17_108 d) (later : Nat) (le : d ≤ later) :
    check_618dfc6ecd17_108 later := reached_later h le
example : ¬ check_618dfc6ecd17_108 20081231 ∧ check_618dfc6ecd17_108 20090101 := by
  unfold check_618dfc6ecd17_108 reached
  decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_406dceff1c4c_28 (published day : Nat) := reached published day
theorem rule_406dceff1c4c_28 (published d later : Nat) (h : check_406dceff1c4c_28 published d) (le : d ≤ later) :
    check_406dceff1c4c_28 published later := reached_later h le
example : ¬ check_406dceff1c4c_28 20240229 20240228 := by
  unfold check_406dceff1c4c_28 reached
  decide
example : check_406dceff1c4c_28 20240229 20240229 ∧ check_406dceff1c4c_28 20240229 20240301 := by
  unfold check_406dceff1c4c_28 reached
  decide

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第十一条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0244fceb1a24_11 := reached 20160101
theorem rule_0244fceb1a24_11 (d : Nat) (h : check_0244fceb1a24_11 d) (later : Nat) (le : d ≤ later) :
    check_0244fceb1a24_11 later := reached_later h le
example : ¬ check_0244fceb1a24_11 20151231 ∧ check_0244fceb1a24_11 20160101 := by
  unfold check_0244fceb1a24_11 reached
  decide

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第三十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87b30ca91a15_32 := reached 20190101
theorem rule_87b30ca91a15_32 (d : Nat) (h : check_87b30ca91a15_32 d) (later : Nat) (le : d ≤ later) :
    check_87b30ca91a15_32 later := reached_later h le
example : ¬ check_87b30ca91a15_32 20181231 ∧ check_87b30ca91a15_32 20190101 := by
  unfold check_87b30ca91a15_32 reached
  decide

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第五十五条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b27ad4300a79_55 := reached 20130101
theorem rule_b27ad4300a79_55 (d : Nat) (h : check_b27ad4300a79_55 d) (later : Nat) (le : d ≤ later) :
    check_b27ad4300a79_55 later := reached_later h le
example : ¬ check_b27ad4300a79_55 20121231 ∧ check_b27ad4300a79_55 20130101 := by
  unfold check_b27ad4300a79_55 reached
  decide

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十九条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54b4d3be4eb1_49 := reached 20181201
theorem rule_54b4d3be4eb1_49 (d : Nat) (h : check_54b4d3be4eb1_49 d) (later : Nat) (le : d ≤ later) :
    check_54b4d3be4eb1_49 later := reached_later h le
example : ¬ check_54b4d3be4eb1_49 20181130 ∧ check_54b4d3be4eb1_49 20181201 := by
  unfold check_54b4d3be4eb1_49 reached
  decide

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十五条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cb481994a2c_35 := reached 20020301
theorem rule_6cb481994a2c_35 (d : Nat) (h : check_6cb481994a2c_35 d) (later : Nat) (le : d ≤ later) :
    check_6cb481994a2c_35 later := reached_later h le
example : ¬ check_6cb481994a2c_35 20020228 ∧ check_6cb481994a2c_35 20020301 := by
  unfold check_6cb481994a2c_35 reached
  decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第六十一条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57e3d3b5b0ff_61 := reached 20090501
theorem rule_57e3d3b5b0ff_61 (d : Nat) (h : check_57e3d3b5b0ff_61 d) (later : Nat) (le : d ≤ later) :
    check_57e3d3b5b0ff_61 later := reached_later h le
example : ¬ check_57e3d3b5b0ff_61 20090430 ∧ check_57e3d3b5b0ff_61 20090501 := by
  unfold check_57e3d3b5b0ff_61 reached
  decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第四十条（节选）　本办法自1991年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a044e6e804ab_40 := reached 19910101
theorem rule_a044e6e804ab_40 (d : Nat) (h : check_a044e6e804ab_40 d) (later : Nat) (le : d ≤ later) :
    check_a044e6e804ab_40 later := reached_later h le
example : ¬ check_a044e6e804ab_40 19901231 ∧ check_a044e6e804ab_40 19910101 := by
  unfold check_a044e6e804ab_40 reached
  decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第三十三条（节选）　本条例自1996年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c771d5297f5d_33 := reached 19960601
theorem rule_c771d5297f5d_33 (d : Nat) (h : check_c771d5297f5d_33 d) (later : Nat) (le : d ≤ later) :
    check_c771d5297f5d_33 later := reached_later h le
example : ¬ check_c771d5297f5d_33 19960531 ∧ check_c771d5297f5d_33 19960601 := by
  unfold check_c771d5297f5d_33 reached
  decide

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第六十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27be0a16f300_63 := reached 20230101
theorem rule_27be0a16f300_63 (d : Nat) (h : check_27be0a16f300_63 d) (later : Nat) (le : d ≤ later) :
    check_27be0a16f300_63 later := reached_later h le
example : ¬ check_27be0a16f300_63 20221231 ∧ check_27be0a16f300_63 20230101 := by
  unfold check_27be0a16f300_63 reached
  decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第四十二条（节选）　本条例自1994年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c7c0a43d31e_42 := reached 19941201
theorem rule_3c7c0a43d31e_42 (d : Nat) (h : check_3c7c0a43d31e_42 d) (later : Nat) (le : d ≤ later) :
    check_3c7c0a43d31e_42 later := reached_later h le
example : ¬ check_3c7c0a43d31e_42 19941130 ∧ check_3c7c0a43d31e_42 19941201 := by
  unfold check_3c7c0a43d31e_42 reached
  decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第五十一条（节选）　本条例自2000年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d837087e819_51 := reached 20000301
theorem rule_8d837087e819_51 (d : Nat) (h : check_8d837087e819_51 d) (later : Nat) (le : d ≤ later) :
    check_8d837087e819_51 later := reached_later h le
example : ¬ check_8d837087e819_51 20000229 ∧ check_8d837087e819_51 20000301 := by
  unfold check_8d837087e819_51 reached
  decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十九条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1f4b07838ae_39 := reached 19971001
theorem rule_b1f4b07838ae_39 (d : Nat) (h : check_b1f4b07838ae_39 d) (later : Nat) (le : d ≤ later) :
    check_b1f4b07838ae_39 later := reached_later h le
example : ¬ check_b1f4b07838ae_39 19970930 ∧ check_b1f4b07838ae_39 19971001 := by
  unfold check_b1f4b07838ae_39 reached
  decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第五十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d543a621503f_50 := reached 20211001
theorem rule_d543a621503f_50 (d : Nat) (h : check_d543a621503f_50 d) (later : Nat) (le : d ≤ later) :
    check_d543a621503f_50 later := reached_later h le
example : ¬ check_d543a621503f_50 20210930 ∧ check_d543a621503f_50 20211001 := by
  unfold check_d543a621503f_50 reached
  decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第三十三条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1007b3c4dc5_33 := reached 20010301
theorem rule_c1007b3c4dc5_33 (d : Nat) (h : check_c1007b3c4dc5_33 d) (later : Nat) (le : d ≤ later) :
    check_c1007b3c4dc5_33 later := reached_later h le
example : ¬ check_c1007b3c4dc5_33 20010228 ∧ check_c1007b3c4dc5_33 20010301 := by
  unfold check_c1007b3c4dc5_33 reached
  decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第三十三条（节选）　本条例自1991年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36dcc2842532_33 := reached 19911001
theorem rule_36dcc2842532_33 (d : Nat) (h : check_36dcc2842532_33 d) (later : Nat) (le : d ≤ later) :
    check_36dcc2842532_33 later := reached_later h le
example : ¬ check_36dcc2842532_33 19910930 ∧ check_36dcc2842532_33 19911001 := by
  unfold check_36dcc2842532_33 reached
  decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第五十条（节选）　本条例自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71cb889bf1d7_50 := reached 20101101
theorem rule_71cb889bf1d7_50 (d : Nat) (h : check_71cb889bf1d7_50 d) (later : Nat) (le : d ≤ later) :
    check_71cb889bf1d7_50 later := reached_later h le
example : ¬ check_71cb889bf1d7_50 20101031 ∧ check_71cb889bf1d7_50 20101101 := by
  unfold check_71cb889bf1d7_50 reached
  decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第四十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1034aad14dff_48 := reached 20150101
theorem rule_1034aad14dff_48 (d : Nat) (h : check_1034aad14dff_48 d) (later : Nat) (le : d ≤ later) :
    check_1034aad14dff_48 later := reached_later h le
example : ¬ check_1034aad14dff_48 20141231 ∧ check_1034aad14dff_48 20150101 := by
  unfold check_1034aad14dff_48 reached
  decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第五十一条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd47c9e6c64a_51 := reached 20070101
theorem rule_bd47c9e6c64a_51 (d : Nat) (h : check_bd47c9e6c64a_51 d) (later : Nat) (le : d ≤ later) :
    check_bd47c9e6c64a_51 later := reached_later h le
example : ¬ check_bd47c9e6c64a_51 20061231 ∧ check_bd47c9e6c64a_51 20070101 := by
  unfold check_bd47c9e6c64a_51 reached
  decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第七十六条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2e73a7c2a80_76 := reached 20151001
theorem rule_d2e73a7c2a80_76 (d : Nat) (h : check_d2e73a7c2a80_76 d) (later : Nat) (le : d ≤ later) :
    check_d2e73a7c2a80_76 later := reached_later h le
example : ¬ check_d2e73a7c2a80_76 20150930 ∧ check_d2e73a7c2a80_76 20151001 := by
  unfold check_d2e73a7c2a80_76 reached
  decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第八十二条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83579ad42747_82 := reached 20221201
theorem rule_83579ad42747_82 (d : Nat) (h : check_83579ad42747_82 d) (later : Nat) (le : d ≤ later) :
    check_83579ad42747_82 later := reached_later h le
example : ¬ check_83579ad42747_82 20221130 ∧ check_83579ad42747_82 20221201 := by
  unfold check_83579ad42747_82 reached
  decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第四十三条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ba297b75882_43 := reached 20131001
theorem rule_3ba297b75882_43 (d : Nat) (h : check_3ba297b75882_43 d) (later : Nat) (le : d ≤ later) :
    check_3ba297b75882_43 later := reached_later h le
example : ¬ check_3ba297b75882_43 20130930 ∧ check_3ba297b75882_43 20131001 := by
  unfold check_3ba297b75882_43 reached
  decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第四十六条（节选）　本办法自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_996a48c15d98_46 := reached 20110701
theorem rule_996a48c15d98_46 (d : Nat) (h : check_996a48c15d98_46 d) (later : Nat) (le : d ≤ later) :
    check_996a48c15d98_46 later := reached_later h le
example : ¬ check_996a48c15d98_46 20110630 ∧ check_996a48c15d98_46 20110701 := by
  unfold check_996a48c15d98_46 reached
  decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第四十五条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf7acbb8e847_45 := reached 20141201
theorem rule_cf7acbb8e847_45 (d : Nat) (h : check_cf7acbb8e847_45 d) (later : Nat) (le : d ≤ later) :
    check_cf7acbb8e847_45 later := reached_later h le
example : ¬ check_cf7acbb8e847_45 20141130 ∧ check_cf7acbb8e847_45 20141201 := by
  unfold check_cf7acbb8e847_45 reached
  decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第五十四条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_061885a49bbc_54 := reached 20180101
theorem rule_061885a49bbc_54 (d : Nat) (h : check_061885a49bbc_54 d) (later : Nat) (le : d ≤ later) :
    check_061885a49bbc_54 later := reached_later h le
example : ¬ check_061885a49bbc_54 20171231 ∧ check_061885a49bbc_54 20180101 := by
  unfold check_061885a49bbc_54 reached
  decide

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十八条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21da0d8f9015_48 := reached 20201001
theorem rule_21da0d8f9015_48 (d : Nat) (h : check_21da0d8f9015_48 d) (later : Nat) (le : d ≤ later) :
    check_21da0d8f9015_48 later := reached_later h le
example : ¬ check_21da0d8f9015_48 20200930 ∧ check_21da0d8f9015_48 20201001 := by
  unfold check_21da0d8f9015_48 reached
  decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df63097d177b_58 := reached 20260101
theorem rule_df63097d177b_58 (d : Nat) (h : check_df63097d177b_58 d) (later : Nat) (le : d ≤ later) :
    check_df63097d177b_58 later := reached_later h le
example : ¬ check_df63097d177b_58 20251231 ∧ check_df63097d177b_58 20260101 := by
  unfold check_df63097d177b_58 reached
  decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第四十八条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afc61c98027f_48 := reached 20110101
theorem rule_afc61c98027f_48 (d : Nat) (h : check_afc61c98027f_48 d) (later : Nat) (le : d ≤ later) :
    check_afc61c98027f_48 later := reached_later h le
example : ¬ check_afc61c98027f_48 20101231 ∧ check_afc61c98027f_48 20110101 := by
  unfold check_afc61c98027f_48 reached
  decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第六十二条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_793c1186639c_62 := reached 20070501
theorem rule_793c1186639c_62 (d : Nat) (h : check_793c1186639c_62 d) (later : Nat) (le : d ≤ later) :
    check_793c1186639c_62 later := reached_later h le
example : ¬ check_793c1186639c_62 20070430 ∧ check_793c1186639c_62 20070501 := by
  unfold check_793c1186639c_62 reached
  decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三十九条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b197cccc512_39 := reached 20041101
theorem rule_9b197cccc512_39 (d : Nat) (h : check_9b197cccc512_39 d) (later : Nat) (le : d ≤ later) :
    check_9b197cccc512_39 later := reached_later h le
example : ¬ check_9b197cccc512_39 20041031 ∧ check_9b197cccc512_39 20041101 := by
  unfold check_9b197cccc512_39 reached
  decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第五十一条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06fceebdb4c2_51 := reached 20121001
theorem rule_06fceebdb4c2_51 (d : Nat) (h : check_06fceebdb4c2_51 d) (later : Nat) (le : d ≤ later) :
    check_06fceebdb4c2_51 later := reached_later h le
example : ¬ check_06fceebdb4c2_51 20120930 ∧ check_06fceebdb4c2_51 20121001 := by
  unfold check_06fceebdb4c2_51 reached
  decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第三十八条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57b3eac4a48f_38 := reached 20050901
theorem rule_57b3eac4a48f_38 (d : Nat) (h : check_57b3eac4a48f_38 d) (later : Nat) (le : d ≤ later) :
    check_57b3eac4a48f_38 later := reached_later h le
example : ¬ check_57b3eac4a48f_38 20050831 ∧ check_57b3eac4a48f_38 20050901 := by
  unfold check_57b3eac4a48f_38 reached
  decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第六十三条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48e7f3ed55fa_63 := reached 20241001
theorem rule_48e7f3ed55fa_63 (d : Nat) (h : check_48e7f3ed55fa_63 d) (later : Nat) (le : d ≤ later) :
    check_48e7f3ed55fa_63 later := reached_later h le
example : ¬ check_48e7f3ed55fa_63 20240930 ∧ check_48e7f3ed55fa_63 20241001 := by
  unfold check_48e7f3ed55fa_63 reached
  decide

end LocalLaw.Supplement
