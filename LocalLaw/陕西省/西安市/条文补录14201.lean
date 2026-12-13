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

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第三十一条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_277ff1d04d15_31 := reached 20091101
theorem rule_277ff1d04d15_31 (d : Nat) (h : check_277ff1d04d15_31 d) (later : Nat) (le : d ≤ later) :
    check_277ff1d04d15_31 later := reached_later h le
example : ¬ check_277ff1d04d15_31 20091031 ∧ check_277ff1d04d15_31 20091101 := by
  unfold check_277ff1d04d15_31 reached
  decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第五十六条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01dfc3440344_56 := reached 20171201
theorem rule_01dfc3440344_56 (d : Nat) (h : check_01dfc3440344_56 d) (later : Nat) (le : d ≤ later) :
    check_01dfc3440344_56 later := reached_later h le
example : ¬ check_01dfc3440344_56 20171130 ∧ check_01dfc3440344_56 20171201 := by
  unfold check_01dfc3440344_56 reached
  decide

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab9b3469abc2_41 (published day : Nat) := reached published day
theorem rule_ab9b3469abc2_41 (published d later : Nat) (h : check_ab9b3469abc2_41 published d) (le : d ≤ later) :
    check_ab9b3469abc2_41 published later := reached_later h le
example : ¬ check_ab9b3469abc2_41 20240229 20240228 := by
  unfold check_ab9b3469abc2_41 reached
  decide
example : check_ab9b3469abc2_41 20240229 20240229 ∧ check_ab9b3469abc2_41 20240229 20240301 := by
  unfold check_ab9b3469abc2_41 reached
  decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbb1087d55a0_55 := reached 20110101
theorem rule_fbb1087d55a0_55 (d : Nat) (h : check_fbb1087d55a0_55 d) (later : Nat) (le : d ≤ later) :
    check_fbb1087d55a0_55 later := reached_later h le
example : ¬ check_fbb1087d55a0_55 20101231 ∧ check_fbb1087d55a0_55 20110101 := by
  unfold check_fbb1087d55a0_55 reached
  decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第五十一条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa3fb0c3dd9d_51 := reached 20070301
theorem rule_aa3fb0c3dd9d_51 (d : Nat) (h : check_aa3fb0c3dd9d_51 d) (later : Nat) (le : d ≤ later) :
    check_aa3fb0c3dd9d_51 later := reached_later h le
example : ¬ check_aa3fb0c3dd9d_51 20070228 ∧ check_aa3fb0c3dd9d_51 20070301 := by
  unfold check_aa3fb0c3dd9d_51 reached
  decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70f79fc066e5_28 (published day : Nat) := reached published day
theorem rule_70f79fc066e5_28 (published d later : Nat) (h : check_70f79fc066e5_28 published d) (le : d ≤ later) :
    check_70f79fc066e5_28 published later := reached_later h le
example : ¬ check_70f79fc066e5_28 20240229 20240228 := by
  unfold check_70f79fc066e5_28 reached
  decide
example : check_70f79fc066e5_28 20240229 20240229 ∧ check_70f79fc066e5_28 20240229 20240301 := by
  unfold check_70f79fc066e5_28 reached
  decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7193f0a2cdcc_45 (published day : Nat) := reached published day
theorem rule_7193f0a2cdcc_45 (published d later : Nat) (h : check_7193f0a2cdcc_45 published d) (le : d ≤ later) :
    check_7193f0a2cdcc_45 published later := reached_later h le
example : ¬ check_7193f0a2cdcc_45 20240229 20240228 := by
  unfold check_7193f0a2cdcc_45 reached
  decide
example : check_7193f0a2cdcc_45 20240229 20240229 ∧ check_7193f0a2cdcc_45 20240229 20240301 := by
  unfold check_7193f0a2cdcc_45 reached
  decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第七十三条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_deb1de553f84_73 := reached 20181201
theorem rule_deb1de553f84_73 (d : Nat) (h : check_deb1de553f84_73 d) (later : Nat) (le : d ≤ later) :
    check_deb1de553f84_73 later := reached_later h le
