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

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三十八条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e762b438bbcc_38 := reached 20070101
theorem rule_e762b438bbcc_38 (d : Nat) (h : check_e762b438bbcc_38 d) (later : Nat) (le : d ≤ later) :
    check_e762b438bbcc_38 later := reached_later h le
example : ¬ check_e762b438bbcc_38 20061231 ∧ check_e762b438bbcc_38 20070101 := by
  unfold check_e762b438bbcc_38 reached
  decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第四十八条（节选）　本条例自2005年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ace1addfd1ec_48 := reached 20050201
theorem rule_ace1addfd1ec_48 (d : Nat) (h : check_ace1addfd1ec_48 d) (later : Nat) (le : d ≤ later) :
    check_ace1addfd1ec_48 later := reached_later h le
example : ¬ check_ace1addfd1ec_48 20050131 ∧ check_ace1addfd1ec_48 20050201 := by
  unfold check_ace1addfd1ec_48 reached
  decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第二十七条（节选）　本条例自2012年5月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50f9571e3ab5_27 := reached 20120531
theorem rule_50f9571e3ab5_27 (d : Nat) (h : check_50f9571e3ab5_27 d) (later : Nat) (le : d ≤ later) :
    check_50f9571e3ab5_27 later := reached_later h le
example : ¬ check_50f9571e3ab5_27 20120530 ∧ check_50f9571e3ab5_27 20120531 := by
  unfold check_50f9571e3ab5_27 reached
  decide

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40bc20663135_26 (published day : Nat) := reached published day
theorem rule_40bc20663135_26 (published d later : Nat) (h : check_40bc20663135_26 published d) (le : d ≤ later) :
    check_40bc20663135_26 published later := reached_later h le
example : ¬ check_40bc20663135_26 20240229 20240228 := by
  unfold check_40bc20663135_26 reached
  decide
example : check_40bc20663135_26 20240229 20240229 ∧ check_40bc20663135_26 20240229 20240301 := by
  unfold check_40bc20663135_26 reached
  decide

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72f30b0c0fa3_47 := reached 20210901
theorem rule_72f30b0c0fa3_47 (d : Nat) (h : check_72f30b0c0fa3_47 d) (later : Nat) (le : d ≤ later) :
    check_72f30b0c0fa3_47 later := reached_later h le
example : ¬ check_72f30b0c0fa3_47 20210831 ∧ check_72f30b0c0fa3_47 20210901 := by
  unfold check_72f30b0c0fa3_47 reached
  decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第五十六条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1a2fea0e82d_56 := reached 20190901
theorem rule_b1a2fea0e82d_56 (d : Nat) (h : check_b1a2fea0e82d_56 d) (later : Nat) (le : d ≤ later) :
    check_b1a2fea0e82d_56 later := reached_later h le
example : ¬ check_b1a2fea0e82d_56 20190831 ∧ check_b1a2fea0e82d_56 20190901 := by
  unfold check_b1a2fea0e82d_56 reached
  decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第二十二条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3335d2aa1361_22 := reached 20140301
theorem rule_3335d2aa1361_22 (d : Nat) (h : check_3335d2aa1361_22 d) (later : Nat) (le : d ≤ later) :
    check_3335d2aa1361_22 later := reached_later h le
example : ¬ check_3335d2aa1361_22 20140228 ∧ check_3335d2aa1361_22 20140301 := by
  unfold check_3335d2aa1361_22 reached
  decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第四十一条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1168d93fa383_41 := reached 20080301
theorem rule_1168d93fa383_41 (d : Nat) (h : check_1168d93fa383_41 d) (later : Nat) (le : d ≤ later) :
    check_1168d93fa383_41 later := reached_later h le
example : ¬ check_1168d93fa383_41 20080229 ∧ check_1168d93fa383_41 20080301 := by
  unfold check_1168d93fa383_41 reached
  decide

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十六条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5945dc7423fb_56 := reached 20220901
theorem rule_5945dc7423fb_56 (d : Nat) (h : check_5945dc7423fb_56 d) (later : Nat) (le : d ≤ later) :
    check_5945dc7423fb_56 later := reached_later h le
