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

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十六条（节选）　本条例自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da0d7566ae59_36 := reached 20101101
theorem rule_da0d7566ae59_36 (d : Nat) (h : check_da0d7566ae59_36 d) (later : Nat) (le : d ≤ later) :
    check_da0d7566ae59_36 later := reached_later h le
example : ¬ check_da0d7566ae59_36 20101031 ∧ check_da0d7566ae59_36 20101101 := by
  unfold check_da0d7566ae59_36 reached
  decide

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第三十五条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0480dd66ff8_35 := reached 20190701
theorem rule_b0480dd66ff8_35 (d : Nat) (h : check_b0480dd66ff8_35 d) (later : Nat) (le : d ≤ later) :
    check_b0480dd66ff8_35 later := reached_later h le
example : ¬ check_b0480dd66ff8_35 20190630 ∧ check_b0480dd66ff8_35 20190701 := by
  unfold check_b0480dd66ff8_35 reached
  decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第二十七条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae646ead47a4_27 := reached 20160101
theorem rule_ae646ead47a4_27 (d : Nat) (h : check_ae646ead47a4_27 d) (later : Nat) (le : d ≤ later) :
    check_ae646ead47a4_27 later := reached_later h le
example : ¬ check_ae646ead47a4_27 20151231 ∧ check_ae646ead47a4_27 20160101 := by
  unfold check_ae646ead47a4_27 reached
  decide

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第三十三条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b283db976a91_33 := reached 20240301
theorem rule_b283db976a91_33 (d : Nat) (h : check_b283db976a91_33 d) (later : Nat) (le : d ≤ later) :
    check_b283db976a91_33 later := reached_later h le
example : ¬ check_b283db976a91_33 20240229 ∧ check_b283db976a91_33 20240301 := by
  unfold check_b283db976a91_33 reached
  decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第四十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53f630ee850d_44 := reached 20190101
theorem rule_53f630ee850d_44 (d : Nat) (h : check_53f630ee850d_44 d) (later : Nat) (le : d ≤ later) :
    check_53f630ee850d_44 later := reached_later h le
example : ¬ check_53f630ee850d_44 20181231 ∧ check_53f630ee850d_44 20190101 := by
  unfold check_53f630ee850d_44 reached
  decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第三十四条（节选）　本条例自2006年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_849f0217b32c_34 := reached 20060401
theorem rule_849f0217b32c_34 (d : Nat) (h : check_849f0217b32c_34 d) (later : Nat) (le : d ≤ later) :
    check_849f0217b32c_34 later := reached_later h le
example : ¬ check_849f0217b32c_34 20060331 ∧ check_849f0217b32c_34 20060401 := by
  unfold check_849f0217b32c_34 reached
  decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第四十条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_858182c09009_40 := reached 20150901
theorem rule_858182c09009_40 (d : Nat) (h : check_858182c09009_40 d) (later : Nat) (le : d ≤ later) :
    check_858182c09009_40 later := reached_later h le
example : ¬ check_858182c09009_40 20150831 ∧ check_858182c09009_40 20150901 := by
  unfold check_858182c09009_40 reached
  decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五十八条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_402b60b11e76_58 := reached 20191001
theorem rule_402b60b11e76_58 (d : Nat) (h : check_402b60b11e76_58 d) (later : Nat) (le : d ≤ later) :
    check_402b60b11e76_58 later := reached_later h le
example : ¬ check_402b60b11e76_58 20190930 ∧ check_402b60b11e76_58 20191001 := by
  unfold check_402b60b11e76_58 reached
  decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_341b2698eb44_39 := reached 20260101
theorem rule_341b2698eb44_39 (d : Nat) (h : check_341b2698eb44_39 d) (later : Nat) (le : d ≤ later) :
    check_341b2698eb44_39 later := reached_later h le
example : ¬ check_341b2698eb44_39 20251231 ∧ check_341b2698eb44_39 20260101 := by
  unfold check_341b2698eb44_39 reached
  decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第四十二条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a61a62e2ed06_42 := reached 20191101
theorem rule_a61a62e2ed06_42 (d : Nat) (h : check_a61a62e2ed06_42 d) (later : Nat) (le : d ≤ later) :
    check_a61a62e2ed06_42 later := reached_later h le
example : ¬ check_a61a62e2ed06_42 20191031 ∧ check_a61a62e2ed06_42 20191101 := by
  unfold check_a61a62e2ed06_42 reached
  decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cf7b48db569_70 (published day : Nat) := reached published day
theorem rule_1cf7b48db569_70 (published d later : Nat) (h : check_1cf7b48db569_70 published d) (le : d ≤ later) :
    check_1cf7b48db569_70 published later := reached_later h le
example : ¬ check_1cf7b48db569_70 20240229 20240228 := by
  unfold check_1cf7b48db569_70 reached
  decide
example : check_1cf7b48db569_70 20240229 20240229 ∧ check_1cf7b48db569_70 20240229 20240301 := by
  unfold check_1cf7b48db569_70 reached
  decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第五十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51533e75f860_54 := reached 20170101
