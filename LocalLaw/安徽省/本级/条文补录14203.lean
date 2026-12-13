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

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第三十四条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e398a73395eb_34 := reached 20030101
theorem rule_e398a73395eb_34 (d : Nat) (h : check_e398a73395eb_34 d) (later : Nat) (le : d ≤ later) :
    check_e398a73395eb_34 later := reached_later h le
example : ¬ check_e398a73395eb_34 20021231 ∧ check_e398a73395eb_34 20030101 := by
  unfold check_e398a73395eb_34 reached
  decide

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第四十六条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_409956503a72_46 := reached 20210701
theorem rule_409956503a72_46 (d : Nat) (h : check_409956503a72_46 d) (later : Nat) (le : d ≤ later) :
    check_409956503a72_46 later := reached_later h le
example : ¬ check_409956503a72_46 20210630 ∧ check_409956503a72_46 20210701 := by
  unfold check_409956503a72_46 reached
  decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第五十二条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5980266d9bc_52 := reached 20160101
theorem rule_f5980266d9bc_52 (d : Nat) (h : check_f5980266d9bc_52 d) (later : Nat) (le : d ≤ later) :
    check_f5980266d9bc_52 later := reached_later h le
example : ¬ check_f5980266d9bc_52 20151231 ∧ check_f5980266d9bc_52 20160101 := by
  unfold check_f5980266d9bc_52 reached
  decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十六条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c6ff74b783_46 := reached 20160101
theorem rule_c2c6ff74b783_46 (d : Nat) (h : check_c2c6ff74b783_46 d) (later : Nat) (le : d ≤ later) :
    check_c2c6ff74b783_46 later := reached_later h le
example : ¬ check_c2c6ff74b783_46 20151231 ∧ check_c2c6ff74b783_46 20160101 := by
  unfold check_c2c6ff74b783_46 reached
  decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第五十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9979e6132a52_55 := reached 20220301
theorem rule_9979e6132a52_55 (d : Nat) (h : check_9979e6132a52_55 d) (later : Nat) (le : d ≤ later) :
    check_9979e6132a52_55 later := reached_later h le
example : ¬ check_9979e6132a52_55 20220228 ∧ check_9979e6132a52_55 20220301 := by
  unfold check_9979e6132a52_55 reached
  decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第九十三条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6f074ff7291_93 := reached 20010301
theorem rule_f6f074ff7291_93 (d : Nat) (h : check_f6f074ff7291_93 d) (later : Nat) (le : d ≤ later) :
    check_f6f074ff7291_93 later := reached_later h le
example : ¬ check_f6f074ff7291_93 20010228 ∧ check_f6f074ff7291_93 20010301 := by
  unfold check_f6f074ff7291_93 reached
  decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十六条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00c214b84e8b_26 := reached 20140101
theorem rule_00c214b84e8b_26 (d : Nat) (h : check_00c214b84e8b_26 d) (later : Nat) (le : d ≤ later) :
    check_00c214b84e8b_26 later := reached_later h le
example : ¬ check_00c214b84e8b_26 20131231 ∧ check_00c214b84e8b_26 20140101 := by
  unfold check_00c214b84e8b_26 reached
  decide

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第二十三条（节选）　本规定自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e3c62c7c5ba_23 := reached 20160101
theorem rule_5e3c62c7c5ba_23 (d : Nat) (h : check_5e3c62c7c5ba_23 d) (later : Nat) (le : d ≤ later) :
    check_5e3c62c7c5ba_23 later := reached_later h le
example : ¬ check_5e3c62c7c5ba_23 20151231 ∧ check_5e3c62c7c5ba_23 20160101 := by
  unfold check_5e3c62c7c5ba_23 reached
  decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第五十一条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3d6ad48f021_51 := reached 20110501
theorem rule_a3d6ad48f021_51 (d : Nat) (h : check_a3d6ad48f021_51 d) (later : Nat) (le : d ≤ later) :
    check_a3d6ad48f021_51 later := reached_later h le
example : ¬ check_a3d6ad48f021_51 20110430 ∧ check_a3d6ad48f021_51 20110501 := by
  unfold check_a3d6ad48f021_51 reached
  decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第四十六条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ab207dc2548_46 := reached 20191001
theorem rule_5ab207dc2548_46 (d : Nat) (h : check_5ab207dc2548_46 d) (later : Nat) (le : d ≤ later) :
    check_5ab207dc2548_46 later := reached_later h le
example : ¬ check_5ab207dc2548_46 20190930 ∧ check_5ab207dc2548_46 20191001 := by
  unfold check_5ab207dc2548_46 reached
  decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第三十二条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_638c84fa5d80_32 := reached 20031001
theorem rule_638c84fa5d80_32 (d : Nat) (h : check_638c84fa5d80_32 d) (later : Nat) (le : d ≤ later) :
    check_638c84fa5d80_32 later := reached_later h le
example : ¬ check_638c84fa5d80_32 20030930 ∧ check_638c84fa5d80_32 20031001 := by
  unfold check_638c84fa5d80_32 reached
  decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第七十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7582db11e014_70 := reached 20240101
theorem rule_7582db11e014_70 (d : Nat) (h : check_7582db11e014_70 d) (later : Nat) (le : d ≤ later) :
    check_7582db11e014_70 later := reached_later h le
example : ¬ check_7582db11e014_70 20231231 ∧ check_7582db11e014_70 20240101 := by
  unfold check_7582db11e014_70 reached
  decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六十四条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e7f5cd456b2_64 := reached 20170701
theorem rule_7e7f5cd456b2_64 (d : Nat) (h : check_7e7f5cd456b2_64 d) (later : Nat) (le : d ≤ later) :
    check_7e7f5cd456b2_64 later := reached_later h le
