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

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十九条（节选）　本条例自1997年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86ca08137400_29 := reached 19970401
theorem rule_86ca08137400_29 (d : Nat) (h : check_86ca08137400_29 d) (later : Nat) (le : d ≤ later) :
    check_86ca08137400_29 later := reached_later h le
example : ¬ check_86ca08137400_29 19970331 ∧ check_86ca08137400_29 19970401 := by
  unfold check_86ca08137400_29 reached
  decide

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十九条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0485f73fb01_49 := reached 20180301
theorem rule_f0485f73fb01_49 (d : Nat) (h : check_f0485f73fb01_49 d) (later : Nat) (le : d ≤ later) :
    check_f0485f73fb01_49 later := reached_later h le
example : ¬ check_f0485f73fb01_49 20180228 ∧ check_f0485f73fb01_49 20180301 := by
  unfold check_f0485f73fb01_49 reached
  decide

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十九条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a212e78adea_19 := reached 20001001
theorem rule_2a212e78adea_19 (d : Nat) (h : check_2a212e78adea_19 d) (later : Nat) (le : d ≤ later) :
    check_2a212e78adea_19 later := reached_later h le
example : ¬ check_2a212e78adea_19 20000930 ∧ check_2a212e78adea_19 20001001 := by
  unfold check_2a212e78adea_19 reached
  decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第六十三条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2395f509a9ed_63 := reached 20220301
theorem rule_2395f509a9ed_63 (d : Nat) (h : check_2395f509a9ed_63 d) (later : Nat) (le : d ≤ later) :
    check_2395f509a9ed_63 later := reached_later h le
example : ¬ check_2395f509a9ed_63 20220228 ∧ check_2395f509a9ed_63 20220301 := by
  unfold check_2395f509a9ed_63 reached
  decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第八十六条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe2ad679a073_86 := reached 20220301
theorem rule_fe2ad679a073_86 (d : Nat) (h : check_fe2ad679a073_86 d) (later : Nat) (le : d ≤ later) :
    check_fe2ad679a073_86 later := reached_later h le
example : ¬ check_fe2ad679a073_86 20220228 ∧ check_fe2ad679a073_86 20220301 := by
  unfold check_fe2ad679a073_86 reached
  decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第四十三条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_730129860432_43 := reached 20070901
theorem rule_730129860432_43 (d : Nat) (h : check_730129860432_43 d) (later : Nat) (le : d ≤ later) :
    check_730129860432_43 later := reached_later h le
example : ¬ check_730129860432_43 20070831 ∧ check_730129860432_43 20070901 := by
  unfold check_730129860432_43 reached
  decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第四十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62377885dc7e_42 := reached 20190101
theorem rule_62377885dc7e_42 (d : Nat) (h : check_62377885dc7e_42 d) (later : Nat) (le : d ≤ later) :
    check_62377885dc7e_42 later := reached_later h le
example : ¬ check_62377885dc7e_42 20181231 ∧ check_62377885dc7e_42 20190101 := by
  unfold check_62377885dc7e_42 reached
  decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第四十六条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_633b3e8c3d07_46 := reached 20090101
theorem rule_633b3e8c3d07_46 (d : Nat) (h : check_633b3e8c3d07_46 d) (later : Nat) (le : d ≤ later) :
    check_633b3e8c3d07_46 later := reached_later h le
example : ¬ check_633b3e8c3d07_46 20081231 ∧ check_633b3e8c3d07_46 20090101 := by
  unfold check_633b3e8c3d07_46 reached
  decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第三十一条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04ff206d1311_31 := reached 20190501
theorem rule_04ff206d1311_31 (d : Nat) (h : check_04ff206d1311_31 d) (later : Nat) (le : d ≤ later) :
    check_04ff206d1311_31 later := reached_later h le
example : ¬ check_04ff206d1311_31 20190430 ∧ check_04ff206d1311_31 20190501 := by
  unfold check_04ff206d1311_31 reached
  decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第七十二条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b2fa61a8f39_72 := reached 20170501