example : ¬ check_5945dc7423fb_56 20220831 ∧ check_5945dc7423fb_56 20220901 := by
  unfold check_5945dc7423fb_56 reached
  decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第五十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86e101a0c174_51 (published day : Nat) := reached published day
theorem rule_86e101a0c174_51 (published d later : Nat) (h : check_86e101a0c174_51 published d) (le : d ≤ later) :
    check_86e101a0c174_51 published later := reached_later h le
example : ¬ check_86e101a0c174_51 20240229 20240228 := by
  unfold check_86e101a0c174_51 reached
  decide
example : check_86e101a0c174_51 20240229 20240229 ∧ check_86e101a0c174_51 20240229 20240301 := by
  unfold check_86e101a0c174_51 reached
  decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十七条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59b6e4cc1dc8_37 := reached 20221101
theorem rule_59b6e4cc1dc8_37 (d : Nat) (h : check_59b6e4cc1dc8_37 d) (later : Nat) (le : d ≤ later) :
    check_59b6e4cc1dc8_37 later := reached_later h le
example : ¬ check_59b6e4cc1dc8_37 20221031 ∧ check_59b6e4cc1dc8_37 20221101 := by
  unfold check_59b6e4cc1dc8_37 reached
  decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五十四条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a01d2347a516_54 := reached 20250901
theorem rule_a01d2347a516_54 (d : Nat) (h : check_a01d2347a516_54 d) (later : Nat) (le : d ≤ later) :
    check_a01d2347a516_54 later := reached_later h le
example : ¬ check_a01d2347a516_54 20250831 ∧ check_a01d2347a516_54 20250901 := by
  unfold check_a01d2347a516_54 reached
  decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第三十七条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ecb1b01eda90_37 := reached 20070301
theorem rule_ecb1b01eda90_37 (d : Nat) (h : check_ecb1b01eda90_37 d) (later : Nat) (le : d ≤ later) :
    check_ecb1b01eda90_37 later := reached_later h le
example : ¬ check_ecb1b01eda90_37 20070228 ∧ check_ecb1b01eda90_37 20070301 := by
  unfold check_ecb1b01eda90_37 reached
  decide

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第四十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1feda06fcc4_43 := reached 20120501
theorem rule_f1feda06fcc4_43 (d : Nat) (h : check_f1feda06fcc4_43 d) (later : Nat) (le : d ≤ later) :
    check_f1feda06fcc4_43 later := reached_later h le
example : ¬ check_f1feda06fcc4_43 20120430 ∧ check_f1feda06fcc4_43 20120501 := by
  unfold check_f1feda06fcc4_43 reached
  decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64835e543afa_44 (published day : Nat) := reached published day
theorem rule_64835e543afa_44 (published d later : Nat) (h : check_64835e543afa_44 published d) (le : d ≤ later) :
    check_64835e543afa_44 published later := reached_later h le
example : ¬ check_64835e543afa_44 20240229 20240228 := by
  unfold check_64835e543afa_44 reached
  decide
example : check_64835e543afa_44 20240229 20240229 ∧ check_64835e543afa_44 20240229 20240301 := by
  unfold check_64835e543afa_44 reached
  decide

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第五十四条（节选）　本条例自2011年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34d0618c519f_54 := reached 20110401
theorem rule_34d0618c519f_54 (d : Nat) (h : check_34d0618c519f_54 d) (later : Nat) (le : d ≤ later) :
    check_34d0618c519f_54 later := reached_later h le
example : ¬ check_34d0618c519f_54 20110331 ∧ check_34d0618c519f_54 20110401 := by
  unfold check_34d0618c519f_54 reached
  decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二十六条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_791c271d9640_26 := reached 20040301
theorem rule_791c271d9640_26 (d : Nat) (h : check_791c271d9640_26 d) (later : Nat) (le : d ≤ later) :
    check_791c271d9640_26 later := reached_later h le