example : ¬ check_7e7f5cd456b2_64 20170630 ∧ check_7e7f5cd456b2_64 20170701 := by
  unfold check_7e7f5cd456b2_64 reached
  decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b856d81d772a_46 := reached 20190101
theorem rule_b856d81d772a_46 (d : Nat) (h : check_b856d81d772a_46 d) (later : Nat) (le : d ≤ later) :
    check_b856d81d772a_46 later := reached_later h le
example : ¬ check_b856d81d772a_46 20181231 ∧ check_b856d81d772a_46 20190101 := by
  unfold check_b856d81d772a_46 reached
  decide

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16e73e429b23_20 (published day : Nat) := reached published day
theorem rule_16e73e429b23_20 (published d later : Nat) (h : check_16e73e429b23_20 published d) (le : d ≤ later) :
    check_16e73e429b23_20 published later := reached_later h le
example : ¬ check_16e73e429b23_20 20240229 20240228 := by
  unfold check_16e73e429b23_20 reached
  decide
example : check_16e73e429b23_20 20240229 20240229 ∧ check_16e73e429b23_20 20240229 20240301 := by
  unfold check_16e73e429b23_20 reached
  decide

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第四十二条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_295adec6670b_42 := reached 20200901
theorem rule_295adec6670b_42 (d : Nat) (h : check_295adec6670b_42 d) (later : Nat) (le : d ≤ later) :
    check_295adec6670b_42 later := reached_later h le
example : ¬ check_295adec6670b_42 20200831 ∧ check_295adec6670b_42 20200901 := by
  unfold check_295adec6670b_42 reached
  decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四十六条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76c26e2caae5_46 := reached 20180901
theorem rule_76c26e2caae5_46 (d : Nat) (h : check_76c26e2caae5_46 d) (later : Nat) (le : d ≤ later) :
    check_76c26e2caae5_46 later := reached_later h le
example : ¬ check_76c26e2caae5_46 20180831 ∧ check_76c26e2caae5_46 20180901 := by
  unfold check_76c26e2caae5_46 reached
  decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第五十二条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1546c9175fe3_52 := reached 20190501
theorem rule_1546c9175fe3_52 (d : Nat) (h : check_1546c9175fe3_52 d) (later : Nat) (le : d ≤ later) :
    check_1546c9175fe3_52 later := reached_later h le
example : ¬ check_1546c9175fe3_52 20190430 ∧ check_1546c9175fe3_52 20190501 := by
  unfold check_1546c9175fe3_52 reached
  decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第四十三条（节选）　本条例自1999年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41386f0ad75b_43 := reached 19990801
theorem rule_41386f0ad75b_43 (d : Nat) (h : check_41386f0ad75b_43 d) (later : Nat) (le : d ≤ later) :
    check_41386f0ad75b_43 later := reached_later h le
example : ¬ check_41386f0ad75b_43 19990731 ∧ check_41386f0ad75b_43 19990801 := by
  unfold check_41386f0ad75b_43 reached
  decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第四十九条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a962fe5dc407_49 := reached 20091201
theorem rule_a962fe5dc407_49 (d : Nat) (h : check_a962fe5dc407_49 d) (later : Nat) (le : d ≤ later) :
    check_a962fe5dc407_49 later := reached_later h le
example : ¬ check_a962fe5dc407_49 20091130 ∧ check_a962fe5dc407_49 20091201 := by
  unfold check_a962fe5dc407_49 reached
  decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第三十四条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13d312b14424_34 := reached 19971001
theorem rule_13d312b14424_34 (d : Nat) (h : check_13d312b14424_34 d) (later : Nat) (le : d ≤ later) :
    check_13d312b14424_34 later := reached_later h le
example : ¬ check_13d312b14424_34 19970930 ∧ check_13d312b14424_34 19971001 := by
  unfold check_13d312b14424_34 reached
  decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77511b143c63_46 := reached 20130301
theorem rule_77511b143c63_46 (d : Nat) (h : check_77511b143c63_46 d) (later : Nat) (le : d ≤ later) :
    check_77511b143c63_46 later := reached_later h le
example : ¬ check_77511b143c63_46 20130228 ∧ check_77511b143c63_46 20130301 := by
  unfold check_77511b143c63_46 reached
  decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第二十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae8044a84025_22 (published day : Nat) := reached published day
theorem rule_ae8044a84025_22 (published d later : Nat) (h : check_ae8044a84025_22 published d) (le : d ≤ later) :
    check_ae8044a84025_22 published later := reached_later h le
example : ¬ check_ae8044a84025_22 20240229 20240228 := by
  unfold check_ae8044a84025_22 reached
  decide
example : check_ae8044a84025_22 20240229 20240229 ∧ check_ae8044a84025_22 20240229 20240301 := by
  unfold check_ae8044a84025_22 reached
  decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第五十三条（节选）　本条例自1997年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c8391f57392_53 := reached 19970701
theorem rule_4c8391f57392_53 (d : Nat) (h : check_4c8391f57392_53 d) (later : Nat) (le : d ≤ later) :
    check_4c8391f57392_53 later := reached_later h le
example : ¬ check_4c8391f57392_53 19970630 ∧ check_4c8391f57392_53 19970701 := by
  unfold check_4c8391f57392_53 reached
  decide

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第二十三条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cd88a91fe5b_23 := reached 20091001
theorem rule_0cd88a91fe5b_23 (d : Nat) (h : check_0cd88a91fe5b_23 d) (later : Nat) (le : d ≤ later) :
    check_0cd88a91fe5b_23 later := reached_later h le
example : ¬ check_0cd88a91fe5b_23 20090930 ∧ check_0cd88a91fe5b_23 20091001 := by
  unfold check_0cd88a91fe5b_23 reached
  decide

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十九条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f331111242ed_29 := reached 20200701
theorem rule_f331111242ed_29 (d : Nat) (h : check_f331111242ed_29 d) (later : Nat) (le : d ≤ later) :
    check_f331111242ed_29 later := reached_later h le