theorem rule_7b2fa61a8f39_72 (d : Nat) (h : check_7b2fa61a8f39_72 d) (later : Nat) (le : d ≤ later) :
    check_7b2fa61a8f39_72 later := reached_later h le
example : ¬ check_7b2fa61a8f39_72 20170430 ∧ check_7b2fa61a8f39_72 20170501 := by
  unfold check_7b2fa61a8f39_72 reached
  decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第二十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c723a84d3c9_25 := reached 20180301
theorem rule_1c723a84d3c9_25 (d : Nat) (h : check_1c723a84d3c9_25 d) (later : Nat) (le : d ≤ later) :
    check_1c723a84d3c9_25 later := reached_later h le
example : ¬ check_1c723a84d3c9_25 20180228 ∧ check_1c723a84d3c9_25 20180301 := by
  unfold check_1c723a84d3c9_25 reached
  decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第二十三条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7da12695197_23 := reached 20030101
theorem rule_f7da12695197_23 (d : Nat) (h : check_f7da12695197_23 d) (later : Nat) (le : d ≤ later) :
    check_f7da12695197_23 later := reached_later h le
example : ¬ check_f7da12695197_23 20021231 ∧ check_f7da12695197_23 20030101 := by
  unfold check_f7da12695197_23 reached
  decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第二十条（节选）　本条例自2002年3月12日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1df5fb211bee_20 := reached 20020312
theorem rule_1df5fb211bee_20 (d : Nat) (h : check_1df5fb211bee_20 d) (later : Nat) (le : d ≤ later) :
    check_1df5fb211bee_20 later := reached_later h le
example : ¬ check_1df5fb211bee_20 20020311 ∧ check_1df5fb211bee_20 20020312 := by
  unfold check_1df5fb211bee_20 reached
  decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十九条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6990b51241d3_39 := reached 20091201
theorem rule_6990b51241d3_39 (d : Nat) (h : check_6990b51241d3_39 d) (later : Nat) (le : d ≤ later) :
    check_6990b51241d3_39 later := reached_later h le
example : ¬ check_6990b51241d3_39 20091130 ∧ check_6990b51241d3_39 20091201 := by
  unfold check_6990b51241d3_39 reached
  decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第四十二条（节选）　本条例自2023年3月12日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9df9532956e3_42 := reached 20230312
theorem rule_9df9532956e3_42 (d : Nat) (h : check_9df9532956e3_42 d) (later : Nat) (le : d ≤ later) :
    check_9df9532956e3_42 later := reached_later h le
example : ¬ check_9df9532956e3_42 20230311 ∧ check_9df9532956e3_42 20230312 := by
  unfold check_9df9532956e3_42 reached
  decide

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第四十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f080900bd144_42 := reached 20230501
theorem rule_f080900bd144_42 (d : Nat) (h : check_f080900bd144_42 d) (later : Nat) (le : d ≤ later) :
    check_f080900bd144_42 later := reached_later h le
example : ¬ check_f080900bd144_42 20230430 ∧ check_f080900bd144_42 20230501 := by
  unfold check_f080900bd144_42 reached
  decide

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十五条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a43f45a88a07_35 := reached 20210801
theorem rule_a43f45a88a07_35 (d : Nat) (h : check_a43f45a88a07_35 d) (later : Nat) (le : d ≤ later) :
    check_a43f45a88a07_35 later := reached_later h le
example : ¬ check_a43f45a88a07_35 20210731 ∧ check_a43f45a88a07_35 20210801 := by
  unfold check_a43f45a88a07_35 reached
  decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第四十三条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1d6580b7926_43 := reached 20201001
theorem rule_d1d6580b7926_43 (d : Nat) (h : check_d1d6580b7926_43 d) (later : Nat) (le : d ≤ later) :
    check_d1d6580b7926_43 later := reached_later h le