example : ¬ check_deb1de553f84_73 20181130 ∧ check_deb1de553f84_73 20181201 := by
  unfold check_deb1de553f84_73 reached
  decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十五条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_429505fb179b_65 := reached 20161001
theorem rule_429505fb179b_65 (d : Nat) (h : check_429505fb179b_65 d) (later : Nat) (le : d ≤ later) :
    check_429505fb179b_65 later := reached_later h le
example : ¬ check_429505fb179b_65 20160930 ∧ check_429505fb179b_65 20161001 := by
  unfold check_429505fb179b_65 reached
  decide

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d9c457ca49c_76 := reached 20200501
theorem rule_9d9c457ca49c_76 (d : Nat) (h : check_9d9c457ca49c_76 d) (later : Nat) (le : d ≤ later) :
    check_9d9c457ca49c_76 later := reached_later h le
example : ¬ check_9d9c457ca49c_76 20200430 ∧ check_9d9c457ca49c_76 20200501 := by
  unfold check_9d9c457ca49c_76 reached
  decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第六十二条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64a2967834fa_62 := reached 20110101
theorem rule_64a2967834fa_62 (d : Nat) (h : check_64a2967834fa_62 d) (later : Nat) (le : d ≤ later) :
    check_64a2967834fa_62 later := reached_later h le
example : ¬ check_64a2967834fa_62 20101231 ∧ check_64a2967834fa_62 20110101 := by
  unfold check_64a2967834fa_62 reached
  decide

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8d13dc5f9ba_37 (published day : Nat) := reached published day
theorem rule_c8d13dc5f9ba_37 (published d later : Nat) (h : check_c8d13dc5f9ba_37 published d) (le : d ≤ later) :
    check_c8d13dc5f9ba_37 published later := reached_later h le
example : ¬ check_c8d13dc5f9ba_37 20240229 20240228 := by
  unfold check_c8d13dc5f9ba_37 reached
  decide
example : check_c8d13dc5f9ba_37 20240229 20240229 ∧ check_c8d13dc5f9ba_37 20240229 20240301 := by
  unfold check_c8d13dc5f9ba_37 reached
  decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第三十二条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61d81efdf0f2_32 := reached 20090601
theorem rule_61d81efdf0f2_32 (d : Nat) (h : check_61d81efdf0f2_32 d) (later : Nat) (le : d ≤ later) :
    check_61d81efdf0f2_32 later := reached_later h le
example : ¬ check_61d81efdf0f2_32 20090531 ∧ check_61d81efdf0f2_32 20090601 := by
  unfold check_61d81efdf0f2_32 reached
  decide

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae25c5f531da_30 (published day : Nat) := reached published day
theorem rule_ae25c5f531da_30 (published d later : Nat) (h : check_ae25c5f531da_30 published d) (le : d ≤ later) :
    check_ae25c5f531da_30 published later := reached_later h le
example : ¬ check_ae25c5f531da_30 20240229 20240228 := by
  unfold check_ae25c5f531da_30 reached
  decide
example : check_ae25c5f531da_30 20240229 20240229 ∧ check_ae25c5f531da_30 20240229 20240301 := by
  unfold check_ae25c5f531da_30 reached
  decide

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第二十四条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24c136789d16_24 := reached 20040101
theorem rule_24c136789d16_24 (d : Nat) (h : check_24c136789d16_24 d) (later : Nat) (le : d ≤ later) :
    check_24c136789d16_24 later := reached_later h le
example : ¬ check_24c136789d16_24 20031231 ∧ check_24c136789d16_24 20040101 := by
  unfold check_24c136789d16_24 reached
  decide

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十五条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c565a1d273ee_35 := reached 20260201
theorem rule_c565a1d273ee_35 (d : Nat) (h : check_c565a1d273ee_35 d) (later : Nat) (le : d ≤ later) :
    check_c565a1d273ee_35 later := reached_later h le
example : ¬ check_c565a1d273ee_35 20260131 ∧ check_c565a1d273ee_35 20260201 := by
  unfold check_c565a1d273ee_35 reached
  decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c64ec771c33_88 (published day : Nat) := reached published day
theorem rule_3c64ec771c33_88 (published d later : Nat) (h : check_3c64ec771c33_88 published d) (le : d ≤ later) :
    check_3c64ec771c33_88 published later := reached_later h le
