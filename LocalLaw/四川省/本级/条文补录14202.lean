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

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第四十三条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed328498255_43 := reached 20151001
theorem rule_eed328498255_43 (d : Nat) (h : check_eed328498255_43 d) (later : Nat) (le : d ≤ later) :
    check_eed328498255_43 later := reached_later h le
example : ¬ check_eed328498255_43 20150930 ∧ check_eed328498255_43 20151001 := by
  unfold check_eed328498255_43 reached
  decide

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第七十二条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c156a77d699_72 := reached 20231201
theorem rule_1c156a77d699_72 (d : Nat) (h : check_1c156a77d699_72 d) (later : Nat) (le : d ≤ later) :
    check_1c156a77d699_72 later := reached_later h le
example : ¬ check_1c156a77d699_72 20231130 ∧ check_1c156a77d699_72 20231201 := by
  unfold check_1c156a77d699_72 reached
  decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七十四条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ba3cd5029e6_74 := reached 20071001
theorem rule_4ba3cd5029e6_74 (d : Nat) (h : check_4ba3cd5029e6_74 d) (later : Nat) (le : d ≤ later) :
    check_4ba3cd5029e6_74 later := reached_later h le
example : ¬ check_4ba3cd5029e6_74 20070930 ∧ check_4ba3cd5029e6_74 20071001 := by
  unfold check_4ba3cd5029e6_74 reached
  decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十五条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_728a3ac85c09_25 := reached 20261101
theorem rule_728a3ac85c09_25 (d : Nat) (h : check_728a3ac85c09_25 d) (later : Nat) (le : d ≤ later) :
    check_728a3ac85c09_25 later := reached_later h le
example : ¬ check_728a3ac85c09_25 20261031 ∧ check_728a3ac85c09_25 20261101 := by
  unfold check_728a3ac85c09_25 reached
  decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第四十五条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23adc7135764_45 := reached 20090801
theorem rule_23adc7135764_45 (d : Nat) (h : check_23adc7135764_45 d) (later : Nat) (le : d ≤ later) :
    check_23adc7135764_45 later := reached_later h le
example : ¬ check_23adc7135764_45 20090731 ∧ check_23adc7135764_45 20090801 := by
  unfold check_23adc7135764_45 reached
  decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第三十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_138321ee86d2_35 := reached 20080101
theorem rule_138321ee86d2_35 (d : Nat) (h : check_138321ee86d2_35 d) (later : Nat) (le : d ≤ later) :
    check_138321ee86d2_35 later := reached_later h le
example : ¬ check_138321ee86d2_35 20071231 ∧ check_138321ee86d2_35 20080101 := by
  unfold check_138321ee86d2_35 reached
  decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第五十六条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d0f2a230e2c_56 := reached 20141001
theorem rule_3d0f2a230e2c_56 (d : Nat) (h : check_3d0f2a230e2c_56 d) (later : Nat) (le : d ≤ later) :
    check_3d0f2a230e2c_56 later := reached_later h le
example : ¬ check_3d0f2a230e2c_56 20140930 ∧ check_3d0f2a230e2c_56 20141001 := by
  unfold check_3d0f2a230e2c_56 reached
  decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十八条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f49f4e0d995_48 := reached 19980101
theorem rule_0f49f4e0d995_48 (d : Nat) (h : check_0f49f4e0d995_48 d) (later : Nat) (le : d ≤ later) :
    check_0f49f4e0d995_48 later := reached_later h le
example : ¬ check_0f49f4e0d995_48 19971231 ∧ check_0f49f4e0d995_48 19980101 := by
  unfold check_0f49f4e0d995_48 reached
  decide

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第四十一条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25cf2ed37aa3_41 := reached 20121101
theorem rule_25cf2ed37aa3_41 (d : Nat) (h : check_25cf2ed37aa3_41 d) (later : Nat) (le : d ≤ later) :
    check_25cf2ed37aa3_41 later := reached_later h le
example : ¬ check_25cf2ed37aa3_41 20121031 ∧ check_25cf2ed37aa3_41 20121101 := by
  unfold check_25cf2ed37aa3_41 reached
  decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第五十二条（节选）　本条例自2022年5月8日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1228c84fcc44_52 := reached 20220508
theorem rule_1228c84fcc44_52 (d : Nat) (h : check_1228c84fcc44_52 d) (later : Nat) (le : d ≤ later) :
    check_1228c84fcc44_52 later := reached_later h le
example : ¬ check_1228c84fcc44_52 20220507 ∧ check_1228c84fcc44_52 20220508 := by
  unfold check_1228c84fcc44_52 reached
  decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十五条（节选）　本条例自2011年5月27日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_931a7814ace7_45 := reached 20110527
