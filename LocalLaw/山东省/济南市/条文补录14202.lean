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

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十八条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_441b8cf717e2_68 := reached 20100501
theorem rule_441b8cf717e2_68 (d : Nat) (h : check_441b8cf717e2_68 d) (later : Nat) (le : d ≤ later) :
    check_441b8cf717e2_68 later := reached_later h le
example : ¬ check_441b8cf717e2_68 20100430 ∧ check_441b8cf717e2_68 20100501 := by
  unfold check_441b8cf717e2_68 reached
  decide

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第二十一条（节选）　本规定自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e36ff1fd41be_21 := reached 20010901
theorem rule_e36ff1fd41be_21 (d : Nat) (h : check_e36ff1fd41be_21 d) (later : Nat) (le : d ≤ later) :
    check_e36ff1fd41be_21 later := reached_later h le
example : ¬ check_e36ff1fd41be_21 20010831 ∧ check_e36ff1fd41be_21 20010901 := by
  unfold check_e36ff1fd41be_21 reached
  decide

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第三十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7c6648bb08a_33 (published day : Nat) := reached published day
theorem rule_a7c6648bb08a_33 (published d later : Nat) (h : check_a7c6648bb08a_33 published d) (le : d ≤ later) :
    check_a7c6648bb08a_33 published later := reached_later h le
example : ¬ check_a7c6648bb08a_33 20240229 20240228 := by
  unfold check_a7c6648bb08a_33 reached
  decide
example : check_a7c6648bb08a_33 20240229 20240229 ∧ check_a7c6648bb08a_33 20240229 20240301 := by
  unfold check_a7c6648bb08a_33 reached
  decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第四十六条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_097c51d32d21_46 := reached 20240301
theorem rule_097c51d32d21_46 (d : Nat) (h : check_097c51d32d21_46 d) (later : Nat) (le : d ≤ later) :
    check_097c51d32d21_46 later := reached_later h le
example : ¬ check_097c51d32d21_46 20240229 ∧ check_097c51d32d21_46 20240301 := by
  unfold check_097c51d32d21_46 reached
  decide

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第十五条（节选）　本规定自1996年5月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2e6a5198328_15 := reached 19960531
theorem rule_b2e6a5198328_15 (d : Nat) (h : check_b2e6a5198328_15 d) (later : Nat) (le : d ≤ later) :
    check_b2e6a5198328_15 later := reached_later h le
example : ¬ check_b2e6a5198328_15 19960530 ∧ check_b2e6a5198328_15 19960531 := by
  unfold check_b2e6a5198328_15 reached
  decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第三十五条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52e8080f99df_35 := reached 20141001
theorem rule_52e8080f99df_35 (d : Nat) (h : check_52e8080f99df_35 d) (later : Nat) (le : d ≤ later) :
    check_52e8080f99df_35 later := reached_later h le
example : ¬ check_52e8080f99df_35 20140930 ∧ check_52e8080f99df_35 20141001 := by
  unfold check_52e8080f99df_35 reached
  decide

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第二十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90ac9de26bfd_20 (published day : Nat) := reached published day
theorem rule_90ac9de26bfd_20 (published d later : Nat) (h : check_90ac9de26bfd_20 published d) (le : d ≤ later) :
    check_90ac9de26bfd_20 published later := reached_later h le
example : ¬ check_90ac9de26bfd_20 20240229 20240228 := by
  unfold check_90ac9de26bfd_20 reached
  decide
example : check_90ac9de26bfd_20 20240229 20240229 ∧ check_90ac9de26bfd_20 20240229 20240301 := by
  unfold check_90ac9de26bfd_20 reached
  decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第五十三条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c423a8a4710f_53 := reached 20230301
theorem rule_c423a8a4710f_53 (d : Nat) (h : check_c423a8a4710f_53 d) (later : Nat) (le : d ≤ later) :
    check_c423a8a4710f_53 later := reached_later h le