example : ¬ check_3c64ec771c33_88 20240229 20240228 := by
  unfold check_3c64ec771c33_88 reached
  decide
example : check_3c64ec771c33_88 20240229 20240229 ∧ check_3c64ec771c33_88 20240229 20240301 := by
  unfold check_3c64ec771c33_88 reached
  decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十九条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c186aef0df5_49 := reached 20141201
theorem rule_9c186aef0df5_49 (d : Nat) (h : check_9c186aef0df5_49 d) (later : Nat) (le : d ≤ later) :
    check_9c186aef0df5_49 later := reached_later h le
example : ¬ check_9c186aef0df5_49 20141130 ∧ check_9c186aef0df5_49 20141201 := by
  unfold check_9c186aef0df5_49 reached
  decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第八十条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9ea1e6622f2_80 := reached 20110101
theorem rule_c9ea1e6622f2_80 (d : Nat) (h : check_c9ea1e6622f2_80 d) (later : Nat) (le : d ≤ later) :
    check_c9ea1e6622f2_80 later := reached_later h le
example : ¬ check_c9ea1e6622f2_80 20101231 ∧ check_c9ea1e6622f2_80 20110101 := by
  unfold check_c9ea1e6622f2_80 reached
  decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第五十六条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae05c865e4a8_56 := reached 20140301
theorem rule_ae05c865e4a8_56 (d : Nat) (h : check_ae05c865e4a8_56 d) (later : Nat) (le : d ≤ later) :
    check_ae05c865e4a8_56 later := reached_later h le
example : ¬ check_ae05c865e4a8_56 20140228 ∧ check_ae05c865e4a8_56 20140301 := by
  unfold check_ae05c865e4a8_56 reached
  decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ea097c8c981_64 (published day : Nat) := reached published day
theorem rule_1ea097c8c981_64 (published d later : Nat) (h : check_1ea097c8c981_64 published d) (le : d ≤ later) :
    check_1ea097c8c981_64 published later := reached_later h le
example : ¬ check_1ea097c8c981_64 20240229 20240228 := by
  unfold check_1ea097c8c981_64 reached
  decide
example : check_1ea097c8c981_64 20240229 20240229 ∧ check_1ea097c8c981_64 20240229 20240301 := by
  unfold check_1ea097c8c981_64 reached
  decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6308d9e71cf0_59 := reached 20160101
theorem rule_6308d9e71cf0_59 (d : Nat) (h : check_6308d9e71cf0_59 d) (later : Nat) (le : d ≤ later) :
    check_6308d9e71cf0_59 later := reached_later h le
example : ¬ check_6308d9e71cf0_59 20151231 ∧ check_6308d9e71cf0_59 20160101 := by
  unfold check_6308d9e71cf0_59 reached
  decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第四十九条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c71cad8116bb_49 := reached 20121201
theorem rule_c71cad8116bb_49 (d : Nat) (h : check_c71cad8116bb_49 d) (later : Nat) (le : d ≤ later) :
    check_c71cad8116bb_49 later := reached_later h le
example : ¬ check_c71cad8116bb_49 20121130 ∧ check_c71cad8116bb_49 20121201 := by
  unfold check_c71cad8116bb_49 reached
  decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第四十二条（节选）　本条例自2009年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48651fa8bb4e_42 := reached 20090201
theorem rule_48651fa8bb4e_42 (d : Nat) (h : check_48651fa8bb4e_42 d) (later : Nat) (le : d ≤ later) :
    check_48651fa8bb4e_42 later := reached_later h le
example : ¬ check_48651fa8bb4e_42 20090131 ∧ check_48651fa8bb4e_42 20090201 := by
  unfold check_48651fa8bb4e_42 reached
  decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第五十二条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6800c02fabb_52 := reached 20140601
theorem rule_b6800c02fabb_52 (d : Nat) (h : check_b6800c02fabb_52 d) (later : Nat) (le : d ≤ later) :
    check_b6800c02fabb_52 later := reached_later h le
