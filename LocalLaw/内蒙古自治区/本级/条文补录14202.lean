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

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第五十一条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e1afc177b30_51 := reached 20110701
theorem rule_9e1afc177b30_51 (d : Nat) (h : check_9e1afc177b30_51 d) (later : Nat) (le : d ≤ later) :
    check_9e1afc177b30_51 later := reached_later h le
example : ¬ check_9e1afc177b30_51 20110630 ∧ check_9e1afc177b30_51 20110701 := by
  unfold check_9e1afc177b30_51 reached
  decide

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第七十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dc84a2dd00b_70 := reached 20250301
theorem rule_9dc84a2dd00b_70 (d : Nat) (h : check_9dc84a2dd00b_70 d) (later : Nat) (le : d ≤ later) :
    check_9dc84a2dd00b_70 later := reached_later h le
example : ¬ check_9dc84a2dd00b_70 20250228 ∧ check_9dc84a2dd00b_70 20250301 := by
  unfold check_9dc84a2dd00b_70 reached
  decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第四十四条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ec95f7c3ceb_44 := reached 20171001
theorem rule_4ec95f7c3ceb_44 (d : Nat) (h : check_4ec95f7c3ceb_44 d) (later : Nat) (le : d ≤ later) :
    check_4ec95f7c3ceb_44 later := reached_later h le
example : ¬ check_4ec95f7c3ceb_44 20170930 ∧ check_4ec95f7c3ceb_44 20171001 := by
  unfold check_4ec95f7c3ceb_44 reached
  decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf1ce8b61574_35 (published day : Nat) := reached published day
theorem rule_cf1ce8b61574_35 (published d later : Nat) (h : check_cf1ce8b61574_35 published d) (le : d ≤ later) :
    check_cf1ce8b61574_35 published later := reached_later h le
example : ¬ check_cf1ce8b61574_35 20240229 20240228 := by
  unfold check_cf1ce8b61574_35 reached
  decide
example : check_cf1ce8b61574_35 20240229 20240229 ∧ check_cf1ce8b61574_35 20240229 20240301 := by
  unfold check_cf1ce8b61574_35 reached
  decide

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第三十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b2d1807d4ea_30 := reached 20200901
theorem rule_2b2d1807d4ea_30 (d : Nat) (h : check_2b2d1807d4ea_30 d) (later : Nat) (le : d ≤ later) :
    check_2b2d1807d4ea_30 later := reached_later h le
example : ¬ check_2b2d1807d4ea_30 20200831 ∧ check_2b2d1807d4ea_30 20200901 := by
  unfold check_2b2d1807d4ea_30 reached
  decide

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5fc88e3f300_24 (published day : Nat) := reached published day
theorem rule_f5fc88e3f300_24 (published d later : Nat) (h : check_f5fc88e3f300_24 published d) (le : d ≤ later) :
    check_f5fc88e3f300_24 published later := reached_later h le
example : ¬ check_f5fc88e3f300_24 20240229 20240228 := by
  unfold check_f5fc88e3f300_24 reached
  decide
example : check_f5fc88e3f300_24 20240229 20240229 ∧ check_f5fc88e3f300_24 20240229 20240301 := by
  unfold check_f5fc88e3f300_24 reached
  decide

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十九条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6e0eb5eba3b_29 := reached 20030101
theorem rule_f6e0eb5eba3b_29 (d : Nat) (h : check_f6e0eb5eba3b_29 d) (later : Nat) (le : d ≤ later) :
    check_f6e0eb5eba3b_29 later := reached_later h le
example : ¬ check_f6e0eb5eba3b_29 20021231 ∧ check_f6e0eb5eba3b_29 20030101 := by
  unfold check_f6e0eb5eba3b_29 reached
  decide

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第五十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b498fa8ea938_53 := reached 20210501
theorem rule_b498fa8ea938_53 (d : Nat) (h : check_b498fa8ea938_53 d) (later : Nat) (le : d ≤ later) :
    check_b498fa8ea938_53 later := reached_later h le
example : ¬ check_b498fa8ea938_53 20210430 ∧ check_b498fa8ea938_53 20210501 := by
  unfold check_b498fa8ea938_53 reached
  decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d56e5c5938b_47 := reached 20200301
theorem rule_6d56e5c5938b_47 (d : Nat) (h : check_6d56e5c5938b_47 d) (later : Nat) (le : d ≤ later) :
    check_6d56e5c5938b_47 later := reached_later h le