example : ¬ check_f331111242ed_29 20200630 ∧ check_f331111242ed_29 20200701 := by
  unfold check_f331111242ed_29 reached
  decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第五十三条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f750bbe7913a_53 := reached 20180201
theorem rule_f750bbe7913a_53 (d : Nat) (h : check_f750bbe7913a_53 d) (later : Nat) (le : d ≤ later) :
    check_f750bbe7913a_53 later := reached_later h le
example : ¬ check_f750bbe7913a_53 20180131 ∧ check_f750bbe7913a_53 20180201 := by
  unfold check_f750bbe7913a_53 reached
  decide

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第十五条（节选）　本规定自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2610cae826b7_15 := reached 20071001
theorem rule_2610cae826b7_15 (d : Nat) (h : check_2610cae826b7_15 d) (later : Nat) (le : d ≤ later) :
    check_2610cae826b7_15 later := reached_later h le
example : ¬ check_2610cae826b7_15 20070930 ∧ check_2610cae826b7_15 20071001 := by
  unfold check_2610cae826b7_15 reached
  decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十九条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b59bc37483d7_49 := reached 20250101
theorem rule_b59bc37483d7_49 (d : Nat) (h : check_b59bc37483d7_49 d) (later : Nat) (le : d ≤ later) :
    check_b59bc37483d7_49 later := reached_later h le
example : ¬ check_b59bc37483d7_49 20241231 ∧ check_b59bc37483d7_49 20250101 := by
  unfold check_b59bc37483d7_49 reached
  decide

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第二十四条（节选）　本条例自2019年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a2f85d84462_24 := reached 20191001
theorem rule_9a2f85d84462_24 (d : Nat) (h : check_9a2f85d84462_24 d) (later : Nat) (le : d ≤ later) :
    check_9a2f85d84462_24 later := reached_later h le
example : ¬ check_9a2f85d84462_24 20190930 ∧ check_9a2f85d84462_24 20191001 := by
  unfold check_9a2f85d84462_24 reached
  decide

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a790cf29f769_42 (published day : Nat) := reached published day
theorem rule_a790cf29f769_42 (published d later : Nat) (h : check_a790cf29f769_42 published d) (le : d ≤ later) :
    check_a790cf29f769_42 published later := reached_later h le
example : ¬ check_a790cf29f769_42 20240229 20240228 := by
  unfold check_a790cf29f769_42 reached
  decide
example : check_a790cf29f769_42 20240229 20240229 ∧ check_a790cf29f769_42 20240229 20240301 := by
  unfold check_a790cf29f769_42 reached
  decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cdff15f2dab_27 := reached 20240101
theorem rule_6cdff15f2dab_27 (d : Nat) (h : check_6cdff15f2dab_27 d) (later : Nat) (le : d ≤ later) :
    check_6cdff15f2dab_27 later := reached_later h le
example : ¬ check_6cdff15f2dab_27 20231231 ∧ check_6cdff15f2dab_27 20240101 := by
  unfold check_6cdff15f2dab_27 reached
  decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第六十二条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1397b993d278_62 := reached 20221001
theorem rule_1397b993d278_62 (d : Nat) (h : check_1397b993d278_62 d) (later : Nat) (le : d ≤ later) :
    check_1397b993d278_62 later := reached_later h le
example : ¬ check_1397b993d278_62 20220930 ∧ check_1397b993d278_62 20221001 := by
  unfold check_1397b993d278_62 reached
  decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第五十二条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c86b9f9bc44_52 := reached 20040601
theorem rule_1c86b9f9bc44_52 (d : Nat) (h : check_1c86b9f9bc44_52 d) (later : Nat) (le : d ≤ later) :
    check_1c86b9f9bc44_52 later := reached_later h le
example : ¬ check_1c86b9f9bc44_52 20040531 ∧ check_1c86b9f9bc44_52 20040601 := by
  unfold check_1c86b9f9bc44_52 reached
  decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第二十五条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ba6a20c9171_25 := reached 20000101
theorem rule_3ba6a20c9171_25 (d : Nat) (h : check_3ba6a20c9171_25 d) (later : Nat) (le : d ≤ later) :
    check_3ba6a20c9171_25 later := reached_later h le
example : ¬ check_3ba6a20c9171_25 19991231 ∧ check_3ba6a20c9171_25 20000101 := by
  unfold check_3ba6a20c9171_25 reached
  decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第五十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a97323663a8_57 := reached 20190501
theorem rule_5a97323663a8_57 (d : Nat) (h : check_5a97323663a8_57 d) (later : Nat) (le : d ≤ later) :
    check_5a97323663a8_57 later := reached_later h le
example : ¬ check_5a97323663a8_57 20190430 ∧ check_5a97323663a8_57 20190501 := by
  unfold check_5a97323663a8_57 reached
  decide

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第五十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45e59abc919f_52 := reached 20190101
theorem rule_45e59abc919f_52 (d : Nat) (h : check_45e59abc919f_52 d) (later : Nat) (le : d ≤ later) :
    check_45e59abc919f_52 later := reached_later h le
example : ¬ check_45e59abc919f_52 20181231 ∧ check_45e59abc919f_52 20190101 := by
  unfold check_45e59abc919f_52 reached
  decide

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9e07fee6bf6_49 := reached 20210501
theorem rule_c9e07fee6bf6_49 (d : Nat) (h : check_c9e07fee6bf6_49 d) (later : Nat) (le : d ≤ later) :
    check_c9e07fee6bf6_49 later := reached_later h le
