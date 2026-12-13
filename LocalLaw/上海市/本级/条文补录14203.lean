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

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第四十三条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_108575d75441_43 := reached 19960101
theorem rule_108575d75441_43 (d : Nat) (h : check_108575d75441_43 d) (later : Nat) (le : d ≤ later) :
    check_108575d75441_43 later := reached_later h le
example : ¬ check_108575d75441_43 19951231 ∧ check_108575d75441_43 19960101 := by
  unfold check_108575d75441_43 reached
  decide

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第四十四条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_016c7267f7f9_44 := reached 20141001
theorem rule_016c7267f7f9_44 (d : Nat) (h : check_016c7267f7f9_44 d) (later : Nat) (le : d ≤ later) :
    check_016c7267f7f9_44 later := reached_later h le
example : ¬ check_016c7267f7f9_44 20140930 ∧ check_016c7267f7f9_44 20141001 := by
  unfold check_016c7267f7f9_44 reached
  decide

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第十一条（节选）　本规定自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f837567d3ad_11 := reached 20060101
theorem rule_9f837567d3ad_11 (d : Nat) (h : check_9f837567d3ad_11 d) (later : Nat) (le : d ≤ later) :
    check_9f837567d3ad_11 later := reached_later h le
example : ¬ check_9f837567d3ad_11 20051231 ∧ check_9f837567d3ad_11 20060101 := by
  unfold check_9f837567d3ad_11 reached
  decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第七十四条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e522a675232f_74 := reached 20040301
theorem rule_e522a675232f_74 (d : Nat) (h : check_e522a675232f_74 d) (later : Nat) (le : d ≤ later) :
    check_e522a675232f_74 later := reached_later h le
example : ¬ check_e522a675232f_74 20040229 ∧ check_e522a675232f_74 20040301 := by
  unfold check_e522a675232f_74 reached
  decide

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十五条（节选）　本条例自2024年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_041a6a6c507b_55 := reached 20240605
theorem rule_041a6a6c507b_55 (d : Nat) (h : check_041a6a6c507b_55 d) (later : Nat) (le : d ≤ later) :
    check_041a6a6c507b_55 later := reached_later h le
example : ¬ check_041a6a6c507b_55 20240604 ∧ check_041a6a6c507b_55 20240605 := by
  unfold check_041a6a6c507b_55 reached
  decide

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第四十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef47906d77e0_40 := reached 20221001
theorem rule_ef47906d77e0_40 (d : Nat) (h : check_ef47906d77e0_40 d) (later : Nat) (le : d ≤ later) :
    check_ef47906d77e0_40 later := reached_later h le
example : ¬ check_ef47906d77e0_40 20220930 ∧ check_ef47906d77e0_40 20221001 := by
  unfold check_ef47906d77e0_40 reached
  decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十七条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c997d5bb5253_87 := reached 20220301
theorem rule_c997d5bb5253_87 (d : Nat) (h : check_c997d5bb5253_87 d) (later : Nat) (le : d ≤ later) :
    check_c997d5bb5253_87 later := reached_later h le
example : ¬ check_c997d5bb5253_87 20220228 ∧ check_c997d5bb5253_87 20220301 := by
  unfold check_c997d5bb5253_87 reached
  decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第三十四条（节选）　本办法自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9dfe2428413_34 := reached 20141001
theorem rule_c9dfe2428413_34 (d : Nat) (h : check_c9dfe2428413_34 d) (later : Nat) (le : d ≤ later) :
    check_c9dfe2428413_34 later := reached_later h le
example : ¬ check_c9dfe2428413_34 20140930 ∧ check_c9dfe2428413_34 20141001 := by
  unfold check_c9dfe2428413_34 reached
  decide

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文节选
第七条（节选）　本规定自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed2b0ea80db_7 := reached 20140801
theorem rule_eed2b0ea80db_7 (d : Nat) (h : check_eed2b0ea80db_7 d) (later : Nat) (le : d ≤ later) :
    check_eed2b0ea80db_7 later := reached_later h le
example : ¬ check_eed2b0ea80db_7 20140731 ∧ check_eed2b0ea80db_7 20140801 := by
  unfold check_eed2b0ea80db_7 reached
  decide

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四十四条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4b3f4024383_44 := reached 20191001
theorem rule_d4b3f4024383_44 (d : Nat) (h : check_d4b3f4024383_44 d) (later : Nat) (le : d ≤ later) :
    check_d4b3f4024383_44 later := reached_later h le
