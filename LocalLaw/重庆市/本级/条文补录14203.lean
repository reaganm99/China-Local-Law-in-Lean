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

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第七十一条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d8cb914bc4c_71 := reached 20220301
theorem rule_5d8cb914bc4c_71 (d : Nat) (h : check_5d8cb914bc4c_71 d) (later : Nat) (le : d ≤ later) :
    check_5d8cb914bc4c_71 later := reached_later h le
example : ¬ check_5d8cb914bc4c_71 20220228 ∧ check_5d8cb914bc4c_71 20220301 := by
  unfold check_5d8cb914bc4c_71 reached
  decide

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第二十六条（节选）　本规定自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_460a103c8bc2_26 := reached 20220701
theorem rule_460a103c8bc2_26 (d : Nat) (h : check_460a103c8bc2_26 d) (later : Nat) (le : d ≤ later) :
    check_460a103c8bc2_26 later := reached_later h le
example : ¬ check_460a103c8bc2_26 20220630 ∧ check_460a103c8bc2_26 20220701 := by
  unfold check_460a103c8bc2_26 reached
  decide

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十七条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_842985b7e795_47 := reached 20130501
theorem rule_842985b7e795_47 (d : Nat) (h : check_842985b7e795_47 d) (later : Nat) (le : d ≤ later) :
    check_842985b7e795_47 later := reached_later h le
example : ¬ check_842985b7e795_47 20130430 ∧ check_842985b7e795_47 20130501 := by
  unfold check_842985b7e795_47 reached
  decide

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第三十三条（节选）　本条例自1998年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a51f6bb66ea_33 := reached 19980701
theorem rule_6a51f6bb66ea_33 (d : Nat) (h : check_6a51f6bb66ea_33 d) (later : Nat) (le : d ≤ later) :
    check_6a51f6bb66ea_33 later := reached_later h le
example : ¬ check_6a51f6bb66ea_33 19980630 ∧ check_6a51f6bb66ea_33 19980701 := by
  unfold check_6a51f6bb66ea_33 reached
  decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十九条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_829fc067c267_69 := reached 20180301
theorem rule_829fc067c267_69 (d : Nat) (h : check_829fc067c267_69 d) (later : Nat) (le : d ≤ later) :
    check_829fc067c267_69 later := reached_later h le
example : ¬ check_829fc067c267_69 20180228 ∧ check_829fc067c267_69 20180301 := by
  unfold check_829fc067c267_69 reached
  decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第六十条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8a6f7291199_60 := reached 20110701
theorem rule_a8a6f7291199_60 (d : Nat) (h : check_a8a6f7291199_60 d) (later : Nat) (le : d ≤ later) :
    check_a8a6f7291199_60 later := reached_later h le
example : ¬ check_a8a6f7291199_60 20110630 ∧ check_a8a6f7291199_60 20110701 := by
  unfold check_a8a6f7291199_60 reached
  decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第五十一条（节选）　本条例自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf2be12d91e4_51 := reached 20261201
theorem rule_bf2be12d91e4_51 (d : Nat) (h : check_bf2be12d91e4_51 d) (later : Nat) (le : d ≤ later) :
    check_bf2be12d91e4_51 later := reached_later h le
example : ¬ check_bf2be12d91e4_51 20261130 ∧ check_bf2be12d91e4_51 20261201 := by
  unfold check_bf2be12d91e4_51 reached
  decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e23e4cd68bef_41 := reached 20200101
theorem rule_e23e4cd68bef_41 (d : Nat) (h : check_e23e4cd68bef_41 d) (later : Nat) (le : d ≤ later) :
    check_e23e4cd68bef_41 later := reached_later h le
example : ¬ check_e23e4cd68bef_41 20191231 ∧ check_e23e4cd68bef_41 20200101 := by
  unfold check_e23e4cd68bef_41 reached
  decide

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四十五条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc4b0a915e8e_45 := reached 19980101
theorem rule_bc4b0a915e8e_45 (d : Nat) (h : check_bc4b0a915e8e_45 d) (later : Nat) (le : d ≤ later) :
    check_bc4b0a915e8e_45 later := reached_later h le