example : ¬ check_d1d6580b7926_43 20200930 ∧ check_d1d6580b7926_43 20201001 := by
  unfold check_d1d6580b7926_43 reached
  decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第二十八条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1eea07e43284_28 := reached 20160101
theorem rule_1eea07e43284_28 (d : Nat) (h : check_1eea07e43284_28 d) (later : Nat) (le : d ≤ later) :
    check_1eea07e43284_28 later := reached_later h le
example : ¬ check_1eea07e43284_28 20151231 ∧ check_1eea07e43284_28 20160101 := by
  unfold check_1eea07e43284_28 reached
  decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第五十六条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cac99031325_56 := reached 20100301
theorem rule_8cac99031325_56 (d : Nat) (h : check_8cac99031325_56 d) (later : Nat) (le : d ≤ later) :
    check_8cac99031325_56 later := reached_later h le
example : ¬ check_8cac99031325_56 20100228 ∧ check_8cac99031325_56 20100301 := by
  unfold check_8cac99031325_56 reached
  decide

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第五十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dab65973c46_51 := reached 20230101
theorem rule_9dab65973c46_51 (d : Nat) (h : check_9dab65973c46_51 d) (later : Nat) (le : d ≤ later) :
    check_9dab65973c46_51 later := reached_later h le
example : ¬ check_9dab65973c46_51 20221231 ∧ check_9dab65973c46_51 20230101 := by
  unfold check_9dab65973c46_51 reached
  decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十八条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d58f81c4c83_48 := reached 20190101
theorem rule_5d58f81c4c83_48 (d : Nat) (h : check_5d58f81c4c83_48 d) (later : Nat) (le : d ≤ later) :
    check_5d58f81c4c83_48 later := reached_later h le
example : ¬ check_5d58f81c4c83_48 20181231 ∧ check_5d58f81c4c83_48 20190101 := by
  unfold check_5d58f81c4c83_48 reached
  decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第二十四条（节选）　本条例自2009年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_841d0bc83b42_24 := reached 20090201
theorem rule_841d0bc83b42_24 (d : Nat) (h : check_841d0bc83b42_24 d) (later : Nat) (le : d ≤ later) :
    check_841d0bc83b42_24 later := reached_later h le
example : ¬ check_841d0bc83b42_24 20090131 ∧ check_841d0bc83b42_24 20090201 := by
  unfold check_841d0bc83b42_24 reached
  decide

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第七十条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4fabcc0b2f3_70 := reached 20230301
theorem rule_d4fabcc0b2f3_70 (d : Nat) (h : check_d4fabcc0b2f3_70 d) (later : Nat) (le : d ≤ later) :
    check_d4fabcc0b2f3_70 later := reached_later h le
example : ¬ check_d4fabcc0b2f3_70 20230228 ∧ check_d4fabcc0b2f3_70 20230301 := by
  unfold check_d4fabcc0b2f3_70 reached
  decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第四十五条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92cac1c3cecb_45 := reached 20220501
theorem rule_92cac1c3cecb_45 (d : Nat) (h : check_92cac1c3cecb_45 d) (later : Nat) (le : d ≤ later) :
    check_92cac1c3cecb_45 later := reached_later h le
example : ¬ check_92cac1c3cecb_45 20220430 ∧ check_92cac1c3cecb_45 20220501 := by
  unfold check_92cac1c3cecb_45 reached
  decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第四十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9154d71e5356_45 := reached 20190301
theorem rule_9154d71e5356_45 (d : Nat) (h : check_9154d71e5356_45 d) (later : Nat) (le : d ≤ later) :
    check_9154d71e5356_45 later := reached_later h le
example : ¬ check_9154d71e5356_45 20190228 ∧ check_9154d71e5356_45 20190301 := by
  unfold check_9154d71e5356_45 reached
  decide

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第十六条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32129975602c_16 := reached 20061001
theorem rule_32129975602c_16 (d : Nat) (h : check_32129975602c_16 d) (later : Nat) (le : d ≤ later) :
    check_32129975602c_16 later := reached_later h le
