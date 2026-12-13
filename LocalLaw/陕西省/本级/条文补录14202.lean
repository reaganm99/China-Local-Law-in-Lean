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

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第四十六条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_089c427b2d2f_46 := reached 20150301
theorem rule_089c427b2d2f_46 (d : Nat) (h : check_089c427b2d2f_46 d) (later : Nat) (le : d ≤ later) :
    check_089c427b2d2f_46 later := reached_later h le
example : ¬ check_089c427b2d2f_46 20150228 ∧ check_089c427b2d2f_46 20150301 := by
  unfold check_089c427b2d2f_46 reached
  decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第八十三条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79513a30ca8f_83 := reached 20170901
theorem rule_79513a30ca8f_83 (d : Nat) (h : check_79513a30ca8f_83 d) (later : Nat) (le : d ≤ later) :
    check_79513a30ca8f_83 later := reached_later h le
example : ¬ check_79513a30ca8f_83 20170831 ∧ check_79513a30ca8f_83 20170901 := by
  unfold check_79513a30ca8f_83 reached
  decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第三十二条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9667a1721f6c_32 := reached 20230901
theorem rule_9667a1721f6c_32 (d : Nat) (h : check_9667a1721f6c_32 d) (later : Nat) (le : d ≤ later) :
    check_9667a1721f6c_32 later := reached_later h le
example : ¬ check_9667a1721f6c_32 20230831 ∧ check_9667a1721f6c_32 20230901 := by
  unfold check_9667a1721f6c_32 reached
  decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第二十五条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20aa1fb37fbd_25 := reached 20070101
theorem rule_20aa1fb37fbd_25 (d : Nat) (h : check_20aa1fb37fbd_25 d) (later : Nat) (le : d ≤ later) :
    check_20aa1fb37fbd_25 later := reached_later h le
example : ¬ check_20aa1fb37fbd_25 20061231 ∧ check_20aa1fb37fbd_25 20070101 := by
  unfold check_20aa1fb37fbd_25 reached
  decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百一十五条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_872bf1468634_115 := reached 20230401
theorem rule_872bf1468634_115 (d : Nat) (h : check_872bf1468634_115 d) (later : Nat) (le : d ≤ later) :
    check_872bf1468634_115 later := reached_later h le
example : ¬ check_872bf1468634_115 20230331 ∧ check_872bf1468634_115 20230401 := by
  unfold check_872bf1468634_115 reached
  decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第五十六条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec8e9484c4d5_56 := reached 20230601
theorem rule_ec8e9484c4d5_56 (d : Nat) (h : check_ec8e9484c4d5_56 d) (later : Nat) (le : d ≤ later) :
    check_ec8e9484c4d5_56 later := reached_later h le
example : ¬ check_ec8e9484c4d5_56 20230531 ∧ check_ec8e9484c4d5_56 20230601 := by
  unfold check_ec8e9484c4d5_56 reached
  decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十八条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92a292533651_48 := reached 20191201
theorem rule_92a292533651_48 (d : Nat) (h : check_92a292533651_48 d) (later : Nat) (le : d ≤ later) :
    check_92a292533651_48 later := reached_later h le
example : ¬ check_92a292533651_48 20191130 ∧ check_92a292533651_48 20191201 := by
  unfold check_92a292533651_48 reached
  decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第五十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a07a741cbbe_53 := reached 20080101
theorem rule_5a07a741cbbe_53 (d : Nat) (h : check_5a07a741cbbe_53 d) (later : Nat) (le : d ≤ later) :
    check_5a07a741cbbe_53 later := reached_later h le
example : ¬ check_5a07a741cbbe_53 20071231 ∧ check_5a07a741cbbe_53 20080101 := by
  unfold check_5a07a741cbbe_53 reached
  decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十八条（节选）　本条例自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac633ebc2004_38 (published day : Nat) := reached published day
theorem rule_ac633ebc2004_38 (published d later : Nat) (h : check_ac633ebc2004_38 published d) (le : d ≤ later) :
    check_ac633ebc2004_38 published later := reached_later h le