example : ¬ check_791c271d9640_26 20040229 ∧ check_791c271d9640_26 20040301 := by
  unfold check_791c271d9640_26 reached
  decide

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第三十二条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33053375771f_32 := reached 20120901
theorem rule_33053375771f_32 (d : Nat) (h : check_33053375771f_32 d) (later : Nat) (le : d ≤ later) :
    check_33053375771f_32 later := reached_later h le
example : ¬ check_33053375771f_32 20120831 ∧ check_33053375771f_32 20120901 := by
  unfold check_33053375771f_32 reached
  decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十九条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6796228f520e_99 := reached 20160301
theorem rule_6796228f520e_99 (d : Nat) (h : check_6796228f520e_99 d) (later : Nat) (le : d ≤ later) :
    check_6796228f520e_99 later := reached_later h le
example : ¬ check_6796228f520e_99 20160229 ∧ check_6796228f520e_99 20160301 := by
  unfold check_6796228f520e_99 reached
  decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第五十一条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3f9cd133403_51 := reached 20111001
theorem rule_f3f9cd133403_51 (d : Nat) (h : check_f3f9cd133403_51 d) (later : Nat) (le : d ≤ later) :
    check_f3f9cd133403_51 later := reached_later h le
example : ¬ check_f3f9cd133403_51 20110930 ∧ check_f3f9cd133403_51 20111001 := by
  unfold check_f3f9cd133403_51 reached
  decide

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十六条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aac27703cae1_36 := reached 20230901
theorem rule_aac27703cae1_36 (d : Nat) (h : check_aac27703cae1_36 d) (later : Nat) (le : d ≤ later) :
    check_aac27703cae1_36 later := reached_later h le
example : ¬ check_aac27703cae1_36 20230831 ∧ check_aac27703cae1_36 20230901 := by
  unfold check_aac27703cae1_36 reached
  decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第四十一条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdd73ddfb5d6_41 := reached 20250901
theorem rule_fdd73ddfb5d6_41 (d : Nat) (h : check_fdd73ddfb5d6_41 d) (later : Nat) (le : d ≤ later) :
    check_fdd73ddfb5d6_41 later := reached_later h le
example : ¬ check_fdd73ddfb5d6_41 20250831 ∧ check_fdd73ddfb5d6_41 20250901 := by
  unfold check_fdd73ddfb5d6_41 reached
  decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第四十条（节选）　本条例自2008年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d1b01266d62_40 := reached 20080401
theorem rule_8d1b01266d62_40 (d : Nat) (h : check_8d1b01266d62_40 d) (later : Nat) (le : d ≤ later) :
    check_8d1b01266d62_40 later := reached_later h le
example : ¬ check_8d1b01266d62_40 20080331 ∧ check_8d1b01266d62_40 20080401 := by
  unfold check_8d1b01266d62_40 reached
  decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第六十一条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25aa9dd86caf_61 := reached 20040901
theorem rule_25aa9dd86caf_61 (d : Nat) (h : check_25aa9dd86caf_61 d) (later : Nat) (le : d ≤ later) :
    check_25aa9dd86caf_61 later := reached_later h le
example : ¬ check_25aa9dd86caf_61 20040831 ∧ check_25aa9dd86caf_61 20040901 := by
  unfold check_25aa9dd86caf_61 reached
  decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第五十三条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d30e0f7c973c_53 := reached 20040101
theorem rule_d30e0f7c973c_53 (d : Nat) (h : check_d30e0f7c973c_53 d) (later : Nat) (le : d ≤ later) :
    check_d30e0f7c973c_53 later := reached_later h le
example : ¬ check_d30e0f7c973c_53 20031231 ∧ check_d30e0f7c973c_53 20040101 := by
  unfold check_d30e0f7c973c_53 reached
  decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第六十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df29656f29ec_69 := reached 20220101
theorem rule_df29656f29ec_69 (d : Nat) (h : check_df29656f29ec_69 d) (later : Nat) (le : d ≤ later) :
    check_df29656f29ec_69 later := reached_later h le
example : ¬ check_df29656f29ec_69 20211231 ∧ check_df29656f29ec_69 20220101 := by
  unfold check_df29656f29ec_69 reached
  decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四十五条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cdf1fbc5e57d_45 := reached 20070901