example : ¬ check_d4b3f4024383_44 20190930 ∧ check_d4b3f4024383_44 20191001 := by
  unfold check_d4b3f4024383_44 reached
  decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第三十六条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39929d89fc2b_36 := reached 19980101
theorem rule_39929d89fc2b_36 (d : Nat) (h : check_39929d89fc2b_36 d) (later : Nat) (le : d ≤ later) :
    check_39929d89fc2b_36 later := reached_later h le
example : ¬ check_39929d89fc2b_36 19971231 ∧ check_39929d89fc2b_36 19980101 := by
  unfold check_39929d89fc2b_36 reached
  decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第五十二条（节选）　本条例自1997年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_014077948906_52 := reached 19970301
theorem rule_014077948906_52 (d : Nat) (h : check_014077948906_52 d) (later : Nat) (le : d ≤ later) :
    check_014077948906_52 later := reached_later h le
example : ¬ check_014077948906_52 19970228 ∧ check_014077948906_52 19970301 := by
  unfold check_014077948906_52 reached
  decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第三十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23c078f79e1b_36 := reached 20080101
theorem rule_23c078f79e1b_36 (d : Nat) (h : check_23c078f79e1b_36 d) (later : Nat) (le : d ≤ later) :
    check_23c078f79e1b_36 later := reached_later h le
example : ¬ check_23c078f79e1b_36 20071231 ∧ check_23c078f79e1b_36 20080101 := by
  unfold check_23c078f79e1b_36 reached
  decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十八条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a263785f8cf4_58 := reached 20111201
theorem rule_a263785f8cf4_58 (d : Nat) (h : check_a263785f8cf4_58 d) (later : Nat) (le : d ≤ later) :
    check_a263785f8cf4_58 later := reached_later h le
example : ¬ check_a263785f8cf4_58 20111130 ∧ check_a263785f8cf4_58 20111201 := by
  unfold check_a263785f8cf4_58 reached
  decide

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十八条（节选）　本条例自2025年10月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c452535b2b0c_88 := reached 20251020
theorem rule_c452535b2b0c_88 (d : Nat) (h : check_c452535b2b0c_88 d) (later : Nat) (le : d ≤ later) :
    check_c452535b2b0c_88 later := reached_later h le
example : ¬ check_c452535b2b0c_88 20251019 ∧ check_c452535b2b0c_88 20251020 := by
  unfold check_c452535b2b0c_88 reached
  decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十八条（节选）　本条例自1999年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aca421d320bd_48 := reached 19990801
theorem rule_aca421d320bd_48 (d : Nat) (h : check_aca421d320bd_48 d) (later : Nat) (le : d ≤ later) :
    check_aca421d320bd_48 later := reached_later h le
example : ¬ check_aca421d320bd_48 19990731 ∧ check_aca421d320bd_48 19990801 := by
  unfold check_aca421d320bd_48 reached
  decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第四十一条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d1bc764b829_41 := reached 20241101
theorem rule_3d1bc764b829_41 (d : Nat) (h : check_3d1bc764b829_41 d) (later : Nat) (le : d ≤ later) :
    check_3d1bc764b829_41 later := reached_later h le
example : ¬ check_3d1bc764b829_41 20241031 ∧ check_3d1bc764b829_41 20241101 := by
  unfold check_3d1bc764b829_41 reached
  decide

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第四十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2f81e80b2e6_40 := reached 20211001
theorem rule_c2f81e80b2e6_40 (d : Nat) (h : check_c2f81e80b2e6_40 d) (later : Nat) (le : d ≤ later) :
    check_c2f81e80b2e6_40 later := reached_later h le
example : ¬ check_c2f81e80b2e6_40 20210930 ∧ check_c2f81e80b2e6_40 20211001 := by
  unfold check_c2f81e80b2e6_40 reached
  decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第三十三条（节选）　本规定自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd9a52212196_33 := reached 20180101
theorem rule_fd9a52212196_33 (d : Nat) (h : check_fd9a52212196_33 d) (later : Nat) (le : d ≤ later) :
    check_fd9a52212196_33 later := reached_later h le