theorem rule_931a7814ace7_45 (d : Nat) (h : check_931a7814ace7_45 d) (later : Nat) (le : d ≤ later) :
    check_931a7814ace7_45 later := reached_later h le
example : ¬ check_931a7814ace7_45 20110526 ∧ check_931a7814ace7_45 20110527 := by
  unfold check_931a7814ace7_45 reached
  decide

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六十六条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a406e4094cf_66 := reached 20181001
theorem rule_8a406e4094cf_66 (d : Nat) (h : check_8a406e4094cf_66 d) (later : Nat) (le : d ≤ later) :
    check_8a406e4094cf_66 later := reached_later h le
example : ¬ check_8a406e4094cf_66 20180930 ∧ check_8a406e4094cf_66 20181001 := by
  unfold check_8a406e4094cf_66 reached
  decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四十九条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9444439b58a_49 := reached 20210801
theorem rule_e9444439b58a_49 (d : Nat) (h : check_e9444439b58a_49 d) (later : Nat) (le : d ≤ later) :
    check_e9444439b58a_49 later := reached_later h le
example : ¬ check_e9444439b58a_49 20210731 ∧ check_e9444439b58a_49 20210801 := by
  unfold check_e9444439b58a_49 reached
  decide

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第七十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3198c03cb11b_74 := reached 20240501
theorem rule_3198c03cb11b_74 (d : Nat) (h : check_3198c03cb11b_74 d) (later : Nat) (le : d ≤ later) :
    check_3198c03cb11b_74 later := reached_later h le
example : ¬ check_3198c03cb11b_74 20240430 ∧ check_3198c03cb11b_74 20240501 := by
  unfold check_3198c03cb11b_74 reached
  decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第三十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74559b725473_30 := reached 20090101
theorem rule_74559b725473_30 (d : Nat) (h : check_74559b725473_30 d) (later : Nat) (le : d ≤ later) :
    check_74559b725473_30 later := reached_later h le
example : ¬ check_74559b725473_30 20081231 ∧ check_74559b725473_30 20090101 := by
  unfold check_74559b725473_30 reached
  decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十七条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b90efb018fd0_37 := reached 20000101
theorem rule_b90efb018fd0_37 (d : Nat) (h : check_b90efb018fd0_37 d) (later : Nat) (le : d ≤ later) :
    check_b90efb018fd0_37 later := reached_later h le
example : ¬ check_b90efb018fd0_37 19991231 ∧ check_b90efb018fd0_37 20000101 := by
  unfold check_b90efb018fd0_37 reached
  decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第四十一条（节选）　本条例自1996年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d25c6b33b03c_41 := reached 19960301
theorem rule_d25c6b33b03c_41 (d : Nat) (h : check_d25c6b33b03c_41 d) (later : Nat) (le : d ≤ later) :
    check_d25c6b33b03c_41 later := reached_later h le
example : ¬ check_d25c6b33b03c_41 19960229 ∧ check_d25c6b33b03c_41 19960301 := by
  unfold check_d25c6b33b03c_41 reached
  decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第四十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cb93e0d50bb_40 := reached 19980101
theorem rule_1cb93e0d50bb_40 (d : Nat) (h : check_1cb93e0d50bb_40 d) (later : Nat) (le : d ≤ later) :
    check_1cb93e0d50bb_40 later := reached_later h le
example : ¬ check_1cb93e0d50bb_40 19971231 ∧ check_1cb93e0d50bb_40 19980101 := by
  unfold check_1cb93e0d50bb_40 reached
  decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第三十五条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1efee7485f97_35 := reached 20120501
theorem rule_1efee7485f97_35 (d : Nat) (h : check_1efee7485f97_35 d) (later : Nat) (le : d ≤ later) :
    check_1efee7485f97_35 later := reached_later h le
example : ¬ check_1efee7485f97_35 20120430 ∧ check_1efee7485f97_35 20120501 := by
  unfold check_1efee7485f97_35 reached
  decide

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第四十六条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c52b15759124_46 := reached 20210501
theorem rule_c52b15759124_46 (d : Nat) (h : check_c52b15759124_46 d) (later : Nat) (le : d ≤ later) :
    check_c52b15759124_46 later := reached_later h le
example : ¬ check_c52b15759124_46 20210430 ∧ check_c52b15759124_46 20210501 := by
  unfold check_c52b15759124_46 reached
  decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第七十三条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f328f43bb027_73 := reached 20210701