theorem rule_51533e75f860_54 (d : Nat) (h : check_51533e75f860_54 d) (later : Nat) (le : d ≤ later) :
    check_51533e75f860_54 later := reached_later h le
example : ¬ check_51533e75f860_54 20161231 ∧ check_51533e75f860_54 20170101 := by
  unfold check_51533e75f860_54 reached
  decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第五十三条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_809b243de5be_53 := reached 20160201
theorem rule_809b243de5be_53 (d : Nat) (h : check_809b243de5be_53 d) (later : Nat) (le : d ≤ later) :
    check_809b243de5be_53 later := reached_later h le
example : ¬ check_809b243de5be_53 20160131 ∧ check_809b243de5be_53 20160201 := by
  unfold check_809b243de5be_53 reached
  decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第三十七条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67da9d6cf326_37 := reached 20220301
theorem rule_67da9d6cf326_37 (d : Nat) (h : check_67da9d6cf326_37 d) (later : Nat) (le : d ≤ later) :
    check_67da9d6cf326_37 later := reached_later h le
example : ¬ check_67da9d6cf326_37 20220228 ∧ check_67da9d6cf326_37 20220301 := by
  unfold check_67da9d6cf326_37 reached
  decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第五十一条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_594d0714b7a3_51 := reached 20180801
theorem rule_594d0714b7a3_51 (d : Nat) (h : check_594d0714b7a3_51 d) (later : Nat) (le : d ≤ later) :
    check_594d0714b7a3_51 later := reached_later h le
example : ¬ check_594d0714b7a3_51 20180731 ∧ check_594d0714b7a3_51 20180801 := by
  unfold check_594d0714b7a3_51 reached
  decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第四十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73f5c7c48a90_46 := reached 20200501
theorem rule_73f5c7c48a90_46 (d : Nat) (h : check_73f5c7c48a90_46 d) (later : Nat) (le : d ≤ later) :
    check_73f5c7c48a90_46 later := reached_later h le
example : ¬ check_73f5c7c48a90_46 20200430 ∧ check_73f5c7c48a90_46 20200501 := by
  unfold check_73f5c7c48a90_46 reached
  decide

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第十四条（节选）　本规定自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3a0b07802f0_14 := reached 20240701
theorem rule_d3a0b07802f0_14 (d : Nat) (h : check_d3a0b07802f0_14 d) (later : Nat) (le : d ≤ later) :
    check_d3a0b07802f0_14 later := reached_later h le
example : ¬ check_d3a0b07802f0_14 20240630 ∧ check_d3a0b07802f0_14 20240701 := by
  unfold check_d3a0b07802f0_14 reached
  decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第三十八条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7983f969d207_38 := reached 20220501
theorem rule_7983f969d207_38 (d : Nat) (h : check_7983f969d207_38 d) (later : Nat) (le : d ≤ later) :
    check_7983f969d207_38 later := reached_later h le
example : ¬ check_7983f969d207_38 20220430 ∧ check_7983f969d207_38 20220501 := by
  unfold check_7983f969d207_38 reached
  decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第三十三条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ffb79c0b015_33 := reached 20181001
theorem rule_7ffb79c0b015_33 (d : Nat) (h : check_7ffb79c0b015_33 d) (later : Nat) (le : d ≤ later) :
    check_7ffb79c0b015_33 later := reached_later h le
example : ¬ check_7ffb79c0b015_33 20180930 ∧ check_7ffb79c0b015_33 20181001 := by
  unfold check_7ffb79c0b015_33 reached
  decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第三十一条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e0acf13b01c_31 := reached 20190701
theorem rule_3e0acf13b01c_31 (d : Nat) (h : check_3e0acf13b01c_31 d) (later : Nat) (le : d ≤ later) :
    check_3e0acf13b01c_31 later := reached_later h le
example : ¬ check_3e0acf13b01c_31 20190630 ∧ check_3e0acf13b01c_31 20190701 := by
  unfold check_3e0acf13b01c_31 reached
  decide

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第四十二条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5cc2164df2d_42 := reached 20050901
theorem rule_e5cc2164df2d_42 (d : Nat) (h : check_e5cc2164df2d_42 d) (later : Nat) (le : d ≤ later) :
    check_e5cc2164df2d_42 later := reached_later h le
example : ¬ check_e5cc2164df2d_42 20050831 ∧ check_e5cc2164df2d_42 20050901 := by
  unfold check_e5cc2164df2d_42 reached
  decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第三十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1577178cee66_35 := reached 20160701
theorem rule_1577178cee66_35 (d : Nat) (h : check_1577178cee66_35 d) (later : Nat) (le : d ≤ later) :
    check_1577178cee66_35 later := reached_later h le
example : ¬ check_1577178cee66_35 20160630 ∧ check_1577178cee66_35 20160701 := by
  unfold check_1577178cee66_35 reached
  decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第二十四条（节选）　本条例自2007年10月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5663b490f8fb_24 := reached 20071020
theorem rule_5663b490f8fb_24 (d : Nat) (h : check_5663b490f8fb_24 d) (later : Nat) (le : d ≤ later) :
    check_5663b490f8fb_24 later := reached_later h le