example : ¬ check_b6800c02fabb_52 20140531 ∧ check_b6800c02fabb_52 20140601 := by
  unfold check_b6800c02fabb_52 reached
  decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第七十二条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b2372de0ece_72 := reached 20110901
theorem rule_8b2372de0ece_72 (d : Nat) (h : check_8b2372de0ece_72 d) (later : Nat) (le : d ≤ later) :
    check_8b2372de0ece_72 later := reached_later h le
example : ¬ check_8b2372de0ece_72 20110831 ∧ check_8b2372de0ece_72 20110901 := by
  unfold check_8b2372de0ece_72 reached
  decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db0e6432d667_42 (published day : Nat) := reached published day
theorem rule_db0e6432d667_42 (published d later : Nat) (h : check_db0e6432d667_42 published d) (le : d ≤ later) :
    check_db0e6432d667_42 published later := reached_later h le
example : ¬ check_db0e6432d667_42 20240229 20240228 := by
  unfold check_db0e6432d667_42 reached
  decide
example : check_db0e6432d667_42 20240229 20240229 ∧ check_db0e6432d667_42 20240229 20240301 := by
  unfold check_db0e6432d667_42 reached
  decide

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c883f548e4a_39 (published day : Nat) := reached published day
theorem rule_8c883f548e4a_39 (published d later : Nat) (h : check_8c883f548e4a_39 published d) (le : d ≤ later) :
    check_8c883f548e4a_39 published later := reached_later h le
example : ¬ check_8c883f548e4a_39 20240229 20240228 := by
  unfold check_8c883f548e4a_39 reached
  decide
example : check_8c883f548e4a_39 20240229 20240229 ∧ check_8c883f548e4a_39 20240229 20240301 := by
  unfold check_8c883f548e4a_39 reached
  decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第八十二条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb6296618fdc_82 := reached 20180301
theorem rule_cb6296618fdc_82 (d : Nat) (h : check_cb6296618fdc_82 d) (later : Nat) (le : d ≤ later) :
    check_cb6296618fdc_82 later := reached_later h le
example : ¬ check_cb6296618fdc_82 20180228 ∧ check_cb6296618fdc_82 20180301 := by
  unfold check_cb6296618fdc_82 reached
  decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第五十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a705fd01a9b7_50 := reached 20220301
theorem rule_a705fd01a9b7_50 (d : Nat) (h : check_a705fd01a9b7_50 d) (later : Nat) (le : d ≤ later) :
    check_a705fd01a9b7_50 later := reached_later h le
example : ¬ check_a705fd01a9b7_50 20220228 ∧ check_a705fd01a9b7_50 20220301 := by
  unfold check_a705fd01a9b7_50 reached
  decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第六十六条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_138cc67b1861_66 := reached 20141001
theorem rule_138cc67b1861_66 (d : Nat) (h : check_138cc67b1861_66 d) (later : Nat) (le : d ≤ later) :
    check_138cc67b1861_66 later := reached_later h le
example : ¬ check_138cc67b1861_66 20140930 ∧ check_138cc67b1861_66 20141001 := by
  unfold check_138cc67b1861_66 reached
  decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十八条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d115a318d2bd_68 := reached 20120901
theorem rule_d115a318d2bd_68 (d : Nat) (h : check_d115a318d2bd_68 d) (later : Nat) (le : d ≤ later) :
    check_d115a318d2bd_68 later := reached_later h le
example : ¬ check_d115a318d2bd_68 20120831 ∧ check_d115a318d2bd_68 20120901 := by
  unfold check_d115a318d2bd_68 reached
  decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4013dba9c85_65 := reached 20220301
theorem rule_f4013dba9c85_65 (d : Nat) (h : check_f4013dba9c85_65 d) (later : Nat) (le : d ≤ later) :
    check_f4013dba9c85_65 later := reached_later h le
example : ¬ check_f4013dba9c85_65 20220228 ∧ check_f4013dba9c85_65 20220301 := by
  unfold check_f4013dba9c85_65 reached
  decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四十四条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09679902a487_44 := reached 20050301
theorem rule_09679902a487_44 (d : Nat) (h : check_09679902a487_44 d) (later : Nat) (le : d ≤ later) :
    check_09679902a487_44 later := reached_later h le