example : ¬ check_bc4b0a915e8e_45 19971231 ∧ check_bc4b0a915e8e_45 19980101 := by
  unfold check_bc4b0a915e8e_45 reached
  decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第四十二条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7cd60342733_42 := reached 20020901
theorem rule_c7cd60342733_42 (d : Nat) (h : check_c7cd60342733_42 d) (later : Nat) (le : d ≤ later) :
    check_c7cd60342733_42 later := reached_later h le
example : ¬ check_c7cd60342733_42 20020831 ∧ check_c7cd60342733_42 20020901 := by
  unfold check_c7cd60342733_42 reached
  decide

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第二十五条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aef139b56dc8_25 := reached 20060101
theorem rule_aef139b56dc8_25 (d : Nat) (h : check_aef139b56dc8_25 d) (later : Nat) (le : d ≤ later) :
    check_aef139b56dc8_25 later := reached_later h le
example : ¬ check_aef139b56dc8_25 20051231 ∧ check_aef139b56dc8_25 20060101 := by
  unfold check_aef139b56dc8_25 reached
  decide

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第二十三条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1cf67ed8b99_23 := reached 20010101
theorem rule_a1cf67ed8b99_23 (d : Nat) (h : check_a1cf67ed8b99_23 d) (later : Nat) (le : d ≤ later) :
    check_a1cf67ed8b99_23 later := reached_later h le
example : ¬ check_a1cf67ed8b99_23 20001231 ∧ check_a1cf67ed8b99_23 20010101 := by
  unfold check_a1cf67ed8b99_23 reached
  decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四十五条（节选）　本条例自2021年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96d0ed89e8f3_45 := reached 20210701
theorem rule_96d0ed89e8f3_45 (d : Nat) (h : check_96d0ed89e8f3_45 d) (later : Nat) (le : d ≤ later) :
    check_96d0ed89e8f3_45 later := reached_later h le
example : ¬ check_96d0ed89e8f3_45 20210630 ∧ check_96d0ed89e8f3_45 20210701 := by
  unfold check_96d0ed89e8f3_45 reached
  decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十六条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8424cf1e4166_26 := reached 20061201
theorem rule_8424cf1e4166_26 (d : Nat) (h : check_8424cf1e4166_26 d) (later : Nat) (le : d ≤ later) :
    check_8424cf1e4166_26 later := reached_later h le
example : ¬ check_8424cf1e4166_26 20061130 ∧ check_8424cf1e4166_26 20061201 := by
  unfold check_8424cf1e4166_26 reached
  decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四十八条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_450c84cac489_48 := reached 20000701
theorem rule_450c84cac489_48 (d : Nat) (h : check_450c84cac489_48 d) (later : Nat) (le : d ≤ later) :
    check_450c84cac489_48 later := reached_later h le
example : ¬ check_450c84cac489_48 20000630 ∧ check_450c84cac489_48 20000701 := by
  unfold check_450c84cac489_48 reached
  decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六十九条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffbbccced29c_69 := reached 20250701
theorem rule_ffbbccced29c_69 (d : Nat) (h : check_ffbbccced29c_69 d) (later : Nat) (le : d ≤ later) :
    check_ffbbccced29c_69 later := reached_later h le
example : ¬ check_ffbbccced29c_69 20250630 ∧ check_ffbbccced29c_69 20250701 := by
  unfold check_ffbbccced29c_69 reached
  decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第九十四条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01e10a361e8c_94 := reached 20060901
theorem rule_01e10a361e8c_94 (d : Nat) (h : check_01e10a361e8c_94 d) (later : Nat) (le : d ≤ later) :
    check_01e10a361e8c_94 later := reached_later h le
example : ¬ check_01e10a361e8c_94 20060831 ∧ check_01e10a361e8c_94 20060901 := by
  unfold check_01e10a361e8c_94 reached
  decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十六条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_054a00526d21_96 := reached 20220101
theorem rule_054a00526d21_96 (d : Nat) (h : check_054a00526d21_96 d) (later : Nat) (le : d ≤ later) :
    check_054a00526d21_96 later := reached_later h le
example : ¬ check_054a00526d21_96 20211231 ∧ check_054a00526d21_96 20220101 := by
  unfold check_054a00526d21_96 reached
  decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第五十条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68808a260b78_50 := reached 20160501