example : ¬ check_c423a8a4710f_53 20230228 ∧ check_c423a8a4710f_53 20230301 := by
  unfold check_c423a8a4710f_53 reached
  decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第七十三条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6e29f0666d5_73 := reached 20250501
theorem rule_c6e29f0666d5_73 (d : Nat) (h : check_c6e29f0666d5_73 d) (later : Nat) (le : d ≤ later) :
    check_c6e29f0666d5_73 later := reached_later h le
example : ¬ check_c6e29f0666d5_73 20250430 ∧ check_c6e29f0666d5_73 20250501 := by
  unfold check_c6e29f0666d5_73 reached
  decide

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十九条（节选）　本办法自1996年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_321077a1d650_29 := reached 19960401
theorem rule_321077a1d650_29 (d : Nat) (h : check_321077a1d650_29 d) (later : Nat) (le : d ≤ later) :
    check_321077a1d650_29 later := reached_later h le
example : ¬ check_321077a1d650_29 19960331 ∧ check_321077a1d650_29 19960401 := by
  unfold check_321077a1d650_29 reached
  decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第五十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9af1d8333214_53 := reached 20120501
theorem rule_9af1d8333214_53 (d : Nat) (h : check_9af1d8333214_53 d) (later : Nat) (le : d ≤ later) :
    check_9af1d8333214_53 later := reached_later h le
example : ¬ check_9af1d8333214_53 20120430 ∧ check_9af1d8333214_53 20120501 := by
  unfold check_9af1d8333214_53 reached
  decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_480ef3e46de0_49 := reached 20140101
theorem rule_480ef3e46de0_49 (d : Nat) (h : check_480ef3e46de0_49 d) (later : Nat) (le : d ≤ later) :
    check_480ef3e46de0_49 later := reached_later h le
example : ¬ check_480ef3e46de0_49 20131231 ∧ check_480ef3e46de0_49 20140101 := by
  unfold check_480ef3e46de0_49 reached
  decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第六十六条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62465ef20e47_66 := reached 20160101
theorem rule_62465ef20e47_66 (d : Nat) (h : check_62465ef20e47_66 d) (later : Nat) (le : d ≤ later) :
    check_62465ef20e47_66 later := reached_later h le
example : ¬ check_62465ef20e47_66 20151231 ∧ check_62465ef20e47_66 20160101 := by
  unfold check_62465ef20e47_66 reached
  decide

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第二十条（节选）　本规定自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c7b1c73ca37_20 := reached 20141001
theorem rule_5c7b1c73ca37_20 (d : Nat) (h : check_5c7b1c73ca37_20 d) (later : Nat) (le : d ≤ later) :
    check_5c7b1c73ca37_20 later := reached_later h le
example : ¬ check_5c7b1c73ca37_20 20140930 ∧ check_5c7b1c73ca37_20 20141001 := by
  unfold check_5c7b1c73ca37_20 reached
  decide

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十七条（节选）　本规定自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50cc0b53432a_17 := reached 20070501
theorem rule_50cc0b53432a_17 (d : Nat) (h : check_50cc0b53432a_17 d) (later : Nat) (le : d ≤ later) :
    check_50cc0b53432a_17 later := reached_later h le
example : ¬ check_50cc0b53432a_17 20070430 ∧ check_50cc0b53432a_17 20070501 := by
  unfold check_50cc0b53432a_17 reached
  decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第五十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85792f03d51e_52 (published day : Nat) := reached published day
theorem rule_85792f03d51e_52 (published d later : Nat) (h : check_85792f03d51e_52 published d) (le : d ≤ later) :
    check_85792f03d51e_52 published later := reached_later h le
example : ¬ check_85792f03d51e_52 20240229 20240228 := by
  unfold check_85792f03d51e_52 reached
  decide