example : ¬ check_09679902a487_44 20050228 ∧ check_09679902a487_44 20050301 := by
  unfold check_09679902a487_44 reached
  decide

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十九条（节选）　本条例自2003年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55d766e71e23_29 := reached 20030501
theorem rule_55d766e71e23_29 (d : Nat) (h : check_55d766e71e23_29 d) (later : Nat) (le : d ≤ later) :
    check_55d766e71e23_29 later := reached_later h le
example : ¬ check_55d766e71e23_29 20030430 ∧ check_55d766e71e23_29 20030501 := by
  unfold check_55d766e71e23_29 reached
  decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第六十一条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99a294d7202d_61 := reached 20140601
theorem rule_99a294d7202d_61 (d : Nat) (h : check_99a294d7202d_61 d) (later : Nat) (le : d ≤ later) :
    check_99a294d7202d_61 later := reached_later h le
example : ¬ check_99a294d7202d_61 20140531 ∧ check_99a294d7202d_61 20140601 := by
  unfold check_99a294d7202d_61 reached
  decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第五十三条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_725e4391ea74_53 := reached 20151001
theorem rule_725e4391ea74_53 (d : Nat) (h : check_725e4391ea74_53 d) (later : Nat) (le : d ≤ later) :
    check_725e4391ea74_53 later := reached_later h le
example : ¬ check_725e4391ea74_53 20150930 ∧ check_725e4391ea74_53 20151001 := by
  unfold check_725e4391ea74_53 reached
  decide

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第十条（节选）　本规定自2009年1月7日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_890ec2f34624_10 := reached 20090107
theorem rule_890ec2f34624_10 (d : Nat) (h : check_890ec2f34624_10 d) (later : Nat) (le : d ≤ later) :
    check_890ec2f34624_10 later := reached_later h le
example : ¬ check_890ec2f34624_10 20090106 ∧ check_890ec2f34624_10 20090107 := by
  unfold check_890ec2f34624_10 reached
  decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十九条（节选）　本条例自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d14d03d1de7_29 := reached 20080601
theorem rule_9d14d03d1de7_29 (d : Nat) (h : check_9d14d03d1de7_29 d) (later : Nat) (le : d ≤ later) :
    check_9d14d03d1de7_29 later := reached_later h le
example : ¬ check_9d14d03d1de7_29 20080531 ∧ check_9d14d03d1de7_29 20080601 := by
  unfold check_9d14d03d1de7_29 reached
  decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二十五条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dda4074896c1_25 := reached 20090101
theorem rule_dda4074896c1_25 (d : Nat) (h : check_dda4074896c1_25 d) (later : Nat) (le : d ≤ later) :
    check_dda4074896c1_25 later := reached_later h le
example : ¬ check_dda4074896c1_25 20081231 ∧ check_dda4074896c1_25 20090101 := by
  unfold check_dda4074896c1_25 reached
  decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七十八条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14146639e4df_78 := reached 20190701
theorem rule_14146639e4df_78 (d : Nat) (h : check_14146639e4df_78 d) (later : Nat) (le : d ≤ later) :
    check_14146639e4df_78 later := reached_later h le
example : ¬ check_14146639e4df_78 20190630 ∧ check_14146639e4df_78 20190701 := by
  unfold check_14146639e4df_78 reached
  decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六十八条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e298ba20766e_68 := reached 20210901
theorem rule_e298ba20766e_68 (d : Nat) (h : check_e298ba20766e_68 d) (later : Nat) (le : d ≤ later) :
    check_e298ba20766e_68 later := reached_later h le
example : ¬ check_e298ba20766e_68 20210831 ∧ check_e298ba20766e_68 20210901 := by
  unfold check_e298ba20766e_68 reached
  decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第六十二条（节选）　本条例自2021年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae33cec9d551_62 := reached 20210401
theorem rule_ae33cec9d551_62 (d : Nat) (h : check_ae33cec9d551_62 d) (later : Nat) (le : d ≤ later) :
    check_ae33cec9d551_62 later := reached_later h le
example : ¬ check_ae33cec9d551_62 20210331 ∧ check_ae33cec9d551_62 20210401 := by
  unfold check_ae33cec9d551_62 reached
  decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十六条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d93acc19c5bc_56 := reached 20120201
