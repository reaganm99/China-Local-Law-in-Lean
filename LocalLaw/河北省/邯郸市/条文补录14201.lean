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

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第四十二条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4695495632b4_42 := reached 20100301
theorem rule_4695495632b4_42 (d : Nat) (h : check_4695495632b4_42 d) (later : Nat) (le : d ≤ later) :
    check_4695495632b4_42 later := reached_later h le
example : ¬ check_4695495632b4_42 20100228 ∧ check_4695495632b4_42 20100301 := by
  unfold check_4695495632b4_42 reached
  decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第六十九条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_578ea3df8164_69 := reached 20260901
theorem rule_578ea3df8164_69 (d : Nat) (h : check_578ea3df8164_69 d) (later : Nat) (le : d ≤ later) :
    check_578ea3df8164_69 later := reached_later h le
example : ¬ check_578ea3df8164_69 20260831 ∧ check_578ea3df8164_69 20260901 := by
  unfold check_578ea3df8164_69 reached
  decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第八十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bed9089730c_83 := reached 20120501
theorem rule_9bed9089730c_83 (d : Nat) (h : check_9bed9089730c_83 d) (later : Nat) (le : d ≤ later) :
    check_9bed9089730c_83 later := reached_later h le
example : ¬ check_9bed9089730c_83 20120430 ∧ check_9bed9089730c_83 20120501 := by
  unfold check_9bed9089730c_83 reached
  decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa176c358cbc_42 (published day : Nat) := reached published day
theorem rule_fa176c358cbc_42 (published d later : Nat) (h : check_fa176c358cbc_42 published d) (le : d ≤ later) :
    check_fa176c358cbc_42 published later := reached_later h le
example : ¬ check_fa176c358cbc_42 20240229 20240228 := by
  unfold check_fa176c358cbc_42 reached
  decide
example : check_fa176c358cbc_42 20240229 20240229 ∧ check_fa176c358cbc_42 20240229 20240301 := by
  unfold check_fa176c358cbc_42 reached
  decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十九条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0c5a083d1f8_49 := reached 20251001
theorem rule_f0c5a083d1f8_49 (d : Nat) (h : check_f0c5a083d1f8_49 d) (later : Nat) (le : d ≤ later) :
    check_f0c5a083d1f8_49 later := reached_later h le
example : ¬ check_f0c5a083d1f8_49 20250930 ∧ check_f0c5a083d1f8_49 20251001 := by
  unfold check_f0c5a083d1f8_49 reached
  decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第八十五条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b7615f24642_85 := reached 20120801
theorem rule_2b7615f24642_85 (d : Nat) (h : check_2b7615f24642_85 d) (later : Nat) (le : d ≤ later) :
    check_2b7615f24642_85 later := reached_later h le
example : ¬ check_2b7615f24642_85 20120731 ∧ check_2b7615f24642_85 20120801 := by
  unfold check_2b7615f24642_85 reached
  decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第三十一条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6fa0ff1c522_31 := reached 20161201
theorem rule_b6fa0ff1c522_31 (d : Nat) (h : check_b6fa0ff1c522_31 d) (later : Nat) (le : d ≤ later) :
    check_b6fa0ff1c522_31 later := reached_later h le
example : ¬ check_b6fa0ff1c522_31 20161130 ∧ check_b6fa0ff1c522_31 20161201 := by
  unfold check_b6fa0ff1c522_31 reached
  decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第四十一条（节选）　本条例自2002年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1639ddf492bc_41 := reached 20020801
theorem rule_1639ddf492bc_41 (d : Nat) (h : check_1639ddf492bc_41 d) (later : Nat) (le : d ≤ later) :
    check_1639ddf492bc_41 later := reached_later h le
example : ¬ check_1639ddf492bc_41 20020731 ∧ check_1639ddf492bc_41 20020801 := by
  unfold check_1639ddf492bc_41 reached
  decide

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_057d1334abd3_26 (published day : Nat) := reached published day
theorem rule_057d1334abd3_26 (published d later : Nat) (h : check_057d1334abd3_26 published d) (le : d ≤ later) :
    check_057d1334abd3_26 published later := reached_later h le
example : ¬ check_057d1334abd3_26 20240229 20240228 := by
  unfold check_057d1334abd3_26 reached
  decide
example : check_057d1334abd3_26 20240229 20240229 ∧ check_057d1334abd3_26 20240229 20240301 := by
  unfold check_057d1334abd3_26 reached
  decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第二十六条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe6e45bc579f_26 := reached 20211001
theorem rule_fe6e45bc579f_26 (d : Nat) (h : check_fe6e45bc579f_26 d) (later : Nat) (le : d ≤ later) :
    check_fe6e45bc579f_26 later := reached_later h le