example : ¬ check_32129975602c_16 20060930 ∧ check_32129975602c_16 20061001 := by
  unfold check_32129975602c_16 reached
  decide

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第四十四条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bcc3d766935_44 := reached 20101001
theorem rule_3bcc3d766935_44 (d : Nat) (h : check_3bcc3d766935_44 d) (later : Nat) (le : d ≤ later) :
    check_3bcc3d766935_44 later := reached_later h le
example : ¬ check_3bcc3d766935_44 20100930 ∧ check_3bcc3d766935_44 20101001 := by
  unfold check_3bcc3d766935_44 reached
  decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十九条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11feb2690c8f_39 := reached 20191001
theorem rule_11feb2690c8f_39 (d : Nat) (h : check_11feb2690c8f_39 d) (later : Nat) (le : d ≤ later) :
    check_11feb2690c8f_39 later := reached_later h le
example : ¬ check_11feb2690c8f_39 20190930 ∧ check_11feb2690c8f_39 20191001 := by
  unfold check_11feb2690c8f_39 reached
  decide

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十八条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c99da1dd989b_38 := reached 20160301
theorem rule_c99da1dd989b_38 (d : Nat) (h : check_c99da1dd989b_38 d) (later : Nat) (le : d ≤ later) :
    check_c99da1dd989b_38 later := reached_later h le
example : ¬ check_c99da1dd989b_38 20160229 ∧ check_c99da1dd989b_38 20160301 := by
  unfold check_c99da1dd989b_38 reached
  decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第二十四条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4caa582a66f_24 := reached 20141001
theorem rule_e4caa582a66f_24 (d : Nat) (h : check_e4caa582a66f_24 d) (later : Nat) (le : d ≤ later) :
    check_e4caa582a66f_24 later := reached_later h le
example : ¬ check_e4caa582a66f_24 20140930 ∧ check_e4caa582a66f_24 20141001 := by
  unfold check_e4caa582a66f_24 reached
  decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第五十五条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf401be61809_55 := reached 20200601
theorem rule_bf401be61809_55 (d : Nat) (h : check_bf401be61809_55 d) (later : Nat) (le : d ≤ later) :
    check_bf401be61809_55 later := reached_later h le
example : ¬ check_bf401be61809_55 20200531 ∧ check_bf401be61809_55 20200601 := by
  unfold check_bf401be61809_55 reached
  decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第四十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4260a4354b5_46 := reached 20220101
theorem rule_e4260a4354b5_46 (d : Nat) (h : check_e4260a4354b5_46 d) (later : Nat) (le : d ≤ later) :
    check_e4260a4354b5_46 later := reached_later h le
example : ¬ check_e4260a4354b5_46 20211231 ∧ check_e4260a4354b5_46 20220101 := by
  unfold check_e4260a4354b5_46 reached
  decide

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b84fdd07b63_38 := reached 20250101
theorem rule_8b84fdd07b63_38 (d : Nat) (h : check_8b84fdd07b63_38 d) (later : Nat) (le : d ≤ later) :
    check_8b84fdd07b63_38 later := reached_later h le
example : ¬ check_8b84fdd07b63_38 20241231 ∧ check_8b84fdd07b63_38 20250101 := by
  unfold check_8b84fdd07b63_38 reached
  decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第十四条（节选）　本条例自2000年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9844a72defe_14 := reached 20000201
theorem rule_c9844a72defe_14 (d : Nat) (h : check_c9844a72defe_14 d) (later : Nat) (le : d ≤ later) :
    check_c9844a72defe_14 later := reached_later h le
example : ¬ check_c9844a72defe_14 20000131 ∧ check_c9844a72defe_14 20000201 := by
  unfold check_c9844a72defe_14 reached
  decide

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第七十条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89dce6e46fe9_70 := reached 20230701
theorem rule_89dce6e46fe9_70 (d : Nat) (h : check_89dce6e46fe9_70 d) (later : Nat) (le : d ≤ later) :
    check_89dce6e46fe9_70 later := reached_later h le