example : ¬ check_fd9a52212196_33 20171231 ∧ check_fd9a52212196_33 20180101 := by
  unfold check_fd9a52212196_33 reached
  decide

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第五十一条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e8be50d9280_51 := reached 19980101
theorem rule_8e8be50d9280_51 (d : Nat) (h : check_8e8be50d9280_51 d) (later : Nat) (le : d ≤ later) :
    check_8e8be50d9280_51 later := reached_later h le
example : ¬ check_8e8be50d9280_51 19971231 ∧ check_8e8be50d9280_51 19980101 := by
  unfold check_8e8be50d9280_51 reached
  decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第五十条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b15b03ef2e8b_50 := reached 19980301
theorem rule_b15b03ef2e8b_50 (d : Nat) (h : check_b15b03ef2e8b_50 d) (later : Nat) (le : d ≤ later) :
    check_b15b03ef2e8b_50 later := reached_later h le
example : ¬ check_b15b03ef2e8b_50 19980228 ∧ check_b15b03ef2e8b_50 19980301 := by
  unfold check_b15b03ef2e8b_50 reached
  decide

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第二十五条（节选）　本规定自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d46e120560d_25 := reached 20251201
theorem rule_3d46e120560d_25 (d : Nat) (h : check_3d46e120560d_25 d) (later : Nat) (le : d ≤ later) :
    check_3d46e120560d_25 later := reached_later h le
example : ¬ check_3d46e120560d_25 20251130 ∧ check_3d46e120560d_25 20251201 := by
  unfold check_3d46e120560d_25 reached
  decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四十四条（节选）　本条例自1996年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8babb139263a_44 := reached 19960401
theorem rule_8babb139263a_44 (d : Nat) (h : check_8babb139263a_44 d) (later : Nat) (le : d ≤ later) :
    check_8babb139263a_44 later := reached_later h le
example : ¬ check_8babb139263a_44 19960331 ∧ check_8babb139263a_44 19960401 := by
  unfold check_8babb139263a_44 reached
  decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第三十条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75d74e810280_30 := reached 20010101
theorem rule_75d74e810280_30 (d : Nat) (h : check_75d74e810280_30 d) (later : Nat) (le : d ≤ later) :
    check_75d74e810280_30 later := reached_later h le
example : ¬ check_75d74e810280_30 20001231 ∧ check_75d74e810280_30 20010101 := by
  unfold check_75d74e810280_30 reached
  decide

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第二十二条（节选）　本条例自1990年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_572b20767c6d_22 := reached 19900501
theorem rule_572b20767c6d_22 (d : Nat) (h : check_572b20767c6d_22 d) (later : Nat) (le : d ≤ later) :
    check_572b20767c6d_22 later := reached_later h le
example : ¬ check_572b20767c6d_22 19900430 ∧ check_572b20767c6d_22 19900501 := by
  unfold check_572b20767c6d_22 reached
  decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第六十二条（节选）　本条例自2026年2月25日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_177d5a71248a_62 := reached 20260225
theorem rule_177d5a71248a_62 (d : Nat) (h : check_177d5a71248a_62 d) (later : Nat) (le : d ≤ later) :
    check_177d5a71248a_62 later := reached_later h le
example : ¬ check_177d5a71248a_62 20260224 ∧ check_177d5a71248a_62 20260225 := by
  unfold check_177d5a71248a_62 reached
  decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第四十一条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_467b73f31d73_41 := reached 19981001
theorem rule_467b73f31d73_41 (d : Nat) (h : check_467b73f31d73_41 d) (later : Nat) (le : d ≤ later) :
    check_467b73f31d73_41 later := reached_later h le
example : ¬ check_467b73f31d73_41 19980930 ∧ check_467b73f31d73_41 19981001 := by
  unfold check_467b73f31d73_41 reached
  decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第一百零一条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5065a928fc91_101 := reached 20161001
theorem rule_5065a928fc91_101 (d : Nat) (h : check_5065a928fc91_101 d) (later : Nat) (le : d ≤ later) :
    check_5065a928fc91_101 later := reached_later h le
example : ¬ check_5065a928fc91_101 20160930 ∧ check_5065a928fc91_101 20161001 := by
  unfold check_5065a928fc91_101 reached
  decide

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e20ebd3c05f8_46 := reached 20210301
theorem rule_e20ebd3c05f8_46 (d : Nat) (h : check_e20ebd3c05f8_46 d) (later : Nat) (le : d ≤ later) :
    check_e20ebd3c05f8_46 later := reached_later h le