theorem rule_f328f43bb027_73 (d : Nat) (h : check_f328f43bb027_73 d) (later : Nat) (le : d ≤ later) :
    check_f328f43bb027_73 later := reached_later h le
example : ¬ check_f328f43bb027_73 20210630 ∧ check_f328f43bb027_73 20210701 := by
  unfold check_f328f43bb027_73 reached
  decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第五十八条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a693e8884dc3_58 := reached 20160601
theorem rule_a693e8884dc3_58 (d : Nat) (h : check_a693e8884dc3_58 d) (later : Nat) (le : d ≤ later) :
    check_a693e8884dc3_58 later := reached_later h le
example : ¬ check_a693e8884dc3_58 20160531 ∧ check_a693e8884dc3_58 20160601 := by
  unfold check_a693e8884dc3_58 reached
  decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第七十二条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64d4165d6897_72 := reached 20141101
theorem rule_64d4165d6897_72 (d : Nat) (h : check_64d4165d6897_72 d) (later : Nat) (le : d ≤ later) :
    check_64d4165d6897_72 later := reached_later h le
example : ¬ check_64d4165d6897_72 20141031 ∧ check_64d4165d6897_72 20141101 := by
  unfold check_64d4165d6897_72 reached
  decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第五十二条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_128215ca4c03_52 := reached 20101001
theorem rule_128215ca4c03_52 (d : Nat) (h : check_128215ca4c03_52 d) (later : Nat) (le : d ≤ later) :
    check_128215ca4c03_52 later := reached_later h le
example : ¬ check_128215ca4c03_52 20100930 ∧ check_128215ca4c03_52 20101001 := by
  unfold check_128215ca4c03_52 reached
  decide

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cd03b01ac95_48 := reached 20200101
theorem rule_5cd03b01ac95_48 (d : Nat) (h : check_5cd03b01ac95_48 d) (later : Nat) (le : d ≤ later) :
    check_5cd03b01ac95_48 later := reached_later h le
example : ¬ check_5cd03b01ac95_48 20191231 ∧ check_5cd03b01ac95_48 20200101 := by
  unfold check_5cd03b01ac95_48 reached
  decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第二十四条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8672e15a2269_24 := reached 20150301
theorem rule_8672e15a2269_24 (d : Nat) (h : check_8672e15a2269_24 d) (later : Nat) (le : d ≤ later) :
    check_8672e15a2269_24 later := reached_later h le
example : ¬ check_8672e15a2269_24 20150228 ∧ check_8672e15a2269_24 20150301 := by
  unfold check_8672e15a2269_24 reached
  decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第五十六条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48c372b2187b_56 := reached 20220501
theorem rule_48c372b2187b_56 (d : Nat) (h : check_48c372b2187b_56 d) (later : Nat) (le : d ≤ later) :
    check_48c372b2187b_56 later := reached_later h le
example : ¬ check_48c372b2187b_56 20220430 ∧ check_48c372b2187b_56 20220501 := by
  unfold check_48c372b2187b_56 reached
  decide

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十六条（节选）　本条例自1989年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a3dcbde77b3_36 := reached 19890601
theorem rule_7a3dcbde77b3_36 (d : Nat) (h : check_7a3dcbde77b3_36 d) (later : Nat) (le : d ≤ later) :
    check_7a3dcbde77b3_36 later := reached_later h le
example : ¬ check_7a3dcbde77b3_36 19890531 ∧ check_7a3dcbde77b3_36 19890601 := by
  unfold check_7a3dcbde77b3_36 reached
  decide

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56826fc4c561_18 (published day : Nat) := reached published day
theorem rule_56826fc4c561_18 (published d later : Nat) (h : check_56826fc4c561_18 published d) (le : d ≤ later) :
    check_56826fc4c561_18 published later := reached_later h le
example : ¬ check_56826fc4c561_18 20240229 20240228 := by
  unfold check_56826fc4c561_18 reached
  decide
example : check_56826fc4c561_18 20240229 20240229 ∧ check_56826fc4c561_18 20240229 20240301 := by
  unfold check_56826fc4c561_18 reached
  decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第七十条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6dde9287e30_70 := reached 20121001
theorem rule_e6dde9287e30_70 (d : Nat) (h : check_e6dde9287e30_70 d) (later : Nat) (le : d ≤ later) :
    check_e6dde9287e30_70 later := reached_later h le
example : ¬ check_e6dde9287e30_70 20120930 ∧ check_e6dde9287e30_70 20121001 := by
  unfold check_e6dde9287e30_70 reached
  decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四十四条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88b13df21348_44 := reached 20000701