example : ¬ check_c9e07fee6bf6_49 20210430 ∧ check_c9e07fee6bf6_49 20210501 := by
  unfold check_c9e07fee6bf6_49 reached
  decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第六十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_761811f510b9_63 := reached 20200301
theorem rule_761811f510b9_63 (d : Nat) (h : check_761811f510b9_63 d) (later : Nat) (le : d ≤ later) :
    check_761811f510b9_63 later := reached_later h le
example : ¬ check_761811f510b9_63 20200229 ∧ check_761811f510b9_63 20200301 := by
  unfold check_761811f510b9_63 reached
  decide

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第四十九条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32660792da83_49 := reached 20120101
theorem rule_32660792da83_49 (d : Nat) (h : check_32660792da83_49 d) (later : Nat) (le : d ≤ later) :
    check_32660792da83_49 later := reached_later h le
example : ¬ check_32660792da83_49 20111231 ∧ check_32660792da83_49 20120101 := by
  unfold check_32660792da83_49 reached
  decide

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第十二条（节选）　本规定自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ddd2eea2da8_12 := reached 20021201
theorem rule_2ddd2eea2da8_12 (d : Nat) (h : check_2ddd2eea2da8_12 d) (later : Nat) (le : d ≤ later) :
    check_2ddd2eea2da8_12 later := reached_later h le
example : ¬ check_2ddd2eea2da8_12 20021130 ∧ check_2ddd2eea2da8_12 20021201 := by
  unfold check_2ddd2eea2da8_12 reached
  decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第四十九条（节选）　本办法自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13a30ea78c84_49 := reached 20210101
theorem rule_13a30ea78c84_49 (d : Nat) (h : check_13a30ea78c84_49 d) (later : Nat) (le : d ≤ later) :
    check_13a30ea78c84_49 later := reached_later h le
example : ¬ check_13a30ea78c84_49 20201231 ∧ check_13a30ea78c84_49 20210101 := by
  unfold check_13a30ea78c84_49 reached
  decide

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第三十一条（节选）　本办法自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_497408186716_31 := reached 20220601
theorem rule_497408186716_31 (d : Nat) (h : check_497408186716_31 d) (later : Nat) (le : d ≤ later) :
    check_497408186716_31 later := reached_later h le
example : ¬ check_497408186716_31 20220531 ∧ check_497408186716_31 20220601 := by
  unfold check_497408186716_31 reached
  decide

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三十五条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_071f394fdd6b_35 := reached 20190101
theorem rule_071f394fdd6b_35 (d : Nat) (h : check_071f394fdd6b_35 d) (later : Nat) (le : d ≤ later) :
    check_071f394fdd6b_35 later := reached_later h le
example : ¬ check_071f394fdd6b_35 20181231 ∧ check_071f394fdd6b_35 20190101 := by
  unfold check_071f394fdd6b_35 reached
  decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第五十二条（节选）　本办法自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f13257741bc5_52 := reached 20051001
theorem rule_f13257741bc5_52 (d : Nat) (h : check_f13257741bc5_52 d) (later : Nat) (le : d ≤ later) :
    check_f13257741bc5_52 later := reached_later h le
example : ¬ check_f13257741bc5_52 20050930 ∧ check_f13257741bc5_52 20051001 := by
  unfold check_f13257741bc5_52 reached
  decide

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第四十四条（节选）　本办法自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df2309c455d7_44 := reached 20221201
theorem rule_df2309c455d7_44 (d : Nat) (h : check_df2309c455d7_44 d) (later : Nat) (le : d ≤ later) :
    check_df2309c455d7_44 later := reached_later h le
example : ¬ check_df2309c455d7_44 20221130 ∧ check_df2309c455d7_44 20221201 := by
  unfold check_df2309c455d7_44 reached
  decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第六十一条（节选）　本办法自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f9032ecef29_61 := reached 20210901
theorem rule_0f9032ecef29_61 (d : Nat) (h : check_0f9032ecef29_61 d) (later : Nat) (le : d ≤ later) :
    check_0f9032ecef29_61 later := reached_later h le
example : ¬ check_0f9032ecef29_61 20210831 ∧ check_0f9032ecef29_61 20210901 := by
  unfold check_0f9032ecef29_61 reached
  decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第四十五条（节选）　本办法自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f81f171ae96c_45 := reached 20230101
theorem rule_f81f171ae96c_45 (d : Nat) (h : check_f81f171ae96c_45 d) (later : Nat) (le : d ≤ later) :
    check_f81f171ae96c_45 later := reached_later h le
example : ¬ check_f81f171ae96c_45 20221231 ∧ check_f81f171ae96c_45 20230101 := by
  unfold check_f81f171ae96c_45 reached
  decide

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十八条（节选）　本办法自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_207c37535c43_28 := reached 19971001
theorem rule_207c37535c43_28 (d : Nat) (h : check_207c37535c43_28 d) (later : Nat) (le : d ≤ later) :
    check_207c37535c43_28 later := reached_later h le
example : ¬ check_207c37535c43_28 19970930 ∧ check_207c37535c43_28 19971001 := by
  unfold check_207c37535c43_28 reached
  decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十八条（节选）　本办法自2004年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62a0a78be093_48 := reached 20040401
theorem rule_62a0a78be093_48 (d : Nat) (h : check_62a0a78be093_48 d) (later : Nat) (le : d ≤ later) :
    check_62a0a78be093_48 later := reached_later h le
example : ¬ check_62a0a78be093_48 20040331 ∧ check_62a0a78be093_48 20040401 := by
  unfold check_62a0a78be093_48 reached
  decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5efa481b26e_33 (published day : Nat) := reached published day
theorem rule_e5efa481b26e_33 (published d later : Nat) (h : check_e5efa481b26e_33 published d) (le : d ≤ later) :
    check_e5efa481b26e_33 published later := reached_later h le