example : check_85792f03d51e_52 20240229 20240229 ∧ check_85792f03d51e_52 20240229 20240301 := by
  unfold check_85792f03d51e_52 reached
  decide

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第四十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c779bbecc27a_44 := reached 20170101
theorem rule_c779bbecc27a_44 (d : Nat) (h : check_c779bbecc27a_44 d) (later : Nat) (le : d ≤ later) :
    check_c779bbecc27a_44 later := reached_later h le
example : ¬ check_c779bbecc27a_44 20161231 ∧ check_c779bbecc27a_44 20170101 := by
  unfold check_c779bbecc27a_44 reached
  decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三十五条（节选）　本规定自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_579dbfe4c4c3_35 := reached 20110501
theorem rule_579dbfe4c4c3_35 (d : Nat) (h : check_579dbfe4c4c3_35 d) (later : Nat) (le : d ≤ later) :
    check_579dbfe4c4c3_35 later := reached_later h le
example : ¬ check_579dbfe4c4c3_35 20110430 ∧ check_579dbfe4c4c3_35 20110501 := by
  unfold check_579dbfe4c4c3_35 reached
  decide

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第二十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f609506ae778_21 (published day : Nat) := reached published day
theorem rule_f609506ae778_21 (published d later : Nat) (h : check_f609506ae778_21 published d) (le : d ≤ later) :
    check_f609506ae778_21 published later := reached_later h le
example : ¬ check_f609506ae778_21 20240229 20240228 := by
  unfold check_f609506ae778_21 reached
  decide
example : check_f609506ae778_21 20240229 20240229 ∧ check_f609506ae778_21 20240229 20240301 := by
  unfold check_f609506ae778_21 reached
  decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d68ba7b3e30_79 := reached 20160101
theorem rule_1d68ba7b3e30_79 (d : Nat) (h : check_1d68ba7b3e30_79 d) (later : Nat) (le : d ≤ later) :
    check_1d68ba7b3e30_79 later := reached_later h le
example : ¬ check_1d68ba7b3e30_79 20151231 ∧ check_1d68ba7b3e30_79 20160101 := by
  unfold check_1d68ba7b3e30_79 reached
  decide

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三十四条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11dc18d790f9_34 := reached 20061001
theorem rule_11dc18d790f9_34 (d : Nat) (h : check_11dc18d790f9_34 d) (later : Nat) (le : d ≤ later) :
    check_11dc18d790f9_34 later := reached_later h le
example : ¬ check_11dc18d790f9_34 20060930 ∧ check_11dc18d790f9_34 20061001 := by
  unfold check_11dc18d790f9_34 reached
  decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十七条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94a182d77e32_87 := reached 20090501
theorem rule_94a182d77e32_87 (d : Nat) (h : check_94a182d77e32_87 d) (later : Nat) (le : d ≤ later) :
    check_94a182d77e32_87 later := reached_later h le
example : ¬ check_94a182d77e32_87 20090430 ∧ check_94a182d77e32_87 20090501 := by
  unfold check_94a182d77e32_87 reached
  decide

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第二十一条（节选）　本条例自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_193bb6ef1ee3_21 := reached 20010501
theorem rule_193bb6ef1ee3_21 (d : Nat) (h : check_193bb6ef1ee3_21 d) (later : Nat) (le : d ≤ later) :
    check_193bb6ef1ee3_21 later := reached_later h le
example : ¬ check_193bb6ef1ee3_21 20010430 ∧ check_193bb6ef1ee3_21 20010501 := by
  unfold check_193bb6ef1ee3_21 reached
  decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第三十四条（节选）　本规定自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c4074b13540_34 := reached 20080101
theorem rule_6c4074b13540_34 (d : Nat) (h : check_6c4074b13540_34 d) (later : Nat) (le : d ≤ later) :
    check_6c4074b13540_34 later := reached_later h le