example : ¬ check_e20ebd3c05f8_46 20210228 ∧ check_e20ebd3c05f8_46 20210301 := by
  unfold check_e20ebd3c05f8_46 reached
  decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第五十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f63336d1b683_56 := reached 20190501
theorem rule_f63336d1b683_56 (d : Nat) (h : check_f63336d1b683_56 d) (later : Nat) (le : d ≤ later) :
    check_f63336d1b683_56 later := reached_later h le
example : ¬ check_f63336d1b683_56 20190430 ∧ check_f63336d1b683_56 20190501 := by
  unfold check_f63336d1b683_56 reached
  decide

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第三十三条（节选）　本规定自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4634fbdddd88_33 := reached 20130401
theorem rule_4634fbdddd88_33 (d : Nat) (h : check_4634fbdddd88_33 d) (later : Nat) (le : d ≤ later) :
    check_4634fbdddd88_33 later := reached_later h le
example : ¬ check_4634fbdddd88_33 20130331 ∧ check_4634fbdddd88_33 20130401 := by
  unfold check_4634fbdddd88_33 reached
  decide

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第四十三条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0001d21d3106_43 := reached 20220301
theorem rule_0001d21d3106_43 (d : Nat) (h : check_0001d21d3106_43 d) (later : Nat) (le : d ≤ later) :
    check_0001d21d3106_43 later := reached_later h le
example : ¬ check_0001d21d3106_43 20220228 ∧ check_0001d21d3106_43 20220301 := by
  unfold check_0001d21d3106_43 reached
  decide

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十七条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4b09f2502ad_47 := reached 20240601
theorem rule_c4b09f2502ad_47 (d : Nat) (h : check_c4b09f2502ad_47 d) (later : Nat) (le : d ≤ later) :
    check_c4b09f2502ad_47 later := reached_later h le
example : ¬ check_c4b09f2502ad_47 20240531 ∧ check_c4b09f2502ad_47 20240601 := by
  unfold check_c4b09f2502ad_47 reached
  decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六十五条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_184b7bdb6999_65 := reached 20250901
theorem rule_184b7bdb6999_65 (d : Nat) (h : check_184b7bdb6999_65 d) (later : Nat) (le : d ≤ later) :
    check_184b7bdb6999_65 later := reached_later h le
example : ¬ check_184b7bdb6999_65 20250831 ∧ check_184b7bdb6999_65 20250901 := by
  unfold check_184b7bdb6999_65 reached
  decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第七十三条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa1fa3a5574d_73 := reached 20150301
theorem rule_fa1fa3a5574d_73 (d : Nat) (h : check_fa1fa3a5574d_73 d) (later : Nat) (le : d ≤ later) :
    check_fa1fa3a5574d_73 later := reached_later h le
example : ¬ check_fa1fa3a5574d_73 20150228 ∧ check_fa1fa3a5574d_73 20150301 := by
  unfold check_fa1fa3a5574d_73 reached
  decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第四十二条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed8919f13dc8_42 := reached 20220701
theorem rule_ed8919f13dc8_42 (d : Nat) (h : check_ed8919f13dc8_42 d) (later : Nat) (le : d ≤ later) :
    check_ed8919f13dc8_42 later := reached_later h le
example : ¬ check_ed8919f13dc8_42 20220630 ∧ check_ed8919f13dc8_42 20220701 := by
  unfold check_ed8919f13dc8_42 reached
  decide

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十八条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d9c19d30985_28 := reached 20110501
theorem rule_8d9c19d30985_28 (d : Nat) (h : check_8d9c19d30985_28 d) (later : Nat) (le : d ≤ later) :
    check_8d9c19d30985_28 later := reached_later h le
example : ¬ check_8d9c19d30985_28 20110430 ∧ check_8d9c19d30985_28 20110501 := by
  unfold check_8d9c19d30985_28 reached
  decide

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第三十条（节选）　本条例自1989年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e9c7fa3b794_30 := reached 19890101
theorem rule_7e9c7fa3b794_30 (d : Nat) (h : check_7e9c7fa3b794_30 d) (later : Nat) (le : d ≤ later) :
    check_7e9c7fa3b794_30 later := reached_later h le
