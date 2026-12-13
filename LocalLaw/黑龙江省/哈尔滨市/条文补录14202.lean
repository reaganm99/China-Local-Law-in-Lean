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

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第二十三条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88fd3e1c00e3_23 := reached 20210901
theorem rule_88fd3e1c00e3_23 (d : Nat) (h : check_88fd3e1c00e3_23 d) (later : Nat) (le : d ≤ later) :
    check_88fd3e1c00e3_23 later := reached_later h le
example : ¬ check_88fd3e1c00e3_23 20210831 ∧ check_88fd3e1c00e3_23 20210901 := by
  unfold check_88fd3e1c00e3_23 reached
  decide

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十七条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2d3751c88c0_37 := reached 20040201
theorem rule_b2d3751c88c0_37 (d : Nat) (h : check_b2d3751c88c0_37 d) (later : Nat) (le : d ≤ later) :
    check_b2d3751c88c0_37 later := reached_later h le
example : ¬ check_b2d3751c88c0_37 20040131 ∧ check_b2d3751c88c0_37 20040201 := by
  unfold check_b2d3751c88c0_37 reached
  decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第八十二条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfd4409ecff7_82 := reached 20170601
theorem rule_bfd4409ecff7_82 (d : Nat) (h : check_bfd4409ecff7_82 d) (later : Nat) (le : d ≤ later) :
    check_bfd4409ecff7_82 later := reached_later h le
example : ¬ check_bfd4409ecff7_82 20170531 ∧ check_bfd4409ecff7_82 20170601 := by
  unfold check_bfd4409ecff7_82 reached
  decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第三十条（节选）　本条例自2002年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9caed8fef630_30 := reached 20020601
theorem rule_9caed8fef630_30 (d : Nat) (h : check_9caed8fef630_30 d) (later : Nat) (le : d ≤ later) :
    check_9caed8fef630_30 later := reached_later h le
example : ¬ check_9caed8fef630_30 20020531 ∧ check_9caed8fef630_30 20020601 := by
  unfold check_9caed8fef630_30 reached
  decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六十七条（节选）　本条例自2012年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe3a14d16910_67 := reached 20120401
theorem rule_fe3a14d16910_67 (d : Nat) (h : check_fe3a14d16910_67 d) (later : Nat) (le : d ≤ later) :
    check_fe3a14d16910_67 later := reached_later h le
example : ¬ check_fe3a14d16910_67 20120331 ∧ check_fe3a14d16910_67 20120401 := by
  unfold check_fe3a14d16910_67 reached
  decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二十八条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0827004afcca_28 := reached 20120301
theorem rule_0827004afcca_28 (d : Nat) (h : check_0827004afcca_28 d) (later : Nat) (le : d ≤ later) :
    check_0827004afcca_28 later := reached_later h le
example : ¬ check_0827004afcca_28 20120229 ∧ check_0827004afcca_28 20120301 := by
  unfold check_0827004afcca_28 reached
  decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第八十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3dc8d3147aba_81 := reached 20120501
theorem rule_3dc8d3147aba_81 (d : Nat) (h : check_3dc8d3147aba_81 d) (later : Nat) (le : d ≤ later) :
    check_3dc8d3147aba_81 later := reached_later h le
example : ¬ check_3dc8d3147aba_81 20120430 ∧ check_3dc8d3147aba_81 20120501 := by
  unfold check_3dc8d3147aba_81 reached
  decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十九条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5fb1aad4ce3_69 := reached 20100501
theorem rule_b5fb1aad4ce3_69 (d : Nat) (h : check_b5fb1aad4ce3_69 d) (later : Nat) (le : d ≤ later) :
    check_b5fb1aad4ce3_69 later := reached_later h le
example : ¬ check_b5fb1aad4ce3_69 20100430 ∧ check_b5fb1aad4ce3_69 20100501 := by
  unfold check_b5fb1aad4ce3_69 reached
  decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四十七条（节选）　本条例自2001年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc0254bd9d34_47 := reached 20010601
theorem rule_bc0254bd9d34_47 (d : Nat) (h : check_bc0254bd9d34_47 d) (later : Nat) (le : d ≤ later) :
    check_bc0254bd9d34_47 later := reached_later h le
example : ¬ check_bc0254bd9d34_47 20010531 ∧ check_bc0254bd9d34_47 20010601 := by
  unfold check_bc0254bd9d34_47 reached
  decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第四十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36aa82c3d685_40 := reached 20170301