example : ¬ check_6c4074b13540_34 20071231 ∧ check_6c4074b13540_34 20080101 := by
  unfold check_6c4074b13540_34 reached
  decide

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第六十三条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea6bed7598ef_63 := reached 20260101
theorem rule_ea6bed7598ef_63 (d : Nat) (h : check_ea6bed7598ef_63 d) (later : Nat) (le : d ≤ later) :
    check_ea6bed7598ef_63 later := reached_later h le
example : ¬ check_ea6bed7598ef_63 20251231 ∧ check_ea6bed7598ef_63 20260101 := by
  unfold check_ea6bed7598ef_63 reached
  decide

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第二十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42993a6cb260_22 (published day : Nat) := reached published day
theorem rule_42993a6cb260_22 (published d later : Nat) (h : check_42993a6cb260_22 published d) (le : d ≤ later) :
    check_42993a6cb260_22 published later := reached_later h le
example : ¬ check_42993a6cb260_22 20240229 20240228 := by
  unfold check_42993a6cb260_22 reached
  decide
example : check_42993a6cb260_22 20240229 20240229 ∧ check_42993a6cb260_22 20240229 20240301 := by
  unfold check_42993a6cb260_22 reached
  decide

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e93ddb2ef599_36 := reached 20200301
theorem rule_e93ddb2ef599_36 (d : Nat) (h : check_e93ddb2ef599_36 d) (later : Nat) (le : d ≤ later) :
    check_e93ddb2ef599_36 later := reached_later h le
example : ¬ check_e93ddb2ef599_36 20200229 ∧ check_e93ddb2ef599_36 20200301 := by
  unfold check_e93ddb2ef599_36 reached
  decide

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第四十二条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3bbc6e4d1fc_42 := reached 20010101
theorem rule_d3bbc6e4d1fc_42 (d : Nat) (h : check_d3bbc6e4d1fc_42 d) (later : Nat) (le : d ≤ later) :
    check_d3bbc6e4d1fc_42 later := reached_later h le
example : ¬ check_d3bbc6e4d1fc_42 20001231 ∧ check_d3bbc6e4d1fc_42 20010101 := by
  unfold check_d3bbc6e4d1fc_42 reached
  decide

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第二十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccc88742b8a6_23 (published day : Nat) := reached published day
theorem rule_ccc88742b8a6_23 (published d later : Nat) (h : check_ccc88742b8a6_23 published d) (le : d ≤ later) :
    check_ccc88742b8a6_23 published later := reached_later h le
example : ¬ check_ccc88742b8a6_23 20240229 20240228 := by
  unfold check_ccc88742b8a6_23 reached
  decide
example : check_ccc88742b8a6_23 20240229 20240229 ∧ check_ccc88742b8a6_23 20240229 20240301 := by
  unfold check_ccc88742b8a6_23 reached
  decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三十六条（节选）　本办法自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_600cb1eb0c98_36 := reached 20000101
theorem rule_600cb1eb0c98_36 (d : Nat) (h : check_600cb1eb0c98_36 d) (later : Nat) (le : d ≤ later) :
    check_600cb1eb0c98_36 later := reached_later h le
example : ¬ check_600cb1eb0c98_36 19991231 ∧ check_600cb1eb0c98_36 20000101 := by
  unfold check_600cb1eb0c98_36 reached
  decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c9b7394c1ce_36 := reached 20170101
theorem rule_3c9b7394c1ce_36 (d : Nat) (h : check_3c9b7394c1ce_36 d) (later : Nat) (le : d ≤ later) :
    check_3c9b7394c1ce_36 later := reached_later h le
example : ¬ check_3c9b7394c1ce_36 20161231 ∧ check_3c9b7394c1ce_36 20170101 := by
  unfold check_3c9b7394c1ce_36 reached
  decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第三十一条（节选）　本办法自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dd2040e348e_31 := reached 20021101
theorem rule_6dd2040e348e_31 (d : Nat) (h : check_6dd2040e348e_31 d) (later : Nat) (le : d ≤ later) :
    check_6dd2040e348e_31 later := reached_later h le