example : ¬ check_7e9c7fa3b794_30 19881231 ∧ check_7e9c7fa3b794_30 19890101 := by
  unfold check_7e9c7fa3b794_30 reached
  decide

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第四十三条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09241ef1afe9_43 := reached 20161201
theorem rule_09241ef1afe9_43 (d : Nat) (h : check_09241ef1afe9_43 d) (later : Nat) (le : d ≤ later) :
    check_09241ef1afe9_43 later := reached_later h le
example : ¬ check_09241ef1afe9_43 20161130 ∧ check_09241ef1afe9_43 20161201 := by
  unfold check_09241ef1afe9_43 reached
  decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第五十条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56ed3d6c96c9_50 := reached 20070501
theorem rule_56ed3d6c96c9_50 (d : Nat) (h : check_56ed3d6c96c9_50 d) (later : Nat) (le : d ≤ later) :
    check_56ed3d6c96c9_50 later := reached_later h le
example : ¬ check_56ed3d6c96c9_50 20070430 ∧ check_56ed3d6c96c9_50 20070501 := by
  unfold check_56ed3d6c96c9_50 reached
  decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第四十六条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83b95ecc25f1_46 := reached 20250101
theorem rule_83b95ecc25f1_46 (d : Nat) (h : check_83b95ecc25f1_46 d) (later : Nat) (le : d ≤ later) :
    check_83b95ecc25f1_46 later := reached_later h le
example : ¬ check_83b95ecc25f1_46 20241231 ∧ check_83b95ecc25f1_46 20250101 := by
  unfold check_83b95ecc25f1_46 reached
  decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第七十一条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2b9ecad8a81_71 := reached 20190301
theorem rule_e2b9ecad8a81_71 (d : Nat) (h : check_e2b9ecad8a81_71 d) (later : Nat) (le : d ≤ later) :
    check_e2b9ecad8a81_71 later := reached_later h le
example : ¬ check_e2b9ecad8a81_71 20190228 ∧ check_e2b9ecad8a81_71 20190301 := by
  unfold check_e2b9ecad8a81_71 reached
  decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第四十四条（节选）　本条例自1996年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e65e32e17f3_44 := reached 19960501
theorem rule_7e65e32e17f3_44 (d : Nat) (h : check_7e65e32e17f3_44 d) (later : Nat) (le : d ≤ later) :
    check_7e65e32e17f3_44 later := reached_later h le
example : ¬ check_7e65e32e17f3_44 19960430 ∧ check_7e65e32e17f3_44 19960501 := by
  unfold check_7e65e32e17f3_44 reached
  decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第五十一条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e3e8cbd58a1_51 := reached 20110501
theorem rule_2e3e8cbd58a1_51 (d : Nat) (h : check_2e3e8cbd58a1_51 d) (later : Nat) (le : d ≤ later) :
    check_2e3e8cbd58a1_51 later := reached_later h le
example : ¬ check_2e3e8cbd58a1_51 20110430 ∧ check_2e3e8cbd58a1_51 20110501 := by
  unfold check_2e3e8cbd58a1_51 reached
  decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第四十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b2b686147cd_42 := reached 20200101
theorem rule_3b2b686147cd_42 (d : Nat) (h : check_3b2b686147cd_42 d) (later : Nat) (le : d ≤ later) :
    check_3b2b686147cd_42 later := reached_later h le
example : ¬ check_3b2b686147cd_42 20191231 ∧ check_3b2b686147cd_42 20200101 := by
  unfold check_3b2b686147cd_42 reached
  decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七十七条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ed908e1adff_77 := reached 20090701
theorem rule_0ed908e1adff_77 (d : Nat) (h : check_0ed908e1adff_77 d) (later : Nat) (le : d ≤ later) :
    check_0ed908e1adff_77 later := reached_later h le
example : ¬ check_0ed908e1adff_77 20090630 ∧ check_0ed908e1adff_77 20090701 := by
  unfold check_0ed908e1adff_77 reached
  decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十九条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3795c534d58a_49 := reached 20260201
theorem rule_3795c534d58a_49 (d : Nat) (h : check_3795c534d58a_49 d) (later : Nat) (le : d ≤ later) :
    check_3795c534d58a_49 later := reached_later h le