theorem rule_cdf1fbc5e57d_45 (d : Nat) (h : check_cdf1fbc5e57d_45 d) (later : Nat) (le : d ≤ later) :
    check_cdf1fbc5e57d_45 later := reached_later h le
example : ¬ check_cdf1fbc5e57d_45 20070831 ∧ check_cdf1fbc5e57d_45 20070901 := by
  unfold check_cdf1fbc5e57d_45 reached
  decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十五条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d020bc3e5b24_75 := reached 20081201
theorem rule_d020bc3e5b24_75 (d : Nat) (h : check_d020bc3e5b24_75 d) (later : Nat) (le : d ≤ later) :
    check_d020bc3e5b24_75 later := reached_later h le
example : ¬ check_d020bc3e5b24_75 20081130 ∧ check_d020bc3e5b24_75 20081201 := by
  unfold check_d020bc3e5b24_75 reached
  decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第六十九条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d171608ee244_69 := reached 20181101
theorem rule_d171608ee244_69 (d : Nat) (h : check_d171608ee244_69 d) (later : Nat) (le : d ≤ later) :
    check_d171608ee244_69 later := reached_later h le
example : ¬ check_d171608ee244_69 20181031 ∧ check_d171608ee244_69 20181101 := by
  unfold check_d171608ee244_69 reached
  decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56e5d664e1ad_40 (published day : Nat) := reached published day
theorem rule_56e5d664e1ad_40 (published d later : Nat) (h : check_56e5d664e1ad_40 published d) (le : d ≤ later) :
    check_56e5d664e1ad_40 published later := reached_later h le
example : ¬ check_56e5d664e1ad_40 20240229 20240228 := by
  unfold check_56e5d664e1ad_40 reached
  decide
example : check_56e5d664e1ad_40 20240229 20240229 ∧ check_56e5d664e1ad_40 20240229 20240301 := by
  unfold check_56e5d664e1ad_40 reached
  decide

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十五条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23eba352c589_25 := reached 20221101
theorem rule_23eba352c589_25 (d : Nat) (h : check_23eba352c589_25 d) (later : Nat) (le : d ≤ later) :
    check_23eba352c589_25 later := reached_later h le
example : ¬ check_23eba352c589_25 20221031 ∧ check_23eba352c589_25 20221101 := by
  unfold check_23eba352c589_25 reached
  decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第八十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bff3b40f8659_84 := reached 20190301
theorem rule_bff3b40f8659_84 (d : Nat) (h : check_bff3b40f8659_84 d) (later : Nat) (le : d ≤ later) :
    check_bff3b40f8659_84 later := reached_later h le
example : ¬ check_bff3b40f8659_84 20190228 ∧ check_bff3b40f8659_84 20190301 := by
  unfold check_bff3b40f8659_84 reached
  decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第七十四条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97e8557f0368_74 := reached 20201201
theorem rule_97e8557f0368_74 (d : Nat) (h : check_97e8557f0368_74 d) (later : Nat) (le : d ≤ later) :
    check_97e8557f0368_74 later := reached_later h le
example : ¬ check_97e8557f0368_74 20201130 ∧ check_97e8557f0368_74 20201201 := by
  unfold check_97e8557f0368_74 reached
  decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三十五条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42d4e63e4bc2_35 := reached 20150101
theorem rule_42d4e63e4bc2_35 (d : Nat) (h : check_42d4e63e4bc2_35 d) (later : Nat) (le : d ≤ later) :
    check_42d4e63e4bc2_35 later := reached_later h le
example : ¬ check_42d4e63e4bc2_35 20141231 ∧ check_42d4e63e4bc2_35 20150101 := by
  unfold check_42d4e63e4bc2_35 reached
  decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第四十八条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51f6bbf57ecc_48 := reached 20090901
theorem rule_51f6bbf57ecc_48 (d : Nat) (h : check_51f6bbf57ecc_48 d) (later : Nat) (le : d ≤ later) :
    check_51f6bbf57ecc_48 later := reached_later h le