example : ¬ check_e5efa481b26e_33 20240229 20240228 := by
  unfold check_e5efa481b26e_33 reached
  decide
example : check_e5efa481b26e_33 20240229 20240229 ∧ check_e5efa481b26e_33 20240229 20240301 := by
  unfold check_e5efa481b26e_33 reached
  decide

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第三十七条（节选）　本办法自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60c3ae8f77e9_37 := reached 20190201
theorem rule_60c3ae8f77e9_37 (d : Nat) (h : check_60c3ae8f77e9_37 d) (later : Nat) (le : d ≤ later) :
    check_60c3ae8f77e9_37 later := reached_later h le
example : ¬ check_60c3ae8f77e9_37 20190131 ∧ check_60c3ae8f77e9_37 20190201 := by
  unfold check_60c3ae8f77e9_37 reached
  decide

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三十五条（节选）　本办法自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e0a6486a30a_35 := reached 20260101
theorem rule_2e0a6486a30a_35 (d : Nat) (h : check_2e0a6486a30a_35 d) (later : Nat) (le : d ≤ later) :
    check_2e0a6486a30a_35 later := reached_later h le
example : ¬ check_2e0a6486a30a_35 20251231 ∧ check_2e0a6486a30a_35 20260101 := by
  unfold check_2e0a6486a30a_35 reached
  decide

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第二十条（节选）　本办法自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_772ad1cc7705_20 := reached 20020301
theorem rule_772ad1cc7705_20 (d : Nat) (h : check_772ad1cc7705_20 d) (later : Nat) (le : d ≤ later) :
    check_772ad1cc7705_20 later := reached_later h le
example : ¬ check_772ad1cc7705_20 20020228 ∧ check_772ad1cc7705_20 20020301 := by
  unfold check_772ad1cc7705_20 reached
  decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三十四条（节选）　本办法自1996年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69b69d4a2061_34 := reached 19961201
theorem rule_69b69d4a2061_34 (d : Nat) (h : check_69b69d4a2061_34 d) (later : Nat) (le : d ≤ later) :
    check_69b69d4a2061_34 later := reached_later h le
example : ¬ check_69b69d4a2061_34 19961130 ∧ check_69b69d4a2061_34 19961201 := by
  unfold check_69b69d4a2061_34 reached
  decide

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十六条（节选）　本办法自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7613982e552a_36 := reached 20150101
theorem rule_7613982e552a_36 (d : Nat) (h : check_7613982e552a_36 d) (later : Nat) (le : d ≤ later) :
    check_7613982e552a_36 later := reached_later h le
example : ¬ check_7613982e552a_36 20141231 ∧ check_7613982e552a_36 20150101 := by
  unfold check_7613982e552a_36 reached
  decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第五十一条（节选）　本办法自2004年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d947b7882b46_51 := reached 20040322
theorem rule_d947b7882b46_51 (d : Nat) (h : check_d947b7882b46_51 d) (later : Nat) (le : d ≤ later) :
    check_d947b7882b46_51 later := reached_later h le
example : ¬ check_d947b7882b46_51 20040321 ∧ check_d947b7882b46_51 20040322 := by
  unfold check_d947b7882b46_51 reached
  decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d566647e2ed_38 (published day : Nat) := reached published day
theorem rule_8d566647e2ed_38 (published d later : Nat) (h : check_8d566647e2ed_38 published d) (le : d ≤ later) :
    check_8d566647e2ed_38 published later := reached_later h le
example : ¬ check_8d566647e2ed_38 20240229 20240228 := by
  unfold check_8d566647e2ed_38 reached
  decide
example : check_8d566647e2ed_38 20240229 20240229 ∧ check_8d566647e2ed_38 20240229 20240301 := by
  unfold check_8d566647e2ed_38 reached
  decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第三十一条（节选）　本办法自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfc8f1578083_31 := reached 20241201
theorem rule_cfc8f1578083_31 (d : Nat) (h : check_cfc8f1578083_31 d) (later : Nat) (le : d ≤ later) :
    check_cfc8f1578083_31 later := reached_later h le
example : ¬ check_cfc8f1578083_31 20241130 ∧ check_cfc8f1578083_31 20241201 := by
  unfold check_cfc8f1578083_31 reached
  decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三十六条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88171c16cdfe_36 := reached 20020101
theorem rule_88171c16cdfe_36 (d : Nat) (h : check_88171c16cdfe_36 d) (later : Nat) (le : d ≤ later) :
    check_88171c16cdfe_36 later := reached_later h le
example : ¬ check_88171c16cdfe_36 20011231 ∧ check_88171c16cdfe_36 20020101 := by
  unfold check_88171c16cdfe_36 reached
  decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f641ea2e23fc_56 (published day : Nat) := reached published day
theorem rule_f641ea2e23fc_56 (published d later : Nat) (h : check_f641ea2e23fc_56 published d) (le : d ≤ later) :
    check_f641ea2e23fc_56 published later := reached_later h le
example : ¬ check_f641ea2e23fc_56 20240229 20240228 := by
  unfold check_f641ea2e23fc_56 reached
  decide
example : check_f641ea2e23fc_56 20240229 20240229 ∧ check_f641ea2e23fc_56 20240229 20240301 := by
  unfold check_f641ea2e23fc_56 reached
  decide

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二十六条（节选）　本办法自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dcaaf31cb32e_26 := reached 20260301
theorem rule_dcaaf31cb32e_26 (d : Nat) (h : check_dcaaf31cb32e_26 d) (later : Nat) (le : d ≤ later) :
    check_dcaaf31cb32e_26 later := reached_later h le