example : ¬ check_ac633ebc2004_38 20240229 20240228 := by
  unfold check_ac633ebc2004_38 reached
  decide
example : check_ac633ebc2004_38 20240229 20240229 ∧ check_ac633ebc2004_38 20240229 20240301 := by
  unfold check_ac633ebc2004_38 reached
  decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第四十七条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d63188a0bfd_47 := reached 20091001
theorem rule_0d63188a0bfd_47 (d : Nat) (h : check_0d63188a0bfd_47 d) (later : Nat) (le : d ≤ later) :
    check_0d63188a0bfd_47 later := reached_later h le
example : ¬ check_0d63188a0bfd_47 20090930 ∧ check_0d63188a0bfd_47 20091001 := by
  unfold check_0d63188a0bfd_47 reached
  decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十八条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_959e08de7261_48 := reached 20160101
theorem rule_959e08de7261_48 (d : Nat) (h : check_959e08de7261_48 d) (later : Nat) (le : d ≤ later) :
    check_959e08de7261_48 later := reached_later h le
example : ¬ check_959e08de7261_48 20151231 ∧ check_959e08de7261_48 20160101 := by
  unfold check_959e08de7261_48 reached
  decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第二十七条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_459b02bc5b9d_27 := reached 20250101
theorem rule_459b02bc5b9d_27 (d : Nat) (h : check_459b02bc5b9d_27 d) (later : Nat) (le : d ≤ later) :
    check_459b02bc5b9d_27 later := reached_later h le
example : ¬ check_459b02bc5b9d_27 20241231 ∧ check_459b02bc5b9d_27 20250101 := by
  unfold check_459b02bc5b9d_27 reached
  decide

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第五十二条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c4495325ef9_52 := reached 20250701
theorem rule_8c4495325ef9_52 (d : Nat) (h : check_8c4495325ef9_52 d) (later : Nat) (le : d ≤ later) :
    check_8c4495325ef9_52 later := reached_later h le
example : ¬ check_8c4495325ef9_52 20250630 ∧ check_8c4495325ef9_52 20250701 := by
  unfold check_8c4495325ef9_52 reached
  decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第四十三条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fd6db380f87_43 := reached 20070701
theorem rule_4fd6db380f87_43 (d : Nat) (h : check_4fd6db380f87_43 d) (later : Nat) (le : d ≤ later) :
    check_4fd6db380f87_43 later := reached_later h le
example : ¬ check_4fd6db380f87_43 20070630 ∧ check_4fd6db380f87_43 20070701 := by
  unfold check_4fd6db380f87_43 reached
  decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68a00af2e0b4_48 := reached 20260101
theorem rule_68a00af2e0b4_48 (d : Nat) (h : check_68a00af2e0b4_48 d) (later : Nat) (le : d ≤ later) :
    check_68a00af2e0b4_48 later := reached_later h le
example : ¬ check_68a00af2e0b4_48 20251231 ∧ check_68a00af2e0b4_48 20260101 := by
  unfold check_68a00af2e0b4_48 reached
  decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eca64a133a9b_66 (published day : Nat) := reached published day
theorem rule_eca64a133a9b_66 (published d later : Nat) (h : check_eca64a133a9b_66 published d) (le : d ≤ later) :
    check_eca64a133a9b_66 published later := reached_later h le
example : ¬ check_eca64a133a9b_66 20240229 20240228 := by
  unfold check_eca64a133a9b_66 reached
  decide
example : check_eca64a133a9b_66 20240229 20240229 ∧ check_eca64a133a9b_66 20240229 20240301 := by
  unfold check_eca64a133a9b_66 reached
  decide

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3264b2340ff_43 (published day : Nat) := reached published day
theorem rule_e3264b2340ff_43 (published d later : Nat) (h : check_e3264b2340ff_43 published d) (le : d ≤ later) :
    check_e3264b2340ff_43 published later := reached_later h le
example : ¬ check_e3264b2340ff_43 20240229 20240228 := by
  unfold check_e3264b2340ff_43 reached
  decide
example : check_e3264b2340ff_43 20240229 20240229 ∧ check_e3264b2340ff_43 20240229 20240301 := by
  unfold check_e3264b2340ff_43 reached
  decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10fc39ce3a38_45 (published day : Nat) := reached published day