example : ¬ check_51f6bbf57ecc_48 20090831 ∧ check_51f6bbf57ecc_48 20090901 := by
  unfold check_51f6bbf57ecc_48 reached
  decide

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第五十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2aa8d306f41a_51 := reached 20230101
theorem rule_2aa8d306f41a_51 (d : Nat) (h : check_2aa8d306f41a_51 d) (later : Nat) (le : d ≤ later) :
    check_2aa8d306f41a_51 later := reached_later h le
example : ¬ check_2aa8d306f41a_51 20221231 ∧ check_2aa8d306f41a_51 20230101 := by
  unfold check_2aa8d306f41a_51 reached
  decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十八条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9845eba9a994_58 := reached 20191101
theorem rule_9845eba9a994_58 (d : Nat) (h : check_9845eba9a994_58 d) (later : Nat) (le : d ≤ later) :
    check_9845eba9a994_58 later := reached_later h le
example : ¬ check_9845eba9a994_58 20191031 ∧ check_9845eba9a994_58 20191101 := by
  unfold check_9845eba9a994_58 reached
  decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第四十三条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90dd59f693af_43 := reached 20211101
theorem rule_90dd59f693af_43 (d : Nat) (h : check_90dd59f693af_43 d) (later : Nat) (le : d ≤ later) :
    check_90dd59f693af_43 later := reached_later h le
example : ¬ check_90dd59f693af_43 20211031 ∧ check_90dd59f693af_43 20211101 := by
  unfold check_90dd59f693af_43 reached
  decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第四十一条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9fb3963a707_41 := reached 20020101
theorem rule_f9fb3963a707_41 (d : Nat) (h : check_f9fb3963a707_41 d) (later : Nat) (le : d ≤ later) :
    check_f9fb3963a707_41 later := reached_later h le
example : ¬ check_f9fb3963a707_41 20011231 ∧ check_f9fb3963a707_41 20020101 := by
  unfold check_f9fb3963a707_41 reached
  decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第八十二条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4127df071bb_82 := reached 20211101
theorem rule_c4127df071bb_82 (d : Nat) (h : check_c4127df071bb_82 d) (later : Nat) (le : d ≤ later) :
    check_c4127df071bb_82 later := reached_later h le
example : ¬ check_c4127df071bb_82 20211031 ∧ check_c4127df071bb_82 20211101 := by
  unfold check_c4127df071bb_82 reached
  decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十六条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17aebc376d83_76 := reached 20261101
theorem rule_17aebc376d83_76 (d : Nat) (h : check_17aebc376d83_76 d) (later : Nat) (le : d ≤ later) :
    check_17aebc376d83_76 later := reached_later h le
example : ¬ check_17aebc376d83_76 20261031 ∧ check_17aebc376d83_76 20261101 := by
  unfold check_17aebc376d83_76 reached
  decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73ae437a02ae_48 (published day : Nat) := reached published day
theorem rule_73ae437a02ae_48 (published d later : Nat) (h : check_73ae437a02ae_48 published d) (le : d ≤ later) :
    check_73ae437a02ae_48 published later := reached_later h le
example : ¬ check_73ae437a02ae_48 20240229 20240228 := by
  unfold check_73ae437a02ae_48 reached
  decide
example : check_73ae437a02ae_48 20240229 20240229 ∧ check_73ae437a02ae_48 20240229 20240301 := by
  unfold check_73ae437a02ae_48 reached
  decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f213ae6c14b_37 (published day : Nat) := reached published day
theorem rule_4f213ae6c14b_37 (published d later : Nat) (h : check_4f213ae6c14b_37 published d) (le : d ≤ later) :
    check_4f213ae6c14b_37 published later := reached_later h le
example : ¬ check_4f213ae6c14b_37 20240229 20240228 := by
  unfold check_4f213ae6c14b_37 reached
  decide
example : check_4f213ae6c14b_37 20240229 20240229 ∧ check_4f213ae6c14b_37 20240229 20240301 := by
  unfold check_4f213ae6c14b_37 reached
  decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十九条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99faa2112e8c_69 := reached 20140301