theorem rule_88b13df21348_44 (d : Nat) (h : check_88b13df21348_44 d) (later : Nat) (le : d ≤ later) :
    check_88b13df21348_44 later := reached_later h le
example : ¬ check_88b13df21348_44 20000630 ∧ check_88b13df21348_44 20000701 := by
  unfold check_88b13df21348_44 reached
  decide

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第四十三条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9285a0a8458d_43 := reached 20150701
theorem rule_9285a0a8458d_43 (d : Nat) (h : check_9285a0a8458d_43 d) (later : Nat) (le : d ≤ later) :
    check_9285a0a8458d_43 later := reached_later h le
example : ¬ check_9285a0a8458d_43 20150630 ∧ check_9285a0a8458d_43 20150701 := by
  unfold check_9285a0a8458d_43 reached
  decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十八条（节选）　本条例自2019年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d224da2c6165_68 := reached 20190401
theorem rule_d224da2c6165_68 (d : Nat) (h : check_d224da2c6165_68 d) (later : Nat) (le : d ≤ later) :
    check_d224da2c6165_68 later := reached_later h le
example : ¬ check_d224da2c6165_68 20190331 ∧ check_d224da2c6165_68 20190401 := by
  unfold check_d224da2c6165_68 reached
  decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_875c5f4972a4_23 (published day : Nat) := reached published day
theorem rule_875c5f4972a4_23 (published d later : Nat) (h : check_875c5f4972a4_23 published d) (le : d ≤ later) :
    check_875c5f4972a4_23 published later := reached_later h le
example : ¬ check_875c5f4972a4_23 20240229 20240228 := by
  unfold check_875c5f4972a4_23 reached
  decide
example : check_875c5f4972a4_23 20240229 20240229 ∧ check_875c5f4972a4_23 20240229 20240301 := by
  unfold check_875c5f4972a4_23 reached
  decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第五十一条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_176ca4b79cef_51 := reached 20100801
theorem rule_176ca4b79cef_51 (d : Nat) (h : check_176ca4b79cef_51 d) (later : Nat) (le : d ≤ later) :
    check_176ca4b79cef_51 later := reached_later h le
example : ¬ check_176ca4b79cef_51 20100731 ∧ check_176ca4b79cef_51 20100801 := by
  unfold check_176ca4b79cef_51 reached
  decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第一百一十一条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d040942681ff_111 := reached 20230901
theorem rule_d040942681ff_111 (d : Nat) (h : check_d040942681ff_111 d) (later : Nat) (le : d ≤ later) :
    check_d040942681ff_111 later := reached_later h le
example : ¬ check_d040942681ff_111 20230831 ∧ check_d040942681ff_111 20230901 := by
  unfold check_d040942681ff_111 reached
  decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第四十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a7ad601dfb4_47 := reached 20120101
theorem rule_9a7ad601dfb4_47 (d : Nat) (h : check_9a7ad601dfb4_47 d) (later : Nat) (le : d ≤ later) :
    check_9a7ad601dfb4_47 later := reached_later h le
example : ¬ check_9a7ad601dfb4_47 20111231 ∧ check_9a7ad601dfb4_47 20120101 := by
  unfold check_9a7ad601dfb4_47 reached
  decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第六十三条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5669cdbddaf_63 := reached 20151201
theorem rule_e5669cdbddaf_63 (d : Nat) (h : check_e5669cdbddaf_63 d) (later : Nat) (le : d ≤ later) :
    check_e5669cdbddaf_63 later := reached_later h le
example : ¬ check_e5669cdbddaf_63 20151130 ∧ check_e5669cdbddaf_63 20151201 := by
  unfold check_e5669cdbddaf_63 reached
  decide

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十六条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f9fd624a703_46 := reached 20251201
theorem rule_0f9fd624a703_46 (d : Nat) (h : check_0f9fd624a703_46 d) (later : Nat) (le : d ≤ later) :
    check_0f9fd624a703_46 later := reached_later h le
example : ¬ check_0f9fd624a703_46 20251130 ∧ check_0f9fd624a703_46 20251201 := by
  unfold check_0f9fd624a703_46 reached
  decide

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十五条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_422eb1c415b2_65 := reached 20241001
theorem rule_422eb1c415b2_65 (d : Nat) (h : check_422eb1c415b2_65 d) (later : Nat) (le : d ≤ later) :
    check_422eb1c415b2_65 later := reached_later h le
example : ¬ check_422eb1c415b2_65 20240930 ∧ check_422eb1c415b2_65 20241001 := by
  unfold check_422eb1c415b2_65 reached
  decide

end LocalLaw.Supplement