example : ¬ check_fe6e45bc579f_26 20210930 ∧ check_fe6e45bc579f_26 20211001 := by
  unfold check_fe6e45bc579f_26 reached
  decide

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十五条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5fa0ed35a9c_25 := reached 20160101
theorem rule_b5fa0ed35a9c_25 (d : Nat) (h : check_b5fa0ed35a9c_25 d) (later : Nat) (le : d ≤ later) :
    check_b5fa0ed35a9c_25 later := reached_later h le
example : ¬ check_b5fa0ed35a9c_25 20151231 ∧ check_b5fa0ed35a9c_25 20160101 := by
  unfold check_b5fa0ed35a9c_25 reached
  decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第五十条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a968ed3179a0_50 := reached 20110101
theorem rule_a968ed3179a0_50 (d : Nat) (h : check_a968ed3179a0_50 d) (later : Nat) (le : d ≤ later) :
    check_a968ed3179a0_50 later := reached_later h le
example : ¬ check_a968ed3179a0_50 20101231 ∧ check_a968ed3179a0_50 20110101 := by
  unfold check_a968ed3179a0_50 reached
  decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第三十三条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a37607592b5_33 := reached 20161201
theorem rule_6a37607592b5_33 (d : Nat) (h : check_6a37607592b5_33 d) (later : Nat) (le : d ≤ later) :
    check_6a37607592b5_33 later := reached_later h le
example : ¬ check_6a37607592b5_33 20161130 ∧ check_6a37607592b5_33 20161201 := by
  unfold check_6a37607592b5_33 reached
  decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第五十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5357dddde63f_52 := reached 20180101
theorem rule_5357dddde63f_52 (d : Nat) (h : check_5357dddde63f_52 d) (later : Nat) (le : d ≤ later) :
    check_5357dddde63f_52 later := reached_later h le
example : ¬ check_5357dddde63f_52 20171231 ∧ check_5357dddde63f_52 20180101 := by
  unfold check_5357dddde63f_52 reached
  decide

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第二十五条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4b6f1ff7d0c_25 := reached 20220501
theorem rule_b4b6f1ff7d0c_25 (d : Nat) (h : check_b4b6f1ff7d0c_25 d) (later : Nat) (le : d ≤ later) :
    check_b4b6f1ff7d0c_25 later := reached_later h le
example : ¬ check_b4b6f1ff7d0c_25 20220430 ∧ check_b4b6f1ff7d0c_25 20220501 := by
  unfold check_b4b6f1ff7d0c_25 reached
  decide

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第二十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57bc783eebab_27 (published day : Nat) := reached published day
theorem rule_57bc783eebab_27 (published d later : Nat) (h : check_57bc783eebab_27 published d) (le : d ≤ later) :
    check_57bc783eebab_27 published later := reached_later h le
example : ¬ check_57bc783eebab_27 20240229 20240228 := by
  unfold check_57bc783eebab_27 reached
  decide
example : check_57bc783eebab_27 20240229 20240229 ∧ check_57bc783eebab_27 20240229 20240301 := by
  unfold check_57bc783eebab_27 reached
  decide

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第十八条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c5832d1aa36_18 := reached 20150901
theorem rule_7c5832d1aa36_18 (d : Nat) (h : check_7c5832d1aa36_18 d) (later : Nat) (le : d ≤ later) :
    check_7c5832d1aa36_18 later := reached_later h le
example : ¬ check_7c5832d1aa36_18 20150831 ∧ check_7c5832d1aa36_18 20150901 := by
  unfold check_7c5832d1aa36_18 reached
  decide

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第三十八条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77217e2e99d3_38 := reached 20180601
theorem rule_77217e2e99d3_38 (d : Nat) (h : check_77217e2e99d3_38 d) (later : Nat) (le : d ≤ later) :
    check_77217e2e99d3_38 later := reached_later h le
example : ¬ check_77217e2e99d3_38 20180531 ∧ check_77217e2e99d3_38 20180601 := by
  unfold check_77217e2e99d3_38 reached
  decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1b305a135e4_29 := reached 20140101
theorem rule_f1b305a135e4_29 (d : Nat) (h : check_f1b305a135e4_29 d) (later : Nat) (le : d ≤ later) :
    check_f1b305a135e4_29 later := reached_later h le
example : ¬ check_f1b305a135e4_29 20131231 ∧ check_f1b305a135e4_29 20140101 := by
  unfold check_f1b305a135e4_29 reached
  decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c1e708df34f_27 (published day : Nat) := reached published day
theorem rule_5c1e708df34f_27 (published d later : Nat) (h : check_5c1e708df34f_27 published d) (le : d ≤ later) :
    check_5c1e708df34f_27 published later := reached_later h le
example : ¬ check_5c1e708df34f_27 20240229 20240228 := by
  unfold check_5c1e708df34f_27 reached
  decide
example : check_5c1e708df34f_27 20240229 20240229 ∧ check_5c1e708df34f_27 20240229 20240301 := by
  unfold check_5c1e708df34f_27 reached
  decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77b68d9072af_31 (published day : Nat) := reached published day