example : ¬ check_5663b490f8fb_24 20071019 ∧ check_5663b490f8fb_24 20071020 := by
  unfold check_5663b490f8fb_24 reached
  decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第三十条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03e98c852a3e_30 := reached 20131201
theorem rule_03e98c852a3e_30 (d : Nat) (h : check_03e98c852a3e_30 d) (later : Nat) (le : d ≤ later) :
    check_03e98c852a3e_30 later := reached_later h le
example : ¬ check_03e98c852a3e_30 20131130 ∧ check_03e98c852a3e_30 20131201 := by
  unfold check_03e98c852a3e_30 reached
  decide

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第二十五条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e714a29ce6d_25 := reached 20211101
theorem rule_5e714a29ce6d_25 (d : Nat) (h : check_5e714a29ce6d_25 d) (later : Nat) (le : d ≤ later) :
    check_5e714a29ce6d_25 later := reached_later h le
example : ¬ check_5e714a29ce6d_25 20211031 ∧ check_5e714a29ce6d_25 20211101 := by
  unfold check_5e714a29ce6d_25 reached
  decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十九条（节选）　本条例自2008年12月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19822b9404c3_39 := reached 20081220
theorem rule_19822b9404c3_39 (d : Nat) (h : check_19822b9404c3_39 d) (later : Nat) (le : d ≤ later) :
    check_19822b9404c3_39 later := reached_later h le
example : ¬ check_19822b9404c3_39 20081219 ∧ check_19822b9404c3_39 20081220 := by
  unfold check_19822b9404c3_39 reached
  decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第五十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a263c1c4962_53 := reached 20200801
theorem rule_6a263c1c4962_53 (d : Nat) (h : check_6a263c1c4962_53 d) (later : Nat) (le : d ≤ later) :
    check_6a263c1c4962_53 later := reached_later h le
example : ¬ check_6a263c1c4962_53 20200731 ∧ check_6a263c1c4962_53 20200801 := by
  unfold check_6a263c1c4962_53 reached
  decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第四十六条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35a80e532b79_46 := reached 20200901
theorem rule_35a80e532b79_46 (d : Nat) (h : check_35a80e532b79_46 d) (later : Nat) (le : d ≤ later) :
    check_35a80e532b79_46 later := reached_later h le
example : ¬ check_35a80e532b79_46 20200831 ∧ check_35a80e532b79_46 20200901 := by
  unfold check_35a80e532b79_46 reached
  decide

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十九条（节选）　本规定自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2148dbf131d9_29 := reached 20241101
theorem rule_2148dbf131d9_29 (d : Nat) (h : check_2148dbf131d9_29 d) (later : Nat) (le : d ≤ later) :
    check_2148dbf131d9_29 later := reached_later h le
example : ¬ check_2148dbf131d9_29 20241031 ∧ check_2148dbf131d9_29 20241101 := by
  unfold check_2148dbf131d9_29 reached
  decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第四十条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5f3aacb4d97_40 := reached 20161101
theorem rule_c5f3aacb4d97_40 (d : Nat) (h : check_c5f3aacb4d97_40 d) (later : Nat) (le : d ≤ later) :
    check_c5f3aacb4d97_40 later := reached_later h le
example : ¬ check_c5f3aacb4d97_40 20161031 ∧ check_c5f3aacb4d97_40 20161101 := by
  unfold check_c5f3aacb4d97_40 reached
  decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第二十九条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3eb31063bae_29 := reached 20140901
theorem rule_c3eb31063bae_29 (d : Nat) (h : check_c3eb31063bae_29 d) (later : Nat) (le : d ≤ later) :
    check_c3eb31063bae_29 later := reached_later h le
example : ¬ check_c3eb31063bae_29 20140831 ∧ check_c3eb31063bae_29 20140901 := by
  unfold check_c3eb31063bae_29 reached
  decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第三十八条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04302eb74247_38 := reached 20140901
theorem rule_04302eb74247_38 (d : Nat) (h : check_04302eb74247_38 d) (later : Nat) (le : d ≤ later) :
    check_04302eb74247_38 later := reached_later h le
example : ¬ check_04302eb74247_38 20140831 ∧ check_04302eb74247_38 20140901 := by
  unfold check_04302eb74247_38 reached
  decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第四十一条（节选）　本条例自2009年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c6ee43ad832_41 := reached 20090401
theorem rule_0c6ee43ad832_41 (d : Nat) (h : check_0c6ee43ad832_41 d) (later : Nat) (le : d ≤ later) :
    check_0c6ee43ad832_41 later := reached_later h le
example : ¬ check_0c6ee43ad832_41 20090331 ∧ check_0c6ee43ad832_41 20090401 := by
  unfold check_0c6ee43ad832_41 reached
  decide

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第三十三条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be165f0c0486_33 := reached 20061101
theorem rule_be165f0c0486_33 (d : Nat) (h : check_be165f0c0486_33 d) (later : Nat) (le : d ≤ later) :
    check_be165f0c0486_33 later := reached_later h le
example : ¬ check_be165f0c0486_33 20061031 ∧ check_be165f0c0486_33 20061101 := by
  unfold check_be165f0c0486_33 reached
  decide

end LocalLaw.Supplement