example : ¬ check_3795c534d58a_49 20260131 ∧ check_3795c534d58a_49 20260201 := by
  unfold check_3795c534d58a_49 reached
  decide

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十七条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc3d8a37042e_27 := reached 20161101
theorem rule_bc3d8a37042e_27 (d : Nat) (h : check_bc3d8a37042e_27 d) (later : Nat) (le : d ≤ later) :
    check_bc3d8a37042e_27 later := reached_later h le
example : ¬ check_bc3d8a37042e_27 20161031 ∧ check_bc3d8a37042e_27 20161101 := by
  unfold check_bc3d8a37042e_27 reached
  decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第四十一条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65e3201e740e_41 := reached 20010101
theorem rule_65e3201e740e_41 (d : Nat) (h : check_65e3201e740e_41 d) (later : Nat) (le : d ≤ later) :
    check_65e3201e740e_41 later := reached_later h le
example : ¬ check_65e3201e740e_41 20001231 ∧ check_65e3201e740e_41 20010101 := by
  unfold check_65e3201e740e_41 reached
  decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0188ff8101d_56 := reached 20140101
theorem rule_a0188ff8101d_56 (d : Nat) (h : check_a0188ff8101d_56 d) (later : Nat) (le : d ≤ later) :
    check_a0188ff8101d_56 later := reached_later h le
example : ¬ check_a0188ff8101d_56 20131231 ∧ check_a0188ff8101d_56 20140101 := by
  unfold check_a0188ff8101d_56 reached
  decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第八十二条（节选）　本条例自2017年3月25日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6554fedcb342_82 := reached 20170325
theorem rule_6554fedcb342_82 (d : Nat) (h : check_6554fedcb342_82 d) (later : Nat) (le : d ≤ later) :
    check_6554fedcb342_82 later := reached_later h le
example : ¬ check_6554fedcb342_82 20170324 ∧ check_6554fedcb342_82 20170325 := by
  unfold check_6554fedcb342_82 reached
  decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十九条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2306ce51d710_39 := reached 20060101
theorem rule_2306ce51d710_39 (d : Nat) (h : check_2306ce51d710_39 d) (later : Nat) (le : d ≤ later) :
    check_2306ce51d710_39 later := reached_later h le
example : ¬ check_2306ce51d710_39 20051231 ∧ check_2306ce51d710_39 20060101 := by
  unfold check_2306ce51d710_39 reached
  decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十八条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab8a3b0368e8_28 := reached 20010301
theorem rule_ab8a3b0368e8_28 (d : Nat) (h : check_ab8a3b0368e8_28 d) (later : Nat) (le : d ≤ later) :
    check_ab8a3b0368e8_28 later := reached_later h le
example : ¬ check_ab8a3b0368e8_28 20010228 ∧ check_ab8a3b0368e8_28 20010301 := by
  unfold check_ab8a3b0368e8_28 reached
  decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五十八条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80cb2a349fed_58 := reached 20030901
theorem rule_80cb2a349fed_58 (d : Nat) (h : check_80cb2a349fed_58 d) (later : Nat) (le : d ≤ later) :
    check_80cb2a349fed_58 later := reached_later h le
example : ¬ check_80cb2a349fed_58 20030831 ∧ check_80cb2a349fed_58 20030901 := by
  unfold check_80cb2a349fed_58 reached
  decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第四十二条（节选）　本条例自2008年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a6e6038a7bd_42 := reached 20080101
theorem rule_1a6e6038a7bd_42 (d : Nat) (h : check_1a6e6038a7bd_42 d) (later : Nat) (le : d ≤ later) :
    check_1a6e6038a7bd_42 later := reached_later h le
example : ¬ check_1a6e6038a7bd_42 20071231 ∧ check_1a6e6038a7bd_42 20080101 := by
  unfold check_1a6e6038a7bd_42 reached
  decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第五十条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ce655c35f24_50 := reached 20210501
theorem rule_6ce655c35f24_50 (d : Nat) (h : check_6ce655c35f24_50 d) (later : Nat) (le : d ≤ later) :
    check_6ce655c35f24_50 later := reached_later h le
example : ¬ check_6ce655c35f24_50 20210430 ∧ check_6ce655c35f24_50 20210501 := by
  unfold check_6ce655c35f24_50 reached
  decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十七条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_866ab8169fa6_47 := reached 20160501