example : ¬ check_dcaaf31cb32e_26 20260228 ∧ check_dcaaf31cb32e_26 20260301 := by
  unfold check_dcaaf31cb32e_26 reached
  decide

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十五条（节选）　本办法自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43547675e9f6_35 := reached 20230201
theorem rule_43547675e9f6_35 (d : Nat) (h : check_43547675e9f6_35 d) (later : Nat) (le : d ≤ later) :
    check_43547675e9f6_35 later := reached_later h le
example : ¬ check_43547675e9f6_35 20230131 ∧ check_43547675e9f6_35 20230201 := by
  unfold check_43547675e9f6_35 reached
  decide

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十八条（节选）　本办法自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc1e13203ac4_28 := reached 20231201
theorem rule_fc1e13203ac4_28 (d : Nat) (h : check_fc1e13203ac4_28 d) (later : Nat) (le : d ≤ later) :
    check_fc1e13203ac4_28 later := reached_later h le
example : ¬ check_fc1e13203ac4_28 20231130 ∧ check_fc1e13203ac4_28 20231201 := by
  unfold check_fc1e13203ac4_28 reached
  decide

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第五十二条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21f3867fc71d_52 := reached 20060101
theorem rule_21f3867fc71d_52 (d : Nat) (h : check_21f3867fc71d_52 d) (later : Nat) (le : d ≤ later) :
    check_21f3867fc71d_52 later := reached_later h le
example : ¬ check_21f3867fc71d_52 20051231 ∧ check_21f3867fc71d_52 20060101 := by
  unfold check_21f3867fc71d_52 reached
  decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十九条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_129b2d25c469_49 := reached 20200901
theorem rule_129b2d25c469_49 (d : Nat) (h : check_129b2d25c469_49 d) (later : Nat) (le : d ≤ later) :
    check_129b2d25c469_49 later := reached_later h le
example : ¬ check_129b2d25c469_49 20200831 ∧ check_129b2d25c469_49 20200901 := by
  unfold check_129b2d25c469_49 reached
  decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第三十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb2a0b9854ef_33 := reached 20200501
theorem rule_eb2a0b9854ef_33 (d : Nat) (h : check_eb2a0b9854ef_33 d) (later : Nat) (le : d ≤ later) :
    check_eb2a0b9854ef_33 later := reached_later h le
example : ¬ check_eb2a0b9854ef_33 20200430 ∧ check_eb2a0b9854ef_33 20200501 := by
  unfold check_eb2a0b9854ef_33 reached
  decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第四十六条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6fb4b4326b4_46 := reached 20100701
theorem rule_a6fb4b4326b4_46 (d : Nat) (h : check_a6fb4b4326b4_46 d) (later : Nat) (le : d ≤ later) :
    check_a6fb4b4326b4_46 later := reached_later h le
example : ¬ check_a6fb4b4326b4_46 20100630 ∧ check_a6fb4b4326b4_46 20100701 := by
  unfold check_a6fb4b4326b4_46 reached
  decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第五十二条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e4076edc1b0_52 := reached 20210301
theorem rule_7e4076edc1b0_52 (d : Nat) (h : check_7e4076edc1b0_52 d) (later : Nat) (le : d ≤ later) :
    check_7e4076edc1b0_52 later := reached_later h le
example : ¬ check_7e4076edc1b0_52 20210228 ∧ check_7e4076edc1b0_52 20210301 := by
  unfold check_7e4076edc1b0_52 reached
  decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第三十六条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49976b2cb930_36 := reached 20141101
theorem rule_49976b2cb930_36 (d : Nat) (h : check_49976b2cb930_36 d) (later : Nat) (le : d ≤ later) :
    check_49976b2cb930_36 later := reached_later h le
example : ¬ check_49976b2cb930_36 20141031 ∧ check_49976b2cb930_36 20141101 := by
  unfold check_49976b2cb930_36 reached
  decide

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第四十九条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9a55d8ca21e_49 := reached 20251201
theorem rule_f9a55d8ca21e_49 (d : Nat) (h : check_f9a55d8ca21e_49 d) (later : Nat) (le : d ≤ later) :
    check_f9a55d8ca21e_49 later := reached_later h le
example : ¬ check_f9a55d8ca21e_49 20251130 ∧ check_f9a55d8ca21e_49 20251201 := by
  unfold check_f9a55d8ca21e_49 reached
  decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十八条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69948308459d_48 := reached 20220301
theorem rule_69948308459d_48 (d : Nat) (h : check_69948308459d_48 d) (later : Nat) (le : d ≤ later) :
    check_69948308459d_48 later := reached_later h le
example : ¬ check_69948308459d_48 20220228 ∧ check_69948308459d_48 20220301 := by
  unfold check_69948308459d_48 reached
  decide

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第四十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66b8747fe55b_44 := reached 20200101
theorem rule_66b8747fe55b_44 (d : Nat) (h : check_66b8747fe55b_44 d) (later : Nat) (le : d ≤ later) :
    check_66b8747fe55b_44 later := reached_later h le
example : ¬ check_66b8747fe55b_44 20191231 ∧ check_66b8747fe55b_44 20200101 := by
  unfold check_66b8747fe55b_44 reached
  decide

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第三十五条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38276d6bed22_35 := reached 20030201
theorem rule_38276d6bed22_35 (d : Nat) (h : check_38276d6bed22_35 d) (later : Nat) (le : d ≤ later) :
    check_38276d6bed22_35 later := reached_later h le
example : ¬ check_38276d6bed22_35 20030131 ∧ check_38276d6bed22_35 20030201 := by
  unfold check_38276d6bed22_35 reached
  decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第三十二条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96c7bb66ac1e_32 := reached 20220601
theorem rule_96c7bb66ac1e_32 (d : Nat) (h : check_96c7bb66ac1e_32 d) (later : Nat) (le : d ≤ later) :
    check_96c7bb66ac1e_32 later := reached_later h le