theorem rule_36aa82c3d685_40 (d : Nat) (h : check_36aa82c3d685_40 d) (later : Nat) (le : d ≤ later) :
    check_36aa82c3d685_40 later := reached_later h le
example : ¬ check_36aa82c3d685_40 20170228 ∧ check_36aa82c3d685_40 20170301 := by
  unfold check_36aa82c3d685_40 reached
  decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十八条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f4c47e96ee3_28 := reached 20150401
theorem rule_9f4c47e96ee3_28 (d : Nat) (h : check_9f4c47e96ee3_28 d) (later : Nat) (le : d ≤ later) :
    check_9f4c47e96ee3_28 later := reached_later h le
example : ¬ check_9f4c47e96ee3_28 20150331 ∧ check_9f4c47e96ee3_28 20150401 := by
  unfold check_9f4c47e96ee3_28 reached
  decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第六十三条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89070957948b_63 := reached 20150101
theorem rule_89070957948b_63 (d : Nat) (h : check_89070957948b_63 d) (later : Nat) (le : d ≤ later) :
    check_89070957948b_63 later := reached_later h le
example : ¬ check_89070957948b_63 20141231 ∧ check_89070957948b_63 20150101 := by
  unfold check_89070957948b_63 reached
  decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第二十三条（节选）　本规定自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cad4bcf4d01a_23 := reached 20230301
theorem rule_cad4bcf4d01a_23 (d : Nat) (h : check_cad4bcf4d01a_23 d) (later : Nat) (le : d ≤ later) :
    check_cad4bcf4d01a_23 later := reached_later h le
example : ¬ check_cad4bcf4d01a_23 20230228 ∧ check_cad4bcf4d01a_23 20230301 := by
  unfold check_cad4bcf4d01a_23 reached
  decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第六十九条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_764f5b15458f_69 := reached 20110601
theorem rule_764f5b15458f_69 (d : Nat) (h : check_764f5b15458f_69 d) (later : Nat) (le : d ≤ later) :
    check_764f5b15458f_69 later := reached_later h le
example : ¬ check_764f5b15458f_69 20110531 ∧ check_764f5b15458f_69 20110601 := by
  unfold check_764f5b15458f_69 reached
  decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第十七条（节选）　本规定自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f4e67c5cacd_17 := reached 20180301
theorem rule_1f4e67c5cacd_17 (d : Nat) (h : check_1f4e67c5cacd_17 d) (later : Nat) (le : d ≤ later) :
    check_1f4e67c5cacd_17 later := reached_later h le
example : ¬ check_1f4e67c5cacd_17 20180228 ∧ check_1f4e67c5cacd_17 20180301 := by
  unfold check_1f4e67c5cacd_17 reached
  decide

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第二十七条（节选）　本规定自2019年8月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d5d10721ebf_27 := reached 20190805
theorem rule_1d5d10721ebf_27 (d : Nat) (h : check_1d5d10721ebf_27 d) (later : Nat) (le : d ≤ later) :
    check_1d5d10721ebf_27 later := reached_later h le
example : ¬ check_1d5d10721ebf_27 20190804 ∧ check_1d5d10721ebf_27 20190805 := by
  unfold check_1d5d10721ebf_27 reached
  decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第五十六条（节选）　本条例自2024年12月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cde91cab2cd8_56 := reached 20241215
theorem rule_cde91cab2cd8_56 (d : Nat) (h : check_cde91cab2cd8_56 d) (later : Nat) (le : d ≤ later) :
    check_cde91cab2cd8_56 later := reached_later h le
example : ¬ check_cde91cab2cd8_56 20241214 ∧ check_cde91cab2cd8_56 20241215 := by
  unfold check_cde91cab2cd8_56 reached
  decide

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第十条（节选）　本规定自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9922a33d71d1_10 := reached 20211001
theorem rule_9922a33d71d1_10 (d : Nat) (h : check_9922a33d71d1_10 d) (later : Nat) (le : d ≤ later) :
    check_9922a33d71d1_10 later := reached_later h le
example : ¬ check_9922a33d71d1_10 20210930 ∧ check_9922a33d71d1_10 20211001 := by
  unfold check_9922a33d71d1_10 reached
  decide

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十八条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09fb2516b39b_28 := reached 20080301
theorem rule_09fb2516b39b_28 (d : Nat) (h : check_09fb2516b39b_28 d) (later : Nat) (le : d ≤ later) :
    check_09fb2516b39b_28 later := reached_later h le