theorem rule_10fc39ce3a38_45 (published d later : Nat) (h : check_10fc39ce3a38_45 published d) (le : d ≤ later) :
    check_10fc39ce3a38_45 published later := reached_later h le
example : ¬ check_10fc39ce3a38_45 20240229 20240228 := by
  unfold check_10fc39ce3a38_45 reached
  decide
example : check_10fc39ce3a38_45 20240229 20240229 ∧ check_10fc39ce3a38_45 20240229 20240301 := by
  unfold check_10fc39ce3a38_45 reached
  decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第七十条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd25b39cb4e5_70 := reached 20070701
theorem rule_cd25b39cb4e5_70 (d : Nat) (h : check_cd25b39cb4e5_70 d) (later : Nat) (le : d ≤ later) :
    check_cd25b39cb4e5_70 later := reached_later h le
example : ¬ check_cd25b39cb4e5_70 20070630 ∧ check_cd25b39cb4e5_70 20070701 := by
  unfold check_cd25b39cb4e5_70 reached
  decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第六十二条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c1341e9c87e_62 := reached 20150101
theorem rule_4c1341e9c87e_62 (d : Nat) (h : check_4c1341e9c87e_62 d) (later : Nat) (le : d ≤ later) :
    check_4c1341e9c87e_62 later := reached_later h le
example : ¬ check_4c1341e9c87e_62 20141231 ∧ check_4c1341e9c87e_62 20150101 := by
  unfold check_4c1341e9c87e_62 reached
  decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a6329e2eed0_41 (published day : Nat) := reached published day
theorem rule_3a6329e2eed0_41 (published d later : Nat) (h : check_3a6329e2eed0_41 published d) (le : d ≤ later) :
    check_3a6329e2eed0_41 published later := reached_later h le
example : ¬ check_3a6329e2eed0_41 20240229 20240228 := by
  unfold check_3a6329e2eed0_41 reached
  decide
example : check_3a6329e2eed0_41 20240229 20240229 ∧ check_3a6329e2eed0_41 20240229 20240301 := by
  unfold check_3a6329e2eed0_41 reached
  decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第五十一条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f2b8b2069c3_51 := reached 20011001
theorem rule_8f2b8b2069c3_51 (d : Nat) (h : check_8f2b8b2069c3_51 d) (later : Nat) (le : d ≤ later) :
    check_8f2b8b2069c3_51 later := reached_later h le
example : ¬ check_8f2b8b2069c3_51 20010930 ∧ check_8f2b8b2069c3_51 20011001 := by
  unfold check_8f2b8b2069c3_51 reached
  decide

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e77297139ef6_20 (published day : Nat) := reached published day
theorem rule_e77297139ef6_20 (published d later : Nat) (h : check_e77297139ef6_20 published d) (le : d ≤ later) :
    check_e77297139ef6_20 published later := reached_later h le
example : ¬ check_e77297139ef6_20 20240229 20240228 := by
  unfold check_e77297139ef6_20 reached
  decide
example : check_e77297139ef6_20 20240229 20240229 ∧ check_e77297139ef6_20 20240229 20240301 := by
  unfold check_e77297139ef6_20 reached
  decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第七十条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dd78c77459d_70 := reached 20101001
theorem rule_1dd78c77459d_70 (d : Nat) (h : check_1dd78c77459d_70 d) (later : Nat) (le : d ≤ later) :
    check_1dd78c77459d_70 later := reached_later h le
example : ¬ check_1dd78c77459d_70 20100930 ∧ check_1dd78c77459d_70 20101001 := by
  unfold check_1dd78c77459d_70 reached
  decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第三十五条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfa9e110d150_35 := reached 20101001
theorem rule_dfa9e110d150_35 (d : Nat) (h : check_dfa9e110d150_35 d) (later : Nat) (le : d ≤ later) :
    check_dfa9e110d150_35 later := reached_later h le