theorem rule_866ab8169fa6_47 (d : Nat) (h : check_866ab8169fa6_47 d) (later : Nat) (le : d ≤ later) :
    check_866ab8169fa6_47 later := reached_later h le
example : ¬ check_866ab8169fa6_47 20160430 ∧ check_866ab8169fa6_47 20160501 := by
  unfold check_866ab8169fa6_47 reached
  decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第四十条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b77d9107148_40 := reached 19971001
theorem rule_1b77d9107148_40 (d : Nat) (h : check_1b77d9107148_40 d) (later : Nat) (le : d ≤ later) :
    check_1b77d9107148_40 later := reached_later h le
example : ¬ check_1b77d9107148_40 19970930 ∧ check_1b77d9107148_40 19971001 := by
  unfold check_1b77d9107148_40 reached
  decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十五条（节选）　本条例自2021年9月28日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b22b1f1488f_65 := reached 20210928
theorem rule_9b22b1f1488f_65 (d : Nat) (h : check_9b22b1f1488f_65 d) (later : Nat) (le : d ≤ later) :
    check_9b22b1f1488f_65 later := reached_later h le
example : ¬ check_9b22b1f1488f_65 20210927 ∧ check_9b22b1f1488f_65 20210928 := by
  unfold check_9b22b1f1488f_65 reached
  decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第六十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_861079669184_60 := reached 20220301
theorem rule_861079669184_60 (d : Nat) (h : check_861079669184_60 d) (later : Nat) (le : d ≤ later) :
    check_861079669184_60 later := reached_later h le
example : ¬ check_861079669184_60 20220228 ∧ check_861079669184_60 20220301 := by
  unfold check_861079669184_60 reached
  decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百一十五条（节选）　本条例自2017年3月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aabc3adf7d85_115 := reached 20170320
theorem rule_aabc3adf7d85_115 (d : Nat) (h : check_aabc3adf7d85_115 d) (later : Nat) (le : d ≤ later) :
    check_aabc3adf7d85_115 later := reached_later h le
example : ¬ check_aabc3adf7d85_115 20170319 ∧ check_aabc3adf7d85_115 20170320 := by
  unfold check_aabc3adf7d85_115 reached
  decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第三十四条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cffcf441d6c_34 := reached 20100301
theorem rule_7cffcf441d6c_34 (d : Nat) (h : check_7cffcf441d6c_34 d) (later : Nat) (le : d ≤ later) :
    check_7cffcf441d6c_34 later := reached_later h le
example : ¬ check_7cffcf441d6c_34 20100228 ∧ check_7cffcf441d6c_34 20100301 := by
  unfold check_7cffcf441d6c_34 reached
  decide

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第五十二条（节选）　本条例自2018年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5afeaa5b644d_52 := reached 20180315
theorem rule_5afeaa5b644d_52 (d : Nat) (h : check_5afeaa5b644d_52 d) (later : Nat) (le : d ≤ later) :
    check_5afeaa5b644d_52 later := reached_later h le
example : ¬ check_5afeaa5b644d_52 20180314 ∧ check_5afeaa5b644d_52 20180315 := by
  unfold check_5afeaa5b644d_52 reached
  decide

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十七条（节选）　本规定自2000年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7d5c65f8696_27 := reached 20000301
theorem rule_c7d5c65f8696_27 (d : Nat) (h : check_c7d5c65f8696_27 d) (later : Nat) (le : d ≤ later) :
    check_c7d5c65f8696_27 later := reached_later h le
example : ¬ check_c7d5c65f8696_27 20000229 ∧ check_c7d5c65f8696_27 20000301 := by
  unfold check_c7d5c65f8696_27 reached
  decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第四十二条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3a39d0f87f2_42 := reached 20060301
theorem rule_f3a39d0f87f2_42 (d : Nat) (h : check_f3a39d0f87f2_42 d) (later : Nat) (le : d ≤ later) :
    check_f3a39d0f87f2_42 later := reached_later h le
example : ¬ check_f3a39d0f87f2_42 20060228 ∧ check_f3a39d0f87f2_42 20060301 := by
  unfold check_f3a39d0f87f2_42 reached
  decide

end LocalLaw.Supplement