theorem rule_d93acc19c5bc_56 (d : Nat) (h : check_d93acc19c5bc_56 d) (later : Nat) (le : d ≤ later) :
    check_d93acc19c5bc_56 later := reached_later h le
example : ¬ check_d93acc19c5bc_56 20120131 ∧ check_d93acc19c5bc_56 20120201 := by
  unfold check_d93acc19c5bc_56 reached
  decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十五条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99e3e5a0c876_45 := reached 20060701
theorem rule_99e3e5a0c876_45 (d : Nat) (h : check_99e3e5a0c876_45 d) (later : Nat) (le : d ≤ later) :
    check_99e3e5a0c876_45 later := reached_later h le
example : ¬ check_99e3e5a0c876_45 20060630 ∧ check_99e3e5a0c876_45 20060701 := by
  unfold check_99e3e5a0c876_45 reached
  decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第六十二条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_954c46650cc6_62 := reached 20140301
theorem rule_954c46650cc6_62 (d : Nat) (h : check_954c46650cc6_62 d) (later : Nat) (le : d ≤ later) :
    check_954c46650cc6_62 later := reached_later h le
example : ¬ check_954c46650cc6_62 20140228 ∧ check_954c46650cc6_62 20140301 := by
  unfold check_954c46650cc6_62 reached
  decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十七条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d54a50f9525d_37 := reached 20070701
theorem rule_d54a50f9525d_37 (d : Nat) (h : check_d54a50f9525d_37 d) (later : Nat) (le : d ≤ later) :
    check_d54a50f9525d_37 later := reached_later h le
example : ¬ check_d54a50f9525d_37 20070630 ∧ check_d54a50f9525d_37 20070701 := by
  unfold check_d54a50f9525d_37 reached
  decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七十四条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13c7196527c7_74 := reached 20201001
theorem rule_13c7196527c7_74 (d : Nat) (h : check_13c7196527c7_74 d) (later : Nat) (le : d ≤ later) :
    check_13c7196527c7_74 later := reached_later h le
example : ¬ check_13c7196527c7_74 20200930 ∧ check_13c7196527c7_74 20201001 := by
  unfold check_13c7196527c7_74 reached
  decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c967de3368c_36 := reached 20080101
theorem rule_4c967de3368c_36 (d : Nat) (h : check_4c967de3368c_36 d) (later : Nat) (le : d ≤ later) :
    check_4c967de3368c_36 later := reached_later h le
example : ¬ check_4c967de3368c_36 20071231 ∧ check_4c967de3368c_36 20080101 := by
  unfold check_4c967de3368c_36 reached
  decide

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c82fa09f88f7_25 (published day : Nat) := reached published day
theorem rule_c82fa09f88f7_25 (published d later : Nat) (h : check_c82fa09f88f7_25 published d) (le : d ≤ later) :
    check_c82fa09f88f7_25 published later := reached_later h le
example : ¬ check_c82fa09f88f7_25 20240229 20240228 := by
  unfold check_c82fa09f88f7_25 reached
  decide
example : check_c82fa09f88f7_25 20240229 20240229 ∧ check_c82fa09f88f7_25 20240229 20240301 := by
  unfold check_c82fa09f88f7_25 reached
  decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第六十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_216763adea20_60 := reached 20170101
theorem rule_216763adea20_60 (d : Nat) (h : check_216763adea20_60 d) (later : Nat) (le : d ≤ later) :
    check_216763adea20_60 later := reached_later h le
example : ¬ check_216763adea20_60 20161231 ∧ check_216763adea20_60 20170101 := by
  unfold check_216763adea20_60 reached
  decide

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第二十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb8aa0af7602_24 := reached 20220301
theorem rule_fb8aa0af7602_24 (d : Nat) (h : check_fb8aa0af7602_24 d) (later : Nat) (le : d ≤ later) :
    check_fb8aa0af7602_24 later := reached_later h le
example : ¬ check_fb8aa0af7602_24 20220228 ∧ check_fb8aa0af7602_24 20220301 := by
  unfold check_fb8aa0af7602_24 reached
  decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六十五条（节选）　本条例自2013年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e370f67cd8c_65 := reached 20130601