example : ¬ check_6dd2040e348e_31 20021031 ∧ check_6dd2040e348e_31 20021101 := by
  unfold check_6dd2040e348e_31 reached
  decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第四十三条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2dd07cbd482_43 := reached 20130501
theorem rule_c2dd07cbd482_43 (d : Nat) (h : check_c2dd07cbd482_43 d) (later : Nat) (le : d ≤ later) :
    check_c2dd07cbd482_43 later := reached_later h le
example : ¬ check_c2dd07cbd482_43 20130430 ∧ check_c2dd07cbd482_43 20130501 := by
  unfold check_c2dd07cbd482_43 reached
  decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第四十八条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6699a2a37f4b_48 := reached 20200301
theorem rule_6699a2a37f4b_48 (d : Nat) (h : check_6699a2a37f4b_48 d) (later : Nat) (le : d ≤ later) :
    check_6699a2a37f4b_48 later := reached_later h le
example : ¬ check_6699a2a37f4b_48 20200229 ∧ check_6699a2a37f4b_48 20200301 := by
  unfold check_6699a2a37f4b_48 reached
  decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三十四条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a2180065b06_34 := reached 20031201
theorem rule_9a2180065b06_34 (d : Nat) (h : check_9a2180065b06_34 d) (later : Nat) (le : d ≤ later) :
    check_9a2180065b06_34 later := reached_later h le
example : ¬ check_9a2180065b06_34 20031130 ∧ check_9a2180065b06_34 20031201 := by
  unfold check_9a2180065b06_34 reached
  decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第五十条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_828f9557fba9_50 := reached 20140501
theorem rule_828f9557fba9_50 (d : Nat) (h : check_828f9557fba9_50 d) (later : Nat) (le : d ≤ later) :
    check_828f9557fba9_50 later := reached_later h le
example : ¬ check_828f9557fba9_50 20140430 ∧ check_828f9557fba9_50 20140501 := by
  unfold check_828f9557fba9_50 reached
  decide

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第十五条（节选）　本规定自2001年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f680082836e5_15 := reached 20011101
theorem rule_f680082836e5_15 (d : Nat) (h : check_f680082836e5_15 d) (later : Nat) (le : d ≤ later) :
    check_f680082836e5_15 later := reached_later h le
example : ¬ check_f680082836e5_15 20011031 ∧ check_f680082836e5_15 20011101 := by
  unfold check_f680082836e5_15 reached
  decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第五十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5792722dfe78_54 := reached 20210501
theorem rule_5792722dfe78_54 (d : Nat) (h : check_5792722dfe78_54 d) (later : Nat) (le : d ≤ later) :
    check_5792722dfe78_54 later := reached_later h le
example : ¬ check_5792722dfe78_54 20210430 ∧ check_5792722dfe78_54 20210501 := by
  unfold check_5792722dfe78_54 reached
  decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七十五条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65a54c721f6f_75 := reached 20111001
theorem rule_65a54c721f6f_75 (d : Nat) (h : check_65a54c721f6f_75 d) (later : Nat) (le : d ≤ later) :
    check_65a54c721f6f_75 later := reached_later h le
example : ¬ check_65a54c721f6f_75 20110930 ∧ check_65a54c721f6f_75 20111001 := by
  unfold check_65a54c721f6f_75 reached
  decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十八条（节选）　本规定自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_beff04350110_28 := reached 19980101
theorem rule_beff04350110_28 (d : Nat) (h : check_beff04350110_28 d) (later : Nat) (le : d ≤ later) :
    check_beff04350110_28 later := reached_later h le
example : ¬ check_beff04350110_28 19971231 ∧ check_beff04350110_28 19980101 := by
  unfold check_beff04350110_28 reached
  decide

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a73b39daba73_39 (published day : Nat) := reached published day
theorem rule_a73b39daba73_39 (published d later : Nat) (h : check_a73b39daba73_39 published d) (le : d ≤ later) :
    check_a73b39daba73_39 published later := reached_later h le