theorem rule_68808a260b78_50 (d : Nat) (h : check_68808a260b78_50 d) (later : Nat) (le : d ≤ later) :
    check_68808a260b78_50 later := reached_later h le
example : ¬ check_68808a260b78_50 20160430 ∧ check_68808a260b78_50 20160501 := by
  unfold check_68808a260b78_50 reached
  decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六十五条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_579a902cfc87_65 := reached 20130301
theorem rule_579a902cfc87_65 (d : Nat) (h : check_579a902cfc87_65 d) (later : Nat) (le : d ≤ later) :
    check_579a902cfc87_65 later := reached_later h le
example : ¬ check_579a902cfc87_65 20130228 ∧ check_579a902cfc87_65 20130301 := by
  unfold check_579a902cfc87_65 reached
  decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第五十七条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc6ab9ce9327_57 := reached 20081001
theorem rule_fc6ab9ce9327_57 (d : Nat) (h : check_fc6ab9ce9327_57 d) (later : Nat) (le : d ≤ later) :
    check_fc6ab9ce9327_57 later := reached_later h le
example : ¬ check_fc6ab9ce9327_57 20080930 ∧ check_fc6ab9ce9327_57 20081001 := by
  unfold check_fc6ab9ce9327_57 reached
  decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb6d09f35f2d_58 := reached 20170101
theorem rule_eb6d09f35f2d_58 (d : Nat) (h : check_eb6d09f35f2d_58 d) (later : Nat) (le : d ≤ later) :
    check_eb6d09f35f2d_58 later := reached_later h le
example : ¬ check_eb6d09f35f2d_58 20161231 ∧ check_eb6d09f35f2d_58 20170101 := by
  unfold check_eb6d09f35f2d_58 reached
  decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第四十一条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_004e049e1fa0_41 := reached 20121201
theorem rule_004e049e1fa0_41 (d : Nat) (h : check_004e049e1fa0_41 d) (later : Nat) (le : d ≤ later) :
    check_004e049e1fa0_41 later := reached_later h le
example : ¬ check_004e049e1fa0_41 20121130 ∧ check_004e049e1fa0_41 20121201 := by
  unfold check_004e049e1fa0_41 reached
  decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第四十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cba3fcc5f6a4_44 := reached 20170301
theorem rule_cba3fcc5f6a4_44 (d : Nat) (h : check_cba3fcc5f6a4_44 d) (later : Nat) (le : d ≤ later) :
    check_cba3fcc5f6a4_44 later := reached_later h le
example : ¬ check_cba3fcc5f6a4_44 20170228 ∧ check_cba3fcc5f6a4_44 20170301 := by
  unfold check_cba3fcc5f6a4_44 reached
  decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第四十六条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_582f013a7e63_46 := reached 20080801
theorem rule_582f013a7e63_46 (d : Nat) (h : check_582f013a7e63_46 d) (later : Nat) (le : d ≤ later) :
    check_582f013a7e63_46 later := reached_later h le
example : ¬ check_582f013a7e63_46 20080731 ∧ check_582f013a7e63_46 20080801 := by
  unfold check_582f013a7e63_46 reached
  decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第六十二条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_979be1d2888f_62 := reached 20170501
theorem rule_979be1d2888f_62 (d : Nat) (h : check_979be1d2888f_62 d) (later : Nat) (le : d ≤ later) :
    check_979be1d2888f_62 later := reached_later h le
example : ¬ check_979be1d2888f_62 20170430 ∧ check_979be1d2888f_62 20170501 := by
  unfold check_979be1d2888f_62 reached
  decide

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第二十一条（节选）　本条例自1998年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a3a61f06dc8_21 := reached 19980701
theorem rule_6a3a61f06dc8_21 (d : Nat) (h : check_6a3a61f06dc8_21 d) (later : Nat) (le : d ≤ later) :
    check_6a3a61f06dc8_21 later := reached_later h le
example : ¬ check_6a3a61f06dc8_21 19980630 ∧ check_6a3a61f06dc8_21 19980701 := by
  unfold check_6a3a61f06dc8_21 reached
  decide

end LocalLaw.Supplement