example : ¬ check_09fb2516b39b_28 20080229 ∧ check_09fb2516b39b_28 20080301 := by
  unfold check_09fb2516b39b_28 reached
  decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三十六条（节选）　本规定自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b7cb6ae18ec_36 := reached 20051201
theorem rule_8b7cb6ae18ec_36 (d : Nat) (h : check_8b7cb6ae18ec_36 d) (later : Nat) (le : d ≤ later) :
    check_8b7cb6ae18ec_36 later := reached_later h le
example : ¬ check_8b7cb6ae18ec_36 20051130 ∧ check_8b7cb6ae18ec_36 20051201 := by
  unfold check_8b7cb6ae18ec_36 reached
  decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第四十条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c720787244a_40 := reached 20210901
theorem rule_5c720787244a_40 (d : Nat) (h : check_5c720787244a_40 d) (later : Nat) (le : d ≤ later) :
    check_5c720787244a_40 later := reached_later h le
example : ¬ check_5c720787244a_40 20210831 ∧ check_5c720787244a_40 20210901 := by
  unfold check_5c720787244a_40 reached
  decide

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第三十五条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bb0702fabce_35 := reached 20031001
theorem rule_4bb0702fabce_35 (d : Nat) (h : check_4bb0702fabce_35 d) (later : Nat) (le : d ≤ later) :
    check_4bb0702fabce_35 later := reached_later h le
example : ¬ check_4bb0702fabce_35 20030930 ∧ check_4bb0702fabce_35 20031001 := by
  unfold check_4bb0702fabce_35 reached
  decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十九条（节选）　本规定自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_335e4d9a679b_19 := reached 20250801
theorem rule_335e4d9a679b_19 (d : Nat) (h : check_335e4d9a679b_19 d) (later : Nat) (le : d ≤ later) :
    check_335e4d9a679b_19 later := reached_later h le
example : ¬ check_335e4d9a679b_19 20250731 ∧ check_335e4d9a679b_19 20250801 := by
  unfold check_335e4d9a679b_19 reached
  decide

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十五条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f638236db51_35 := reached 20200301
theorem rule_0f638236db51_35 (d : Nat) (h : check_0f638236db51_35 d) (later : Nat) (le : d ≤ later) :
    check_0f638236db51_35 later := reached_later h le
example : ¬ check_0f638236db51_35 20200229 ∧ check_0f638236db51_35 20200301 := by
  unfold check_0f638236db51_35 reached
  decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第五十三条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bb1250bb6e6_53 := reached 20121201
theorem rule_5bb1250bb6e6_53 (d : Nat) (h : check_5bb1250bb6e6_53 d) (later : Nat) (le : d ≤ later) :
    check_5bb1250bb6e6_53 later := reached_later h le
example : ¬ check_5bb1250bb6e6_53 20121130 ∧ check_5bb1250bb6e6_53 20121201 := by
  unfold check_5bb1250bb6e6_53 reached
  decide

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第九条（节选）　本规定自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_274815285f86_9 := reached 20190201
theorem rule_274815285f86_9 (d : Nat) (h : check_274815285f86_9 d) (later : Nat) (le : d ≤ later) :
    check_274815285f86_9 later := reached_later h le
example : ¬ check_274815285f86_9 20190131 ∧ check_274815285f86_9 20190201 := by
  unfold check_274815285f86_9 reached
  decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第三十条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dff670eab84_30 := reached 20030901
theorem rule_0dff670eab84_30 (d : Nat) (h : check_0dff670eab84_30 d) (later : Nat) (le : d ≤ later) :
    check_0dff670eab84_30 later := reached_later h le
example : ¬ check_0dff670eab84_30 20030831 ∧ check_0dff670eab84_30 20030901 := by
  unfold check_0dff670eab84_30 reached
  decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b7ca53c8619_37 (published day : Nat) := reached published day
theorem rule_1b7ca53c8619_37 (published d later : Nat) (h : check_1b7ca53c8619_37 published d) (le : d ≤ later) :
    check_1b7ca53c8619_37 published later := reached_later h le
example : ¬ check_1b7ca53c8619_37 20240229 20240228 := by
  unfold check_1b7ca53c8619_37 reached
  decide
example : check_1b7ca53c8619_37 20240229 20240229 ∧ check_1b7ca53c8619_37 20240229 20240301 := by
  unfold check_1b7ca53c8619_37 reached
  decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十七条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afde33c0db01_47 := reached 20211001