example : ¬ check_a73b39daba73_39 20240229 20240228 := by
  unfold check_a73b39daba73_39 reached
  decide
example : check_a73b39daba73_39 20240229 20240229 ∧ check_a73b39daba73_39 20240229 20240301 := by
  unfold check_a73b39daba73_39 reached
  decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十八条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d875caf8823f_58 := reached 20220301
theorem rule_d875caf8823f_58 (d : Nat) (h : check_d875caf8823f_58 d) (later : Nat) (le : d ≤ later) :
    check_d875caf8823f_58 later := reached_later h le
example : ¬ check_d875caf8823f_58 20220228 ∧ check_d875caf8823f_58 20220301 := by
  unfold check_d875caf8823f_58 reached
  decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第三十二条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55e8a2cee520_32 := reached 19990101
theorem rule_55e8a2cee520_32 (d : Nat) (h : check_55e8a2cee520_32 d) (later : Nat) (le : d ≤ later) :
    check_55e8a2cee520_32 later := reached_later h le
example : ¬ check_55e8a2cee520_32 19981231 ∧ check_55e8a2cee520_32 19990101 := by
  unfold check_55e8a2cee520_32 reached
  decide

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第四十一条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_284707f7a9b2_41 := reached 20201101
theorem rule_284707f7a9b2_41 (d : Nat) (h : check_284707f7a9b2_41 d) (later : Nat) (le : d ≤ later) :
    check_284707f7a9b2_41 later := reached_later h le
example : ¬ check_284707f7a9b2_41 20201031 ∧ check_284707f7a9b2_41 20201101 := by
  unfold check_284707f7a9b2_41 reached
  decide

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第二十二条（节选）　本办法自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e43724c290b_22 := reached 19950101
theorem rule_3e43724c290b_22 (d : Nat) (h : check_3e43724c290b_22 d) (later : Nat) (le : d ≤ later) :
    check_3e43724c290b_22 later := reached_later h le
example : ¬ check_3e43724c290b_22 19941231 ∧ check_3e43724c290b_22 19950101 := by
  unfold check_3e43724c290b_22 reached
  decide

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3f9f3acdb3d_20 (published day : Nat) := reached published day
theorem rule_f3f9f3acdb3d_20 (published d later : Nat) (h : check_f3f9f3acdb3d_20 published d) (le : d ≤ later) :
    check_f3f9f3acdb3d_20 published later := reached_later h le
example : ¬ check_f3f9f3acdb3d_20 20240229 20240228 := by
  unfold check_f3f9f3acdb3d_20 reached
  decide
example : check_f3f9f3acdb3d_20 20240229 20240229 ∧ check_f3f9f3acdb3d_20 20240229 20240301 := by
  unfold check_f3f9f3acdb3d_20 reached
  decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第五十条（节选）　本条例自2011年12月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6130f85cc416_50 := reached 20111220
theorem rule_6130f85cc416_50 (d : Nat) (h : check_6130f85cc416_50 d) (later : Nat) (le : d ≤ later) :
    check_6130f85cc416_50 later := reached_later h le
example : ¬ check_6130f85cc416_50 20111219 ∧ check_6130f85cc416_50 20111220 := by
  unfold check_6130f85cc416_50 reached
  decide

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第六十二条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83f3af86cb9d_62 := reached 20030301
theorem rule_83f3af86cb9d_62 (d : Nat) (h : check_83f3af86cb9d_62 d) (later : Nat) (le : d ≤ later) :
    check_83f3af86cb9d_62 later := reached_later h le
example : ¬ check_83f3af86cb9d_62 20030228 ∧ check_83f3af86cb9d_62 20030301 := by
  unfold check_83f3af86cb9d_62 reached
  decide

end LocalLaw.Supplement