theorem rule_77b68d9072af_31 (published d later : Nat) (h : check_77b68d9072af_31 published d) (le : d ≤ later) :
    check_77b68d9072af_31 published later := reached_later h le
example : ¬ check_77b68d9072af_31 20240229 20240228 := by
  unfold check_77b68d9072af_31 reached
  decide
example : check_77b68d9072af_31 20240229 20240229 ∧ check_77b68d9072af_31 20240229 20240301 := by
  unfold check_77b68d9072af_31 reached
  decide

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第四十三条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6018a5a9fe2_43 := reached 20140601
theorem rule_f6018a5a9fe2_43 (d : Nat) (h : check_f6018a5a9fe2_43 d) (later : Nat) (le : d ≤ later) :
    check_f6018a5a9fe2_43 later := reached_later h le
example : ¬ check_f6018a5a9fe2_43 20140531 ∧ check_f6018a5a9fe2_43 20140601 := by
  unfold check_f6018a5a9fe2_43 reached
  decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第四十二条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0d16e0372f3_42 := reached 20080101
theorem rule_f0d16e0372f3_42 (d : Nat) (h : check_f0d16e0372f3_42 d) (later : Nat) (le : d ≤ later) :
    check_f0d16e0372f3_42 later := reached_later h le
example : ¬ check_f0d16e0372f3_42 20071231 ∧ check_f0d16e0372f3_42 20080101 := by
  unfold check_f0d16e0372f3_42 reached
  decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第四十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f146e5a771be_42 := reached 20121001
theorem rule_f146e5a771be_42 (d : Nat) (h : check_f146e5a771be_42 d) (later : Nat) (le : d ≤ later) :
    check_f146e5a771be_42 later := reached_later h le
example : ¬ check_f146e5a771be_42 20120930 ∧ check_f146e5a771be_42 20121001 := by
  unfold check_f146e5a771be_42 reached
  decide

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第二十四条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25cd46befd3f_24 := reached 20201101
theorem rule_25cd46befd3f_24 (d : Nat) (h : check_25cd46befd3f_24 d) (later : Nat) (le : d ≤ later) :
    check_25cd46befd3f_24 later := reached_later h le
example : ¬ check_25cd46befd3f_24 20201031 ∧ check_25cd46befd3f_24 20201101 := by
  unfold check_25cd46befd3f_24 reached
  decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十五条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2e797ab5d2c_55 := reached 20190701
theorem rule_d2e797ab5d2c_55 (d : Nat) (h : check_d2e797ab5d2c_55 d) (later : Nat) (le : d ≤ later) :
    check_d2e797ab5d2c_55 later := reached_later h le
example : ¬ check_d2e797ab5d2c_55 20190630 ∧ check_d2e797ab5d2c_55 20190701 := by
  unfold check_d2e797ab5d2c_55 reached
  decide

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第二十四条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68c7473b2872_24 := reached 20140601
theorem rule_68c7473b2872_24 (d : Nat) (h : check_68c7473b2872_24 d) (later : Nat) (le : d ≤ later) :
    check_68c7473b2872_24 later := reached_later h le
example : ¬ check_68c7473b2872_24 20140531 ∧ check_68c7473b2872_24 20140601 := by
  unfold check_68c7473b2872_24 reached
  decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_caa4d2abf55d_28 := reached 20210701
theorem rule_caa4d2abf55d_28 (d : Nat) (h : check_caa4d2abf55d_28 d) (later : Nat) (le : d ≤ later) :
    check_caa4d2abf55d_28 later := reached_later h le
example : ¬ check_caa4d2abf55d_28 20210630 ∧ check_caa4d2abf55d_28 20210701 := by
  unfold check_caa4d2abf55d_28 reached
  decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第三十六条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2870ed6439a8_36 := reached 20060701
theorem rule_2870ed6439a8_36 (d : Nat) (h : check_2870ed6439a8_36 d) (later : Nat) (le : d ≤ later) :
    check_2870ed6439a8_36 later := reached_later h le
example : ¬ check_2870ed6439a8_36 20060630 ∧ check_2870ed6439a8_36 20060701 := by
  unfold check_2870ed6439a8_36 reached
  decide

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第二十三条（节选）　本条例自2002年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6cfcb8bb40d_23 := reached 20020401
theorem rule_a6cfcb8bb40d_23 (d : Nat) (h : check_a6cfcb8bb40d_23 d) (later : Nat) (le : d ≤ later) :
    check_a6cfcb8bb40d_23 later := reached_later h le
example : ¬ check_a6cfcb8bb40d_23 20020331 ∧ check_a6cfcb8bb40d_23 20020401 := by
  unfold check_a6cfcb8bb40d_23 reached
  decide

end LocalLaw.Supplement