example : ¬ check_6d56e5c5938b_47 20200229 ∧ check_6d56e5c5938b_47 20200301 := by
  unfold check_6d56e5c5938b_47 reached
  decide

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第四十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbafc62abd6b_40 := reached 20190101
theorem rule_bbafc62abd6b_40 (d : Nat) (h : check_bbafc62abd6b_40 d) (later : Nat) (le : d ≤ later) :
    check_bbafc62abd6b_40 later := reached_later h le
example : ¬ check_bbafc62abd6b_40 20181231 ∧ check_bbafc62abd6b_40 20190101 := by
  unfold check_bbafc62abd6b_40 reached
  decide

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f6b287f57d4_24 (published day : Nat) := reached published day
theorem rule_5f6b287f57d4_24 (published d later : Nat) (h : check_5f6b287f57d4_24 published d) (le : d ≤ later) :
    check_5f6b287f57d4_24 published later := reached_later h le
example : ¬ check_5f6b287f57d4_24 20240229 20240228 := by
  unfold check_5f6b287f57d4_24 reached
  decide
example : check_5f6b287f57d4_24 20240229 20240229 ∧ check_5f6b287f57d4_24 20240229 20240301 := by
  unfold check_5f6b287f57d4_24 reached
  decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六十六条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a9b6a3c3d84_66 := reached 20260901
theorem rule_0a9b6a3c3d84_66 (d : Nat) (h : check_0a9b6a3c3d84_66 d) (later : Nat) (le : d ≤ later) :
    check_0a9b6a3c3d84_66 later := reached_later h le
example : ¬ check_0a9b6a3c3d84_66 20260831 ∧ check_0a9b6a3c3d84_66 20260901 := by
  unfold check_0a9b6a3c3d84_66 reached
  decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第四十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8399a4da9b8_40 := reached 20211001
theorem rule_f8399a4da9b8_40 (d : Nat) (h : check_f8399a4da9b8_40 d) (later : Nat) (le : d ≤ later) :
    check_f8399a4da9b8_40 later := reached_later h le
example : ¬ check_f8399a4da9b8_40 20210930 ∧ check_f8399a4da9b8_40 20211001 := by
  unfold check_f8399a4da9b8_40 reached
  decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第四十一条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b978bc9677f3_41 := reached 20091201
theorem rule_b978bc9677f3_41 (d : Nat) (h : check_b978bc9677f3_41 d) (later : Nat) (le : d ≤ later) :
    check_b978bc9677f3_41 later := reached_later h le
example : ¬ check_b978bc9677f3_41 20091130 ∧ check_b978bc9677f3_41 20091201 := by
  unfold check_b978bc9677f3_41 reached
  decide

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十七条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e34661575be_27 := reached 20020101
theorem rule_3e34661575be_27 (d : Nat) (h : check_3e34661575be_27 d) (later : Nat) (le : d ≤ later) :
    check_3e34661575be_27 later := reached_later h le
example : ¬ check_3e34661575be_27 20011231 ∧ check_3e34661575be_27 20020101 := by
  unfold check_3e34661575be_27 reached
  decide

/- 《内蒙古自治区规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e
原文节选
第五条（节选）　本规定自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce9a5ed0a651_5 := reached 19961001
theorem rule_ce9a5ed0a651_5 (d : Nat) (h : check_ce9a5ed0a651_5 d) (later : Nat) (le : d ≤ later) :
    check_ce9a5ed0a651_5 later := reached_later h le
example : ¬ check_ce9a5ed0a651_5 19960930 ∧ check_ce9a5ed0a651_5 19961001 := by
  unfold check_ce9a5ed0a651_5 reached
  decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67c8054eef66_33 (published day : Nat) := reached published day
theorem rule_67c8054eef66_33 (published d later : Nat) (h : check_67c8054eef66_33 published d) (le : d ≤ later) :
    check_67c8054eef66_33 published later := reached_later h le
example : ¬ check_67c8054eef66_33 20240229 20240228 := by
  unfold check_67c8054eef66_33 reached
  decide
example : check_67c8054eef66_33 20240229 20240229 ∧ check_67c8054eef66_33 20240229 20240301 := by
  unfold check_67c8054eef66_33 reached
  decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第四十一条（节选）　本条例自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71cb0ec0684f_41 := reached 20080201
theorem rule_71cb0ec0684f_41 (d : Nat) (h : check_71cb0ec0684f_41 d) (later : Nat) (le : d ≤ later) :
    check_71cb0ec0684f_41 later := reached_later h le
example : ¬ check_71cb0ec0684f_41 20080131 ∧ check_71cb0ec0684f_41 20080201 := by
  unfold check_71cb0ec0684f_41 reached
  decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第五十八条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af706742a885_58 := reached 20120101