theorem rule_4e370f67cd8c_65 (d : Nat) (h : check_4e370f67cd8c_65 d) (later : Nat) (le : d ≤ later) :
    check_4e370f67cd8c_65 later := reached_later h le
example : ¬ check_4e370f67cd8c_65 20130531 ∧ check_4e370f67cd8c_65 20130601 := by
  unfold check_4e370f67cd8c_65 reached
  decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_299bd6a0a564_116 := reached 20170101
theorem rule_299bd6a0a564_116 (d : Nat) (h : check_299bd6a0a564_116 d) (later : Nat) (le : d ≤ later) :
    check_299bd6a0a564_116 later := reached_later h le
example : ¬ check_299bd6a0a564_116 20161231 ∧ check_299bd6a0a564_116 20170101 := by
  unfold check_299bd6a0a564_116 reached
  decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五十七条（节选）　本条例自2015年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ca721803c3d_57 := reached 20150201
theorem rule_0ca721803c3d_57 (d : Nat) (h : check_0ca721803c3d_57 d) (later : Nat) (le : d ≤ later) :
    check_0ca721803c3d_57 later := reached_later h le
example : ¬ check_0ca721803c3d_57 20150131 ∧ check_0ca721803c3d_57 20150201 := by
  unfold check_0ca721803c3d_57 reached
  decide

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_545fe7bb1520_64 := reached 20260101
theorem rule_545fe7bb1520_64 (d : Nat) (h : check_545fe7bb1520_64 d) (later : Nat) (le : d ≤ later) :
    check_545fe7bb1520_64 later := reached_later h le
example : ¬ check_545fe7bb1520_64 20251231 ∧ check_545fe7bb1520_64 20260101 := by
  unfold check_545fe7bb1520_64 reached
  decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十九条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3c2dd0ec7f5_99 := reached 20200701
theorem rule_d3c2dd0ec7f5_99 (d : Nat) (h : check_d3c2dd0ec7f5_99 d) (later : Nat) (le : d ≤ later) :
    check_d3c2dd0ec7f5_99 later := reached_later h le
example : ¬ check_d3c2dd0ec7f5_99 20200630 ∧ check_d3c2dd0ec7f5_99 20200701 := by
  unfold check_d3c2dd0ec7f5_99 reached
  decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第三十二条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a364d2d0eba5_32 := reached 20141001
theorem rule_a364d2d0eba5_32 (d : Nat) (h : check_a364d2d0eba5_32 d) (later : Nat) (le : d ≤ later) :
    check_a364d2d0eba5_32 later := reached_later h le
example : ¬ check_a364d2d0eba5_32 20140930 ∧ check_a364d2d0eba5_32 20141001 := by
  unfold check_a364d2d0eba5_32 reached
  decide

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aaf1f404228_26 (published day : Nat) := reached published day
theorem rule_4aaf1f404228_26 (published d later : Nat) (h : check_4aaf1f404228_26 published d) (le : d ≤ later) :
    check_4aaf1f404228_26 published later := reached_later h le
example : ¬ check_4aaf1f404228_26 20240229 20240228 := by
  unfold check_4aaf1f404228_26 reached
  decide
example : check_4aaf1f404228_26 20240229 20240229 ∧ check_4aaf1f404228_26 20240229 20240301 := by
  unfold check_4aaf1f404228_26 reached
  decide

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96b0e35bfeda_42 (published day : Nat) := reached published day
theorem rule_96b0e35bfeda_42 (published d later : Nat) (h : check_96b0e35bfeda_42 published d) (le : d ≤ later) :
    check_96b0e35bfeda_42 published later := reached_later h le
example : ¬ check_96b0e35bfeda_42 20240229 20240228 := by
  unfold check_96b0e35bfeda_42 reached
  decide
example : check_96b0e35bfeda_42 20240229 20240229 ∧ check_96b0e35bfeda_42 20240229 20240301 := by
  unfold check_96b0e35bfeda_42 reached
  decide

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76c98eb6d021_45 (published day : Nat) := reached published day
theorem rule_76c98eb6d021_45 (published d later : Nat) (h : check_76c98eb6d021_45 published d) (le : d ≤ later) :
    check_76c98eb6d021_45 published later := reached_later h le