theorem rule_afde33c0db01_47 (d : Nat) (h : check_afde33c0db01_47 d) (later : Nat) (le : d ≤ later) :
    check_afde33c0db01_47 later := reached_later h le
example : ¬ check_afde33c0db01_47 20210930 ∧ check_afde33c0db01_47 20211001 := by
  unfold check_afde33c0db01_47 reached
  decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第三十四条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06f057ae29d9_34 := reached 20120201
theorem rule_06f057ae29d9_34 (d : Nat) (h : check_06f057ae29d9_34 d) (later : Nat) (le : d ≤ later) :
    check_06f057ae29d9_34 later := reached_later h le
example : ¬ check_06f057ae29d9_34 20120131 ∧ check_06f057ae29d9_34 20120201 := by
  unfold check_06f057ae29d9_34 reached
  decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第四十四条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1011717703fe_44 := reached 20060301
theorem rule_1011717703fe_44 (d : Nat) (h : check_1011717703fe_44 d) (later : Nat) (le : d ≤ later) :
    check_1011717703fe_44 later := reached_later h le
example : ¬ check_1011717703fe_44 20060228 ∧ check_1011717703fe_44 20060301 := by
  unfold check_1011717703fe_44 reached
  decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第四十七条（节选）　本条例自2021年5月25日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f3345a79058_47 := reached 20210525
theorem rule_1f3345a79058_47 (d : Nat) (h : check_1f3345a79058_47 d) (later : Nat) (le : d ≤ later) :
    check_1f3345a79058_47 later := reached_later h le
example : ¬ check_1f3345a79058_47 20210524 ∧ check_1f3345a79058_47 20210525 := by
  unfold check_1f3345a79058_47 reached
  decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第三十三条（节选）　本条例自2022年12月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c24cfc0948b1_33 := reached 20221215
theorem rule_c24cfc0948b1_33 (d : Nat) (h : check_c24cfc0948b1_33 d) (later : Nat) (le : d ≤ later) :
    check_c24cfc0948b1_33 later := reached_later h le
example : ¬ check_c24cfc0948b1_33 20221214 ∧ check_c24cfc0948b1_33 20221215 := by
  unfold check_c24cfc0948b1_33 reached
  decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第六十条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7772e4cc1411_60 := reached 20180301
theorem rule_7772e4cc1411_60 (d : Nat) (h : check_7772e4cc1411_60 d) (later : Nat) (le : d ≤ later) :
    check_7772e4cc1411_60 later := reached_later h le
example : ¬ check_7772e4cc1411_60 20180228 ∧ check_7772e4cc1411_60 20180301 := by
  unfold check_7772e4cc1411_60 reached
  decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第四十四条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11efe21df3fe_44 := reached 20121101
theorem rule_11efe21df3fe_44 (d : Nat) (h : check_11efe21df3fe_44 d) (later : Nat) (le : d ≤ later) :
    check_11efe21df3fe_44 later := reached_later h le
example : ¬ check_11efe21df3fe_44 20121031 ∧ check_11efe21df3fe_44 20121101 := by
  unfold check_11efe21df3fe_44 reached
  decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四十五条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94544702489d_45 := reached 20210201
theorem rule_94544702489d_45 (d : Nat) (h : check_94544702489d_45 d) (later : Nat) (le : d ≤ later) :
    check_94544702489d_45 later := reached_later h le
example : ¬ check_94544702489d_45 20210131 ∧ check_94544702489d_45 20210201 := by
  unfold check_94544702489d_45 reached
  decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第五十一条（节选）　本规定自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38db80434386_51 := reached 20040901
theorem rule_38db80434386_51 (d : Nat) (h : check_38db80434386_51 d) (later : Nat) (le : d ≤ later) :
    check_38db80434386_51 later := reached_later h le
example : ¬ check_38db80434386_51 20040831 ∧ check_38db80434386_51 20040901 := by
  unfold check_38db80434386_51 reached
  decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第三十条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_348b32b5451e_30 := reached 20210601
theorem rule_348b32b5451e_30 (d : Nat) (h : check_348b32b5451e_30 d) (later : Nat) (le : d ≤ later) :
    check_348b32b5451e_30 later := reached_later h le
example : ¬ check_348b32b5451e_30 20210531 ∧ check_348b32b5451e_30 20210601 := by
  unfold check_348b32b5451e_30 reached
  decide

end LocalLaw.Supplement