example : ¬ check_dfa9e110d150_35 20100930 ∧ check_dfa9e110d150_35 20101001 := by
  unfold check_dfa9e110d150_35 reached
  decide

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_566e97c064b0_9 (published day : Nat) := reached published day
theorem rule_566e97c064b0_9 (published d later : Nat) (h : check_566e97c064b0_9 published d) (le : d ≤ later) :
    check_566e97c064b0_9 published later := reached_later h le
example : ¬ check_566e97c064b0_9 20240229 20240228 := by
  unfold check_566e97c064b0_9 reached
  decide
example : check_566e97c064b0_9 20240229 20240229 ∧ check_566e97c064b0_9 20240229 20240301 := by
  unfold check_566e97c064b0_9 reached
  decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十九条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e4ea36d8450_79 := reached 20100501
theorem rule_0e4ea36d8450_79 (d : Nat) (h : check_0e4ea36d8450_79 d) (later : Nat) (le : d ≤ later) :
    check_0e4ea36d8450_79 later := reached_later h le
example : ¬ check_0e4ea36d8450_79 20100430 ∧ check_0e4ea36d8450_79 20100501 := by
  unfold check_0e4ea36d8450_79 reached
  decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十五条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd97ca87bbe7_45 := reached 20140501
theorem rule_cd97ca87bbe7_45 (d : Nat) (h : check_cd97ca87bbe7_45 d) (later : Nat) (le : d ≤ later) :
    check_cd97ca87bbe7_45 later := reached_later h le
example : ¬ check_cd97ca87bbe7_45 20140430 ∧ check_cd97ca87bbe7_45 20140501 := by
  unfold check_cd97ca87bbe7_45 reached
  decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第三十一条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d47ff023e80b_31 := reached 20080801
theorem rule_d47ff023e80b_31 (d : Nat) (h : check_d47ff023e80b_31 d) (later : Nat) (le : d ≤ later) :
    check_d47ff023e80b_31 later := reached_later h le
example : ¬ check_d47ff023e80b_31 20080731 ∧ check_d47ff023e80b_31 20080801 := by
  unfold check_d47ff023e80b_31 reached
  decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六十四条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24bcf4fbd2f5_64 := reached 20160101
theorem rule_24bcf4fbd2f5_64 (d : Nat) (h : check_24bcf4fbd2f5_64 d) (later : Nat) (le : d ≤ later) :
    check_24bcf4fbd2f5_64 later := reached_later h le
example : ¬ check_24bcf4fbd2f5_64 20151231 ∧ check_24bcf4fbd2f5_64 20160101 := by
  unfold check_24bcf4fbd2f5_64 reached
  decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3dbf31db2e1d_44 (published day : Nat) := reached published day
theorem rule_3dbf31db2e1d_44 (published d later : Nat) (h : check_3dbf31db2e1d_44 published d) (le : d ≤ later) :
    check_3dbf31db2e1d_44 published later := reached_later h le
example : ¬ check_3dbf31db2e1d_44 20240229 20240228 := by
  unfold check_3dbf31db2e1d_44 reached
  decide
example : check_3dbf31db2e1d_44 20240229 20240229 ∧ check_3dbf31db2e1d_44 20240229 20240301 := by
  unfold check_3dbf31db2e1d_44 reached
  decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d6822fc71dd_48 := reached 20210501
theorem rule_0d6822fc71dd_48 (d : Nat) (h : check_0d6822fc71dd_48 d) (later : Nat) (le : d ≤ later) :
    check_0d6822fc71dd_48 later := reached_later h le
example : ¬ check_0d6822fc71dd_48 20210430 ∧ check_0d6822fc71dd_48 20210501 := by
  unfold check_0d6822fc71dd_48 reached
  decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第五十条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28b65dc24aef_50 := reached 20100801
theorem rule_28b65dc24aef_50 (d : Nat) (h : check_28b65dc24aef_50 d) (later : Nat) (le : d ≤ later) :
    check_28b65dc24aef_50 later := reached_later h le
example : ¬ check_28b65dc24aef_50 20100731 ∧ check_28b65dc24aef_50 20100801 := by
  unfold check_28b65dc24aef_50 reached
  decide

end LocalLaw.Supplement