example : ¬ check_76c98eb6d021_45 20240229 20240228 := by
  unfold check_76c98eb6d021_45 reached
  decide
example : check_76c98eb6d021_45 20240229 20240229 ∧ check_76c98eb6d021_45 20240229 20240301 := by
  unfold check_76c98eb6d021_45 reached
  decide

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十九条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cd559c5f47e_49 := reached 20251201
theorem rule_4cd559c5f47e_49 (d : Nat) (h : check_4cd559c5f47e_49 d) (later : Nat) (le : d ≤ later) :
    check_4cd559c5f47e_49 later := reached_later h le
example : ¬ check_4cd559c5f47e_49 20251130 ∧ check_4cd559c5f47e_49 20251201 := by
  unfold check_4cd559c5f47e_49 reached
  decide

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b62a3db8c7f_28 (published day : Nat) := reached published day
theorem rule_3b62a3db8c7f_28 (published d later : Nat) (h : check_3b62a3db8c7f_28 published d) (le : d ≤ later) :
    check_3b62a3db8c7f_28 published later := reached_later h le
example : ¬ check_3b62a3db8c7f_28 20240229 20240228 := by
  unfold check_3b62a3db8c7f_28 reached
  decide
example : check_3b62a3db8c7f_28 20240229 20240229 ∧ check_3b62a3db8c7f_28 20240229 20240301 := by
  unfold check_3b62a3db8c7f_28 reached
  decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十七条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a974c3dd5b4_67 := reached 20140901
theorem rule_7a974c3dd5b4_67 (d : Nat) (h : check_7a974c3dd5b4_67 d) (later : Nat) (le : d ≤ later) :
    check_7a974c3dd5b4_67 later := reached_later h le
example : ¬ check_7a974c3dd5b4_67 20140831 ∧ check_7a974c3dd5b4_67 20140901 := by
  unfold check_7a974c3dd5b4_67 reached
  decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第六十二条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_763c0c26e42b_62 := reached 20120201
theorem rule_763c0c26e42b_62 (d : Nat) (h : check_763c0c26e42b_62 d) (later : Nat) (le : d ≤ later) :
    check_763c0c26e42b_62 later := reached_later h le
example : ¬ check_763c0c26e42b_62 20120131 ∧ check_763c0c26e42b_62 20120201 := by
  unfold check_763c0c26e42b_62 reached
  decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第八十条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4c0864c3966_80 := reached 20180701
theorem rule_e4c0864c3966_80 (d : Nat) (h : check_e4c0864c3966_80 d) (later : Nat) (le : d ≤ later) :
    check_e4c0864c3966_80 later := reached_later h le
example : ¬ check_e4c0864c3966_80 20180630 ∧ check_e4c0864c3966_80 20180701 := by
  unfold check_e4c0864c3966_80 reached
  decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4794d8d1fb3_35 (published day : Nat) := reached published day
theorem rule_e4794d8d1fb3_35 (published d later : Nat) (h : check_e4794d8d1fb3_35 published d) (le : d ≤ later) :
    check_e4794d8d1fb3_35 published later := reached_later h le
example : ¬ check_e4794d8d1fb3_35 20240229 20240228 := by
  unfold check_e4794d8d1fb3_35 reached
  decide
example : check_e4794d8d1fb3_35 20240229 20240229 ∧ check_e4794d8d1fb3_35 20240229 20240301 := by
  unfold check_e4794d8d1fb3_35 reached
  decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三十七条（节选）　本条例自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1c3fa3435d7_37 := reached 20050801
theorem rule_f1c3fa3435d7_37 (d : Nat) (h : check_f1c3fa3435d7_37 d) (later : Nat) (le : d ≤ later) :
    check_f1c3fa3435d7_37 later := reached_later h le
example : ¬ check_f1c3fa3435d7_37 20050731 ∧ check_f1c3fa3435d7_37 20050801 := by
  unfold check_f1c3fa3435d7_37 reached
  decide

end LocalLaw.Supplement