theorem rule_af706742a885_58 (d : Nat) (h : check_af706742a885_58 d) (later : Nat) (le : d ≤ later) :
    check_af706742a885_58 later := reached_later h le
example : ¬ check_af706742a885_58 20111231 ∧ check_af706742a885_58 20120101 := by
  unfold check_af706742a885_58 reached
  decide

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25760ed43daa_59 := reached 20260101
theorem rule_25760ed43daa_59 (d : Nat) (h : check_25760ed43daa_59 d) (later : Nat) (le : d ≤ later) :
    check_25760ed43daa_59 later := reached_later h le
example : ¬ check_25760ed43daa_59 20251231 ∧ check_25760ed43daa_59 20260101 := by
  unfold check_25760ed43daa_59 reached
  decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第六十一条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92768b507d8b_61 := reached 20121201
theorem rule_92768b507d8b_61 (d : Nat) (h : check_92768b507d8b_61 d) (later : Nat) (le : d ≤ later) :
    check_92768b507d8b_61 later := reached_later h le
example : ¬ check_92768b507d8b_61 20121130 ∧ check_92768b507d8b_61 20121201 := by
  unfold check_92768b507d8b_61 reached
  decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第六十二条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6aff1fe5dfaf_62 := reached 20170701
theorem rule_6aff1fe5dfaf_62 (d : Nat) (h : check_6aff1fe5dfaf_62 d) (later : Nat) (le : d ≤ later) :
    check_6aff1fe5dfaf_62 later := reached_later h le
example : ¬ check_6aff1fe5dfaf_62 20170630 ∧ check_6aff1fe5dfaf_62 20170701 := by
  unfold check_6aff1fe5dfaf_62 reached
  decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第五十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2076cf565ee9_50 := reached 20230101
theorem rule_2076cf565ee9_50 (d : Nat) (h : check_2076cf565ee9_50 d) (later : Nat) (le : d ≤ later) :
    check_2076cf565ee9_50 later := reached_later h le
example : ¬ check_2076cf565ee9_50 20221231 ∧ check_2076cf565ee9_50 20230101 := by
  unfold check_2076cf565ee9_50 reached
  decide

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d1d29bf5950_46 := reached 20190101
theorem rule_2d1d29bf5950_46 (d : Nat) (h : check_2d1d29bf5950_46 d) (later : Nat) (le : d ≤ later) :
    check_2d1d29bf5950_46 later := reached_later h le
example : ¬ check_2d1d29bf5950_46 20181231 ∧ check_2d1d29bf5950_46 20190101 := by
  unfold check_2d1d29bf5950_46 reached
  decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十七条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2c2f9f0e4c1_27 := reached 20050501
theorem rule_e2c2f9f0e4c1_27 (d : Nat) (h : check_e2c2f9f0e4c1_27 d) (later : Nat) (le : d ≤ later) :
    check_e2c2f9f0e4c1_27 later := reached_later h le
example : ¬ check_e2c2f9f0e4c1_27 20050430 ∧ check_e2c2f9f0e4c1_27 20050501 := by
  unfold check_e2c2f9f0e4c1_27 reached
  decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第四十四条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a02c131fe2b_44 := reached 20200901
theorem rule_8a02c131fe2b_44 (d : Nat) (h : check_8a02c131fe2b_44 d) (later : Nat) (le : d ≤ later) :
    check_8a02c131fe2b_44 later := reached_later h le
example : ¬ check_8a02c131fe2b_44 20200831 ∧ check_8a02c131fe2b_44 20200901 := by
  unfold check_8a02c131fe2b_44 reached
  decide

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8d78feeb680_37 := reached 20180101
theorem rule_c8d78feeb680_37 (d : Nat) (h : check_c8d78feeb680_37 d) (later : Nat) (le : d ≤ later) :
    check_c8d78feeb680_37 later := reached_later h le
example : ¬ check_c8d78feeb680_37 20171231 ∧ check_c8d78feeb680_37 20180101 := by
  unfold check_c8d78feeb680_37 reached
  decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第六十一条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e52f676acb8_61 := reached 20150601
theorem rule_3e52f676acb8_61 (d : Nat) (h : check_3e52f676acb8_61 d) (later : Nat) (le : d ≤ later) :
    check_3e52f676acb8_61 later := reached_later h le
example : ¬ check_3e52f676acb8_61 20150531 ∧ check_3e52f676acb8_61 20150601 := by
  unfold check_3e52f676acb8_61 reached
  decide

end LocalLaw.Supplement