example : ¬ check_96c7bb66ac1e_32 20220531 ∧ check_96c7bb66ac1e_32 20220601 := by
  unfold check_96c7bb66ac1e_32 reached
  decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第五十四条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_679c8df46a00_54 := reached 20210901
theorem rule_679c8df46a00_54 (d : Nat) (h : check_679c8df46a00_54 d) (later : Nat) (le : d ≤ later) :
    check_679c8df46a00_54 later := reached_later h le
example : ¬ check_679c8df46a00_54 20210831 ∧ check_679c8df46a00_54 20210901 := by
  unfold check_679c8df46a00_54 reached
  decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四十四条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bad1e7055965_44 := reached 20131201
theorem rule_bad1e7055965_44 (d : Nat) (h : check_bad1e7055965_44 d) (later : Nat) (le : d ≤ later) :
    check_bad1e7055965_44 later := reached_later h le
example : ¬ check_bad1e7055965_44 20131130 ∧ check_bad1e7055965_44 20131201 := by
  unfold check_bad1e7055965_44 reached
  decide

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第二十一条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cdf638a6ef6_21 := reached 20210701
theorem rule_9cdf638a6ef6_21 (d : Nat) (h : check_9cdf638a6ef6_21 d) (later : Nat) (le : d ≤ later) :
    check_9cdf638a6ef6_21 later := reached_later h le
example : ¬ check_9cdf638a6ef6_21 20210630 ∧ check_9cdf638a6ef6_21 20210701 := by
  unfold check_9cdf638a6ef6_21 reached
  decide

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第五十二条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37b92f9c4313_52 := reached 20120201
theorem rule_37b92f9c4313_52 (d : Nat) (h : check_37b92f9c4313_52 d) (later : Nat) (le : d ≤ later) :
    check_37b92f9c4313_52 later := reached_later h le
example : ¬ check_37b92f9c4313_52 20120131 ∧ check_37b92f9c4313_52 20120201 := by
  unfold check_37b92f9c4313_52 reached
  decide

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第三十五条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c471251fbd6_35 := reached 20141201
theorem rule_5c471251fbd6_35 (d : Nat) (h : check_5c471251fbd6_35 d) (later : Nat) (le : d ≤ later) :
    check_5c471251fbd6_35 later := reached_later h le
example : ¬ check_5c471251fbd6_35 20141130 ∧ check_5c471251fbd6_35 20141201 := by
  unfold check_5c471251fbd6_35 reached
  decide

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第三十七条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbd810c42320_37 := reached 20071101
theorem rule_bbd810c42320_37 (d : Nat) (h : check_bbd810c42320_37 d) (later : Nat) (le : d ≤ later) :
    check_bbd810c42320_37 later := reached_later h le
example : ¬ check_bbd810c42320_37 20071031 ∧ check_bbd810c42320_37 20071101 := by
  unfold check_bbd810c42320_37 reached
  decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第三十五条（节选）　本条例自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76b96af48ee4_35 := reached 19980901
theorem rule_76b96af48ee4_35 (d : Nat) (h : check_76b96af48ee4_35 d) (later : Nat) (le : d ≤ later) :
    check_76b96af48ee4_35 later := reached_later h le
example : ¬ check_76b96af48ee4_35 19980831 ∧ check_76b96af48ee4_35 19980901 := by
  unfold check_76b96af48ee4_35 reached
  decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第三十六条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c4a1da34f05_36 := reached 20051201
theorem rule_8c4a1da34f05_36 (d : Nat) (h : check_8c4a1da34f05_36 d) (later : Nat) (le : d ≤ later) :
    check_8c4a1da34f05_36 later := reached_later h le
example : ¬ check_8c4a1da34f05_36 20051130 ∧ check_8c4a1da34f05_36 20051201 := by
  unfold check_8c4a1da34f05_36 reached
  decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第四十二条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bca1ff00ceb9_42 := reached 20110101
theorem rule_bca1ff00ceb9_42 (d : Nat) (h : check_bca1ff00ceb9_42 d) (later : Nat) (le : d ≤ later) :
    check_bca1ff00ceb9_42 later := reached_later h le
example : ¬ check_bca1ff00ceb9_42 20101231 ∧ check_bca1ff00ceb9_42 20110101 := by
  unfold check_bca1ff00ceb9_42 reached
  decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第四十九条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ecdabc431c35_49 := reached 20170801
theorem rule_ecdabc431c35_49 (d : Nat) (h : check_ecdabc431c35_49 d) (later : Nat) (le : d ≤ later) :
    check_ecdabc431c35_49 later := reached_later h le
example : ¬ check_ecdabc431c35_49 20170731 ∧ check_ecdabc431c35_49 20170801 := by
  unfold check_ecdabc431c35_49 reached
  decide

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十九条（节选）　本条例自2015年12月4日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c3c4f340eb3_29 := reached 20151204
theorem rule_2c3c4f340eb3_29 (d : Nat) (h : check_2c3c4f340eb3_29 d) (later : Nat) (le : d ≤ later) :
    check_2c3c4f340eb3_29 later := reached_later h le
example : ¬ check_2c3c4f340eb3_29 20151203 ∧ check_2c3c4f340eb3_29 20151204 := by
  unfold check_2c3c4f340eb3_29 reached
  decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第四十条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90df118e1e40_40 := reached 20240701
theorem rule_90df118e1e40_40 (d : Nat) (h : check_90df118e1e40_40 d) (later : Nat) (le : d ≤ later) :
    check_90df118e1e40_40 later := reached_later h le
example : ¬ check_90df118e1e40_40 20240630 ∧ check_90df118e1e40_40 20240701 := by
  unfold check_90df118e1e40_40 reached
  decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cf22a455649_43 := reached 20190101