theorem rule_99faa2112e8c_69 (d : Nat) (h : check_99faa2112e8c_69 d) (later : Nat) (le : d ≤ later) :
    check_99faa2112e8c_69 later := reached_later h le
example : ¬ check_99faa2112e8c_69 20140228 ∧ check_99faa2112e8c_69 20140301 := by
  unfold check_99faa2112e8c_69 reached
  decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第三十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61ba3e15cbbf_30 (published day : Nat) := reached published day
theorem rule_61ba3e15cbbf_30 (published d later : Nat) (h : check_61ba3e15cbbf_30 published d) (le : d ≤ later) :
    check_61ba3e15cbbf_30 published later := reached_later h le
example : ¬ check_61ba3e15cbbf_30 20240229 20240228 := by
  unfold check_61ba3e15cbbf_30 reached
  decide
example : check_61ba3e15cbbf_30 20240229 20240229 ∧ check_61ba3e15cbbf_30 20240229 20240301 := by
  unfold check_61ba3e15cbbf_30 reached
  decide

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第十二条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c21e014ad3a_12 := reached 20020901
theorem rule_6c21e014ad3a_12 (d : Nat) (h : check_6c21e014ad3a_12 d) (later : Nat) (le : d ≤ later) :
    check_6c21e014ad3a_12 later := reached_later h le
example : ¬ check_6c21e014ad3a_12 20020831 ∧ check_6c21e014ad3a_12 20020901 := by
  unfold check_6c21e014ad3a_12 reached
  decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第四十八条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f226822ee1b4_48 := reached 20100201
theorem rule_f226822ee1b4_48 (d : Nat) (h : check_f226822ee1b4_48 d) (later : Nat) (le : d ≤ later) :
    check_f226822ee1b4_48 later := reached_later h le
example : ¬ check_f226822ee1b4_48 20100131 ∧ check_f226822ee1b4_48 20100201 := by
  unfold check_f226822ee1b4_48 reached
  decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第六十条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d01c3ceb63c_60 := reached 20030201
theorem rule_4d01c3ceb63c_60 (d : Nat) (h : check_4d01c3ceb63c_60 d) (later : Nat) (le : d ≤ later) :
    check_4d01c3ceb63c_60 later := reached_later h le
example : ¬ check_4d01c3ceb63c_60 20030131 ∧ check_4d01c3ceb63c_60 20030201 := by
  unfold check_4d01c3ceb63c_60 reached
  decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第六十六条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd5974a5473a_66 := reached 20120701
theorem rule_bd5974a5473a_66 (d : Nat) (h : check_bd5974a5473a_66 d) (later : Nat) (le : d ≤ later) :
    check_bd5974a5473a_66 later := reached_later h le
example : ¬ check_bd5974a5473a_66 20120630 ∧ check_bd5974a5473a_66 20120701 := by
  unfold check_bd5974a5473a_66 reached
  decide

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0445e0254d69_29 (published day : Nat) := reached published day
theorem rule_0445e0254d69_29 (published d later : Nat) (h : check_0445e0254d69_29 published d) (le : d ≤ later) :
    check_0445e0254d69_29 published later := reached_later h le
example : ¬ check_0445e0254d69_29 20240229 20240228 := by
  unfold check_0445e0254d69_29 reached
  decide
example : check_0445e0254d69_29 20240229 20240229 ∧ check_0445e0254d69_29 20240229 20240301 := by
  unfold check_0445e0254d69_29 reached
  decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十六条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43572fc1f7f1_36 := reached 20180101
theorem rule_43572fc1f7f1_36 (d : Nat) (h : check_43572fc1f7f1_36 d) (later : Nat) (le : d ≤ later) :
    check_43572fc1f7f1_36 later := reached_later h le
example : ¬ check_43572fc1f7f1_36 20171231 ∧ check_43572fc1f7f1_36 20180101 := by
  unfold check_43572fc1f7f1_36 reached
  decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a93d9ae69e7_46 (published day : Nat) := reached published day