example : ¬ check_89dce6e46fe9_70 20230630 ∧ check_89dce6e46fe9_70 20230701 := by
  unfold check_89dce6e46fe9_70 reached
  decide

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十七条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5bf01dbb330_47 := reached 20200501
theorem rule_d5bf01dbb330_47 (d : Nat) (h : check_d5bf01dbb330_47 d) (later : Nat) (le : d ≤ later) :
    check_d5bf01dbb330_47 later := reached_later h le
example : ¬ check_d5bf01dbb330_47 20200430 ∧ check_d5bf01dbb330_47 20200501 := by
  unfold check_d5bf01dbb330_47 reached
  decide

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第四十三条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20e22f94e454_43 := reached 20230601
theorem rule_20e22f94e454_43 (d : Nat) (h : check_20e22f94e454_43 d) (later : Nat) (le : d ≤ later) :
    check_20e22f94e454_43 later := reached_later h le
example : ¬ check_20e22f94e454_43 20230531 ∧ check_20e22f94e454_43 20230601 := by
  unfold check_20e22f94e454_43 reached
  decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第三十五条（节选）　本条例自2010年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_768ada05973f_35 := reached 20100322
theorem rule_768ada05973f_35 (d : Nat) (h : check_768ada05973f_35 d) (later : Nat) (le : d ≤ later) :
    check_768ada05973f_35 later := reached_later h le
example : ¬ check_768ada05973f_35 20100321 ∧ check_768ada05973f_35 20100322 := by
  unfold check_768ada05973f_35 reached
  decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十九条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b805f67a0e0e_59 := reached 20160601
theorem rule_b805f67a0e0e_59 (d : Nat) (h : check_b805f67a0e0e_59 d) (later : Nat) (le : d ≤ later) :
    check_b805f67a0e0e_59 later := reached_later h le
example : ¬ check_b805f67a0e0e_59 20160531 ∧ check_b805f67a0e0e_59 20160601 := by
  unfold check_b805f67a0e0e_59 reached
  decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第五十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c99fac24514_57 := reached 20210101
theorem rule_8c99fac24514_57 (d : Nat) (h : check_8c99fac24514_57 d) (later : Nat) (le : d ≤ later) :
    check_8c99fac24514_57 later := reached_later h le
example : ¬ check_8c99fac24514_57 20201231 ∧ check_8c99fac24514_57 20210101 := by
  unfold check_8c99fac24514_57 reached
  decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第四十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03489d847355_45 := reached 20110101
theorem rule_03489d847355_45 (d : Nat) (h : check_03489d847355_45 d) (later : Nat) (le : d ≤ later) :
    check_03489d847355_45 later := reached_later h le
example : ¬ check_03489d847355_45 20101231 ∧ check_03489d847355_45 20110101 := by
  unfold check_03489d847355_45 reached
  decide

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十八条（节选）　本条例自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f3546ea7ea9_18 := reached 19991201
theorem rule_0f3546ea7ea9_18 (d : Nat) (h : check_0f3546ea7ea9_18 d) (later : Nat) (le : d ≤ later) :
    check_0f3546ea7ea9_18 later := reached_later h le
example : ¬ check_0f3546ea7ea9_18 19991130 ∧ check_0f3546ea7ea9_18 19991201 := by
  unfold check_0f3546ea7ea9_18 reached
  decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_188240b1d970_29 := reached 20140101
theorem rule_188240b1d970_29 (d : Nat) (h : check_188240b1d970_29 d) (later : Nat) (le : d ≤ later) :
    check_188240b1d970_29 later := reached_later h le
example : ¬ check_188240b1d970_29 20131231 ∧ check_188240b1d970_29 20140101 := by
  unfold check_188240b1d970_29 reached
  decide

end LocalLaw.Supplement