theorem rule_4cf22a455649_43 (d : Nat) (h : check_4cf22a455649_43 d) (later : Nat) (le : d ≤ later) :
    check_4cf22a455649_43 later := reached_later h le
example : ¬ check_4cf22a455649_43 20181231 ∧ check_4cf22a455649_43 20190101 := by
  unfold check_4cf22a455649_43 reached
  decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第五十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_859254ef0180_51 := reached 20180101
theorem rule_859254ef0180_51 (d : Nat) (h : check_859254ef0180_51 d) (later : Nat) (le : d ≤ later) :
    check_859254ef0180_51 later := reached_later h le
example : ¬ check_859254ef0180_51 20171231 ∧ check_859254ef0180_51 20180101 := by
  unfold check_859254ef0180_51 reached
  decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第五十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5f7a5454c9e_50 := reached 20210301
theorem rule_e5f7a5454c9e_50 (d : Nat) (h : check_e5f7a5454c9e_50 d) (later : Nat) (le : d ≤ later) :
    check_e5f7a5454c9e_50 later := reached_later h le
example : ¬ check_e5f7a5454c9e_50 20210228 ∧ check_e5f7a5454c9e_50 20210301 := by
  unfold check_e5f7a5454c9e_50 reached
  decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十九条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10eb88f5813f_49 := reached 20220501
theorem rule_10eb88f5813f_49 (d : Nat) (h : check_10eb88f5813f_49 d) (later : Nat) (le : d ≤ later) :
    check_10eb88f5813f_49 later := reached_later h le
example : ¬ check_10eb88f5813f_49 20220430 ∧ check_10eb88f5813f_49 20220501 := by
  unfold check_10eb88f5813f_49 reached
  decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第三十六条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bf7acbd44e9_36 := reached 20040501
theorem rule_5bf7acbd44e9_36 (d : Nat) (h : check_5bf7acbd44e9_36 d) (later : Nat) (le : d ≤ later) :
    check_5bf7acbd44e9_36 later := reached_later h le
example : ¬ check_5bf7acbd44e9_36 20040430 ∧ check_5bf7acbd44e9_36 20040501 := by
  unfold check_5bf7acbd44e9_36 reached
  decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第三十一条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_113bc7058f59_31 := reached 20260901
theorem rule_113bc7058f59_31 (d : Nat) (h : check_113bc7058f59_31 d) (later : Nat) (le : d ≤ later) :
    check_113bc7058f59_31 later := reached_later h le
example : ¬ check_113bc7058f59_31 20260831 ∧ check_113bc7058f59_31 20260901 := by
  unfold check_113bc7058f59_31 reached
  decide

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第十二条（节选）　本规定自2022年8月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93a8f2147b5d_12 := reached 20220810
theorem rule_93a8f2147b5d_12 (d : Nat) (h : check_93a8f2147b5d_12 d) (later : Nat) (le : d ≤ later) :
    check_93a8f2147b5d_12 later := reached_later h le
example : ¬ check_93a8f2147b5d_12 20220809 ∧ check_93a8f2147b5d_12 20220810 := by
  unfold check_93a8f2147b5d_12 reached
  decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第五十四条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e62c607305a7_54 := reached 20220101
theorem rule_e62c607305a7_54 (d : Nat) (h : check_e62c607305a7_54 d) (later : Nat) (le : d ≤ later) :
    check_e62c607305a7_54 later := reached_later h le
example : ¬ check_e62c607305a7_54 20211231 ∧ check_e62c607305a7_54 20220101 := by
  unfold check_e62c607305a7_54 reached
  decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第四十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0a440e9a47d_42 := reached 20220101
theorem rule_f0a440e9a47d_42 (d : Nat) (h : check_f0a440e9a47d_42 d) (later : Nat) (le : d ≤ later) :
    check_f0a440e9a47d_42 later := reached_later h le
example : ¬ check_f0a440e9a47d_42 20211231 ∧ check_f0a440e9a47d_42 20220101 := by
  unfold check_f0a440e9a47d_42 reached
  decide

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43e4e6395104_27 := reached 20210101
theorem rule_43e4e6395104_27 (d : Nat) (h : check_43e4e6395104_27 d) (later : Nat) (le : d ≤ later) :
    check_43e4e6395104_27 later := reached_later h le
example : ¬ check_43e4e6395104_27 20201231 ∧ check_43e4e6395104_27 20210101 := by
  unfold check_43e4e6395104_27 reached
  decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第四十九条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbd6fd231906_49 := reached 20151001
theorem rule_bbd6fd231906_49 (d : Nat) (h : check_bbd6fd231906_49 d) (later : Nat) (le : d ≤ later) :
    check_bbd6fd231906_49 later := reached_later h le
example : ¬ check_bbd6fd231906_49 20150930 ∧ check_bbd6fd231906_49 20151001 := by
  unfold check_bbd6fd231906_49 reached
  decide

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第五十五条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b082d3eb167_55 := reached 20200901
theorem rule_2b082d3eb167_55 (d : Nat) (h : check_2b082d3eb167_55 d) (later : Nat) (le : d ≤ later) :
    check_2b082d3eb167_55 later := reached_later h le
example : ¬ check_2b082d3eb167_55 20200831 ∧ check_2b082d3eb167_55 20200901 := by
  unfold check_2b082d3eb167_55 reached
  decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第二十四条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8caffbd33df9_24 := reached 20070501
theorem rule_8caffbd33df9_24 (d : Nat) (h : check_8caffbd33df9_24 d) (later : Nat) (le : d ≤ later) :
    check_8caffbd33df9_24 later := reached_later h le
example : ¬ check_8caffbd33df9_24 20070430 ∧ check_8caffbd33df9_24 20070501 := by
  unfold check_8caffbd33df9_24 reached
  decide

end LocalLaw.Supplement