theorem rule_7a93d9ae69e7_46 (published d later : Nat) (h : check_7a93d9ae69e7_46 published d) (le : d ≤ later) :
    check_7a93d9ae69e7_46 published later := reached_later h le
example : ¬ check_7a93d9ae69e7_46 20240229 20240228 := by
  unfold check_7a93d9ae69e7_46 reached
  decide
example : check_7a93d9ae69e7_46 20240229 20240229 ∧ check_7a93d9ae69e7_46 20240229 20240301 := by
  unfold check_7a93d9ae69e7_46 reached
  decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第五十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1d7edb43805_51 := reached 20230101
theorem rule_c1d7edb43805_51 (d : Nat) (h : check_c1d7edb43805_51 d) (later : Nat) (le : d ≤ later) :
    check_c1d7edb43805_51 later := reached_later h le
example : ¬ check_c1d7edb43805_51 20221231 ∧ check_c1d7edb43805_51 20230101 := by
  unfold check_c1d7edb43805_51 reached
  decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第六十八条（节选）　本规定自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a97898b6f428_68 := reached 20210101
theorem rule_a97898b6f428_68 (d : Nat) (h : check_a97898b6f428_68 d) (later : Nat) (le : d ≤ later) :
    check_a97898b6f428_68 later := reached_later h le
example : ¬ check_a97898b6f428_68 20201231 ∧ check_a97898b6f428_68 20210101 := by
  unfold check_a97898b6f428_68 reached
  decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第四十六条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a1738c56eb8_46 := reached 20071201
theorem rule_9a1738c56eb8_46 (d : Nat) (h : check_9a1738c56eb8_46 d) (later : Nat) (le : d ≤ later) :
    check_9a1738c56eb8_46 later := reached_later h le
example : ¬ check_9a1738c56eb8_46 20071130 ∧ check_9a1738c56eb8_46 20071201 := by
  unfold check_9a1738c56eb8_46 reached
  decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第五十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15cc1f10c5cf_51 := reached 20190101
theorem rule_15cc1f10c5cf_51 (d : Nat) (h : check_15cc1f10c5cf_51 d) (later : Nat) (le : d ≤ later) :
    check_15cc1f10c5cf_51 later := reached_later h le
example : ¬ check_15cc1f10c5cf_51 20181231 ∧ check_15cc1f10c5cf_51 20190101 := by
  unfold check_15cc1f10c5cf_51 reached
  decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第四十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83d7a4b95db2_41 := reached 20190101
theorem rule_83d7a4b95db2_41 (d : Nat) (h : check_83d7a4b95db2_41 d) (later : Nat) (le : d ≤ later) :
    check_83d7a4b95db2_41 later := reached_later h le
example : ¬ check_83d7a4b95db2_41 20181231 ∧ check_83d7a4b95db2_41 20190101 := by
  unfold check_83d7a4b95db2_41 reached
  decide

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第四十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c815777aa26_43 (published day : Nat) := reached published day
theorem rule_7c815777aa26_43 (published d later : Nat) (h : check_7c815777aa26_43 published d) (le : d ≤ later) :
    check_7c815777aa26_43 published later := reached_later h le
example : ¬ check_7c815777aa26_43 20240229 20240228 := by
  unfold check_7c815777aa26_43 reached
  decide
example : check_7c815777aa26_43 20240229 20240229 ∧ check_7c815777aa26_43 20240229 20240301 := by
  unfold check_7c815777aa26_43 reached
  decide

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_680d457bf860_40 (published day : Nat) := reached published day
theorem rule_680d457bf860_40 (published d later : Nat) (h : check_680d457bf860_40 published d) (le : d ≤ later) :
    check_680d457bf860_40 published later := reached_later h le
example : ¬ check_680d457bf860_40 20240229 20240228 := by
  unfold check_680d457bf860_40 reached
  decide
example : check_680d457bf860_40 20240229 20240229 ∧ check_680d457bf860_40 20240229 20240301 := by
  unfold check_680d457bf860_40 reached
  decide

end LocalLaw.Supplement
