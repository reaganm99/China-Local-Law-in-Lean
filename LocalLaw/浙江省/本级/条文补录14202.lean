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

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第五十二条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22d3c53fcb99_52 := reached 20160101
theorem rule_22d3c53fcb99_52 (d : Nat) (h : check_22d3c53fcb99_52 d) (later : Nat) (le : d ≤ later) :
    check_22d3c53fcb99_52 later := reached_later h le
example : ¬ check_22d3c53fcb99_52 20151231 ∧ check_22d3c53fcb99_52 20160101 := by
  unfold check_22d3c53fcb99_52 reached
  decide

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第五十二条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_741d521c1464_52 := reached 20100301
theorem rule_741d521c1464_52 (d : Nat) (h : check_741d521c1464_52 d) (later : Nat) (le : d ≤ later) :
    check_741d521c1464_52 later := reached_later h le
example : ¬ check_741d521c1464_52 20100228 ∧ check_741d521c1464_52 20100301 := by
  unfold check_741d521c1464_52 reached
  decide

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第十四条（节选）　本规定自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd9aa989e981_14 := reached 20020201
theorem rule_dd9aa989e981_14 (d : Nat) (h : check_dd9aa989e981_14 d) (later : Nat) (le : d ≤ later) :
    check_dd9aa989e981_14 later := reached_later h le
example : ¬ check_dd9aa989e981_14 20020131 ∧ check_dd9aa989e981_14 20020201 := by
  unfold check_dd9aa989e981_14 reached
  decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第四十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b4fa6d2f573_42 := reached 20161001
theorem rule_9b4fa6d2f573_42 (d : Nat) (h : check_9b4fa6d2f573_42 d) (later : Nat) (le : d ≤ later) :
    check_9b4fa6d2f573_42 later := reached_later h le
example : ¬ check_9b4fa6d2f573_42 20160930 ∧ check_9b4fa6d2f573_42 20161001 := by
  unfold check_9b4fa6d2f573_42 reached
  decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第四十一条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0174035763a_41 := reached 20181201
theorem rule_a0174035763a_41 (d : Nat) (h : check_a0174035763a_41 d) (later : Nat) (le : d ≤ later) :
    check_a0174035763a_41 later := reached_later h le
example : ¬ check_a0174035763a_41 20181130 ∧ check_a0174035763a_41 20181201 := by
  unfold check_a0174035763a_41 reached
  decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四十四条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1987789056d3_44 := reached 20051201
theorem rule_1987789056d3_44 (d : Nat) (h : check_1987789056d3_44 d) (later : Nat) (le : d ≤ later) :
    check_1987789056d3_44 later := reached_later h le
example : ¬ check_1987789056d3_44 20051130 ∧ check_1987789056d3_44 20051201 := by
  unfold check_1987789056d3_44 reached
  decide

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d62b7261030a_36 (published day : Nat) := reached published day
theorem rule_d62b7261030a_36 (published d later : Nat) (h : check_d62b7261030a_36 published d) (le : d ≤ later) :
    check_d62b7261030a_36 published later := reached_later h le
example : ¬ check_d62b7261030a_36 20240229 20240228 := by
  unfold check_d62b7261030a_36 reached
  decide
example : check_d62b7261030a_36 20240229 20240229 ∧ check_d62b7261030a_36 20240229 20240301 := by
  unfold check_d62b7261030a_36 reached
  decide

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第二十二条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3cb0d9b003f_22 := reached 20070101
theorem rule_e3cb0d9b003f_22 (d : Nat) (h : check_e3cb0d9b003f_22 d) (later : Nat) (le : d ≤ later) :
    check_e3cb0d9b003f_22 later := reached_later h le
example : ¬ check_e3cb0d9b003f_22 20061231 ∧ check_e3cb0d9b003f_22 20070101 := by
  unfold check_e3cb0d9b003f_22 reached
  decide

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第三十一条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17a953c60732_31 := reached 20060101
theorem rule_17a953c60732_31 (d : Nat) (h : check_17a953c60732_31 d) (later : Nat) (le : d ≤ later) :
    check_17a953c60732_31 later := reached_later h le
example : ¬ check_17a953c60732_31 20051231 ∧ check_17a953c60732_31 20060101 := by
  unfold check_17a953c60732_31 reached
  decide

/- 《浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a
原文节选
第五条（节选）　本规定自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8df2c8b4fc3_5 := reached 20130701
theorem rule_b8df2c8b4fc3_5 (d : Nat) (h : check_b8df2c8b4fc3_5 d) (later : Nat) (le : d ≤ later) :
    check_b8df2c8b4fc3_5 later := reached_later h le
example : ¬ check_b8df2c8b4fc3_5 20130630 ∧ check_b8df2c8b4fc3_5 20130701 := by
  unfold check_b8df2c8b4fc3_5 reached
  decide

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47248d851c8c_47 (published day : Nat) := reached published day
theorem rule_47248d851c8c_47 (published d later : Nat) (h : check_47248d851c8c_47 published d) (le : d ≤ later) :
    check_47248d851c8c_47 published later := reached_later h le
example : ¬ check_47248d851c8c_47 20240229 20240228 := by
  unfold check_47248d851c8c_47 reached
  decide
example : check_47248d851c8c_47 20240229 20240229 ∧ check_47248d851c8c_47 20240229 20240301 := by
  unfold check_47248d851c8c_47 reached
  decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c378060d1ceb_74 (published day : Nat) := reached published day
theorem rule_c378060d1ceb_74 (published d later : Nat) (h : check_c378060d1ceb_74 published d) (le : d ≤ later) :
    check_c378060d1ceb_74 published later := reached_later h le
example : ¬ check_c378060d1ceb_74 20240229 20240228 := by
  unfold check_c378060d1ceb_74 reached
  decide
example : check_c378060d1ceb_74 20240229 20240229 ∧ check_c378060d1ceb_74 20240229 20240301 := by
  unfold check_c378060d1ceb_74 reached
  decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第三十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f86e7cb33047_38 := reached 20140101
theorem rule_f86e7cb33047_38 (d : Nat) (h : check_f86e7cb33047_38 d) (later : Nat) (le : d ≤ later) :
    check_f86e7cb33047_38 later := reached_later h le
example : ¬ check_f86e7cb33047_38 20131231 ∧ check_f86e7cb33047_38 20140101 := by
  unfold check_f86e7cb33047_38 reached
  decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十九条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bce3ffa604a_39 := reached 20101001
theorem rule_4bce3ffa604a_39 (d : Nat) (h : check_4bce3ffa604a_39 d) (later : Nat) (le : d ≤ later) :
    check_4bce3ffa604a_39 later := reached_later h le
example : ¬ check_4bce3ffa604a_39 20100930 ∧ check_4bce3ffa604a_39 20101001 := by
  unfold check_4bce3ffa604a_39 reached
  decide

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第六十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11feac31dc92_65 := reached 20230301
theorem rule_11feac31dc92_65 (d : Nat) (h : check_11feac31dc92_65 d) (later : Nat) (le : d ≤ later) :
    check_11feac31dc92_65 later := reached_later h le
example : ¬ check_11feac31dc92_65 20230228 ∧ check_11feac31dc92_65 20230301 := by
  unfold check_11feac31dc92_65 reached
  decide

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十九条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfafabc849dc_29 := reached 20100101
theorem rule_dfafabc849dc_29 (d : Nat) (h : check_dfafabc849dc_29 d) (later : Nat) (le : d ≤ later) :
    check_dfafabc849dc_29 later := reached_later h le
example : ¬ check_dfafabc849dc_29 20091231 ∧ check_dfafabc849dc_29 20100101 := by
  unfold check_dfafabc849dc_29 reached
  decide

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十八条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ba7229fe39b_48 := reached 20171001
theorem rule_5ba7229fe39b_48 (d : Nat) (h : check_5ba7229fe39b_48 d) (later : Nat) (le : d ≤ later) :
    check_5ba7229fe39b_48 later := reached_later h le
example : ¬ check_5ba7229fe39b_48 20170930 ∧ check_5ba7229fe39b_48 20171001 := by
  unfold check_5ba7229fe39b_48 reached
  decide

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6b96dfa6709_66 := reached 20240501
theorem rule_e6b96dfa6709_66 (d : Nat) (h : check_e6b96dfa6709_66 d) (later : Nat) (le : d ≤ later) :
    check_e6b96dfa6709_66 later := reached_later h le
example : ¬ check_e6b96dfa6709_66 20240430 ∧ check_e6b96dfa6709_66 20240501 := by
  unfold check_e6b96dfa6709_66 reached
  decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第四十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7d210d21da6_45 := reached 20080101
theorem rule_b7d210d21da6_45 (d : Nat) (h : check_b7d210d21da6_45 d) (later : Nat) (le : d ≤ later) :
    check_b7d210d21da6_45 later := reached_later h le
example : ¬ check_b7d210d21da6_45 20071231 ∧ check_b7d210d21da6_45 20080101 := by
  unfold check_b7d210d21da6_45 reached
  decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第五十一条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45e0a4ea979f_51 := reached 20220301
theorem rule_45e0a4ea979f_51 (d : Nat) (h : check_45e0a4ea979f_51 d) (later : Nat) (le : d ≤ later) :
    check_45e0a4ea979f_51 later := reached_later h le
example : ¬ check_45e0a4ea979f_51 20220228 ∧ check_45e0a4ea979f_51 20220301 := by
  unfold check_45e0a4ea979f_51 reached
  decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第二十八条（节选）　本条例自2018年3月12日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2aee70f4b30d_28 := reached 20180312
theorem rule_2aee70f4b30d_28 (d : Nat) (h : check_2aee70f4b30d_28 d) (later : Nat) (le : d ≤ later) :
    check_2aee70f4b30d_28 later := reached_later h le
example : ¬ check_2aee70f4b30d_28 20180311 ∧ check_2aee70f4b30d_28 20180312 := by
  unfold check_2aee70f4b30d_28 reached
  decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第六十一条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d18ec3078464_61 := reached 20200901
theorem rule_d18ec3078464_61 (d : Nat) (h : check_d18ec3078464_61 d) (later : Nat) (le : d ≤ later) :
    check_d18ec3078464_61 later := reached_later h le
example : ¬ check_d18ec3078464_61 20200831 ∧ check_d18ec3078464_61 20200901 := by
  unfold check_d18ec3078464_61 reached
  decide

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第四十五条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a49a5e793ab8_45 := reached 20121001
theorem rule_a49a5e793ab8_45 (d : Nat) (h : check_a49a5e793ab8_45 d) (later : Nat) (le : d ≤ later) :
    check_a49a5e793ab8_45 later := reached_later h le
example : ¬ check_a49a5e793ab8_45 20120930 ∧ check_a49a5e793ab8_45 20121001 := by
  unfold check_a49a5e793ab8_45 reached
  decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第三十六条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4523d33a27a3_36 := reached 20170501
theorem rule_4523d33a27a3_36 (d : Nat) (h : check_4523d33a27a3_36 d) (later : Nat) (le : d ≤ later) :
    check_4523d33a27a3_36 later := reached_later h le
example : ¬ check_4523d33a27a3_36 20170430 ∧ check_4523d33a27a3_36 20170501 := by
  unfold check_4523d33a27a3_36 reached
  decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第五十三条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d5bd3105c82_53 := reached 20160501
theorem rule_5d5bd3105c82_53 (d : Nat) (h : check_5d5bd3105c82_53 d) (later : Nat) (le : d ≤ later) :
    check_5d5bd3105c82_53 later := reached_later h le
example : ¬ check_5d5bd3105c82_53 20160430 ∧ check_5d5bd3105c82_53 20160501 := by
  unfold check_5d5bd3105c82_53 reached
  decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二十四条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f538e7242cf_24 := reached 20050101
theorem rule_8f538e7242cf_24 (d : Nat) (h : check_8f538e7242cf_24 d) (later : Nat) (le : d ≤ later) :
    check_8f538e7242cf_24 later := reached_later h le
example : ¬ check_8f538e7242cf_24 20041231 ∧ check_8f538e7242cf_24 20050101 := by
  unfold check_8f538e7242cf_24 reached
  decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四十八条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab03911eb670_48 := reached 20160101
theorem rule_ab03911eb670_48 (d : Nat) (h : check_ab03911eb670_48 d) (later : Nat) (le : d ≤ later) :
    check_ab03911eb670_48 later := reached_later h le
example : ¬ check_ab03911eb670_48 20151231 ∧ check_ab03911eb670_48 20160101 := by
  unfold check_ab03911eb670_48 reached
  decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第四十二条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dd90267e2bc_42 := reached 20050701
theorem rule_6dd90267e2bc_42 (d : Nat) (h : check_6dd90267e2bc_42 d) (later : Nat) (le : d ≤ later) :
    check_6dd90267e2bc_42 later := reached_later h le
example : ¬ check_6dd90267e2bc_42 20050630 ∧ check_6dd90267e2bc_42 20050701 := by
  unfold check_6dd90267e2bc_42 reached
  decide

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第二十四条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e8ccd247d08_24 := reached 20041001
theorem rule_2e8ccd247d08_24 (d : Nat) (h : check_2e8ccd247d08_24 d) (later : Nat) (le : d ≤ later) :
    check_2e8ccd247d08_24 later := reached_later h le
example : ¬ check_2e8ccd247d08_24 20040930 ∧ check_2e8ccd247d08_24 20041001 := by
  unfold check_2e8ccd247d08_24 reached
  decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第二十四条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c28bcea0a3d9_24 := reached 19961001
theorem rule_c28bcea0a3d9_24 (d : Nat) (h : check_c28bcea0a3d9_24 d) (later : Nat) (le : d ≤ later) :
    check_c28bcea0a3d9_24 later := reached_later h le
example : ¬ check_c28bcea0a3d9_24 19960930 ∧ check_c28bcea0a3d9_24 19961001 := by
  unfold check_c28bcea0a3d9_24 reached
  decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第五十二条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40b7dda35bc5_52 := reached 20121201
theorem rule_40b7dda35bc5_52 (d : Nat) (h : check_40b7dda35bc5_52 d) (later : Nat) (le : d ≤ later) :
    check_40b7dda35bc5_52 later := reached_later h le
example : ¬ check_40b7dda35bc5_52 20121130 ∧ check_40b7dda35bc5_52 20121201 := by
  unfold check_40b7dda35bc5_52 reached
  decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第六十二条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ec180083ac7_62 (published day : Nat) := reached published day
theorem rule_9ec180083ac7_62 (published d later : Nat) (h : check_9ec180083ac7_62 published d) (le : d ≤ later) :
    check_9ec180083ac7_62 published later := reached_later h le
example : ¬ check_9ec180083ac7_62 20240229 20240228 := by
  unfold check_9ec180083ac7_62 reached
  decide
example : check_9ec180083ac7_62 20240229 20240229 ∧ check_9ec180083ac7_62 20240229 20240301 := by
  unfold check_9ec180083ac7_62 reached
  decide

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第二十五条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2df6c33edfb3_25 := reached 20010301
theorem rule_2df6c33edfb3_25 (d : Nat) (h : check_2df6c33edfb3_25 d) (later : Nat) (le : d ≤ later) :
    check_2df6c33edfb3_25 later := reached_later h le
example : ¬ check_2df6c33edfb3_25 20010228 ∧ check_2df6c33edfb3_25 20010301 := by
  unfold check_2df6c33edfb3_25 reached
  decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第三十二条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72fef06329bb_32 := reached 20221001
theorem rule_72fef06329bb_32 (d : Nat) (h : check_72fef06329bb_32 d) (later : Nat) (le : d ≤ later) :
    check_72fef06329bb_32 later := reached_later h le
example : ¬ check_72fef06329bb_32 20220930 ∧ check_72fef06329bb_32 20221001 := by
  unfold check_72fef06329bb_32 reached
  decide

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第四十一条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1a3141355f3_41 := reached 20121001
theorem rule_b1a3141355f3_41 (d : Nat) (h : check_b1a3141355f3_41 d) (later : Nat) (le : d ≤ later) :
    check_b1a3141355f3_41 later := reached_later h le
example : ¬ check_b1a3141355f3_41 20120930 ∧ check_b1a3141355f3_41 20121001 := by
  unfold check_b1a3141355f3_41 reached
  decide

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第三十条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68e78f9bb642_30 := reached 20171201
theorem rule_68e78f9bb642_30 (d : Nat) (h : check_68e78f9bb642_30 d) (later : Nat) (le : d ≤ later) :
    check_68e78f9bb642_30 later := reached_later h le
example : ¬ check_68e78f9bb642_30 20171130 ∧ check_68e78f9bb642_30 20171201 := by
  unfold check_68e78f9bb642_30 reached
  decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第五十二条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4ea9ff0f7c0_52 := reached 20091001
theorem rule_e4ea9ff0f7c0_52 (d : Nat) (h : check_e4ea9ff0f7c0_52 d) (later : Nat) (le : d ≤ later) :
    check_e4ea9ff0f7c0_52 later := reached_later h le
example : ¬ check_e4ea9ff0f7c0_52 20090930 ∧ check_e4ea9ff0f7c0_52 20091001 := by
  unfold check_e4ea9ff0f7c0_52 reached
  decide

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第二十二条（节选）　本规定自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c66e5e410a9_22 := reached 20180901
theorem rule_3c66e5e410a9_22 (d : Nat) (h : check_3c66e5e410a9_22 d) (later : Nat) (le : d ≤ later) :
    check_3c66e5e410a9_22 later := reached_later h le
example : ¬ check_3c66e5e410a9_22 20180831 ∧ check_3c66e5e410a9_22 20180901 := by
  unfold check_3c66e5e410a9_22 reached
  decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第二十四条（节选）　本规定自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_268cbc456468_24 := reached 20021001
theorem rule_268cbc456468_24 (d : Nat) (h : check_268cbc456468_24 d) (later : Nat) (le : d ≤ later) :
    check_268cbc456468_24 later := reached_later h le
example : ¬ check_268cbc456468_24 20020930 ∧ check_268cbc456468_24 20021001 := by
  unfold check_268cbc456468_24 reached
  decide

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第三十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_847150fa57fb_34 := reached 20221001
theorem rule_847150fa57fb_34 (d : Nat) (h : check_847150fa57fb_34 d) (later : Nat) (le : d ≤ later) :
    check_847150fa57fb_34 later := reached_later h le
example : ¬ check_847150fa57fb_34 20220930 ∧ check_847150fa57fb_34 20221001 := by
  unfold check_847150fa57fb_34 reached
  decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第六十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_309bb9be6370_67 := reached 20230101
theorem rule_309bb9be6370_67 (d : Nat) (h : check_309bb9be6370_67 d) (later : Nat) (le : d ≤ later) :
    check_309bb9be6370_67 later := reached_later h le
example : ¬ check_309bb9be6370_67 20221231 ∧ check_309bb9be6370_67 20230101 := by
  unfold check_309bb9be6370_67 reached
  decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第八十二条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60cad60d0f0b_82 := reached 20250101
theorem rule_60cad60d0f0b_82 (d : Nat) (h : check_60cad60d0f0b_82 d) (later : Nat) (le : d ≤ later) :
    check_60cad60d0f0b_82 later := reached_later h le
example : ¬ check_60cad60d0f0b_82 20241231 ∧ check_60cad60d0f0b_82 20250101 := by
  unfold check_60cad60d0f0b_82 reached
  decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十九条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_384a6841e707_39 := reached 20141001
theorem rule_384a6841e707_39 (d : Nat) (h : check_384a6841e707_39 d) (later : Nat) (le : d ≤ later) :
    check_384a6841e707_39 later := reached_later h le
example : ¬ check_384a6841e707_39 20140930 ∧ check_384a6841e707_39 20141001 := by
  unfold check_384a6841e707_39 reached
  decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第四十一条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c33a0f57465_41 := reached 20150101
theorem rule_0c33a0f57465_41 (d : Nat) (h : check_0c33a0f57465_41 d) (later : Nat) (le : d ≤ later) :
    check_0c33a0f57465_41 later := reached_later h le
example : ¬ check_0c33a0f57465_41 20141231 ∧ check_0c33a0f57465_41 20150101 := by
  unfold check_0c33a0f57465_41 reached
  decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第四十条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_148161758c79_40 := reached 19970101
theorem rule_148161758c79_40 (d : Nat) (h : check_148161758c79_40 d) (later : Nat) (le : d ≤ later) :
    check_148161758c79_40 later := reached_later h le
example : ¬ check_148161758c79_40 19961231 ∧ check_148161758c79_40 19970101 := by
  unfold check_148161758c79_40 reached
  decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第七十一条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e17812b3f9ad_71 := reached 20211101
theorem rule_e17812b3f9ad_71 (d : Nat) (h : check_e17812b3f9ad_71 d) (later : Nat) (le : d ≤ later) :
    check_e17812b3f9ad_71 later := reached_later h le
example : ¬ check_e17812b3f9ad_71 20211031 ∧ check_e17812b3f9ad_71 20211101 := by
  unfold check_e17812b3f9ad_71 reached
  decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十六条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c36d7bfedabb_96 := reached 20010301
theorem rule_c36d7bfedabb_96 (d : Nat) (h : check_c36d7bfedabb_96 d) (later : Nat) (le : d ≤ later) :
    check_c36d7bfedabb_96 later := reached_later h le
example : ¬ check_c36d7bfedabb_96 20010228 ∧ check_c36d7bfedabb_96 20010301 := by
  unfold check_c36d7bfedabb_96 reached
  decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十七条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae19cd47572f_47 := reached 20100301
theorem rule_ae19cd47572f_47 (d : Nat) (h : check_ae19cd47572f_47 d) (later : Nat) (le : d ≤ later) :
    check_ae19cd47572f_47 later := reached_later h le
example : ¬ check_ae19cd47572f_47 20100228 ∧ check_ae19cd47572f_47 20100301 := by
  unfold check_ae19cd47572f_47 reached
  decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十七条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d2c6d399ac6_47 := reached 20090101
theorem rule_6d2c6d399ac6_47 (d : Nat) (h : check_6d2c6d399ac6_47 d) (later : Nat) (le : d ≤ later) :
    check_6d2c6d399ac6_47 later := reached_later h le
example : ¬ check_6d2c6d399ac6_47 20081231 ∧ check_6d2c6d399ac6_47 20090101 := by
  unfold check_6d2c6d399ac6_47 reached
  decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第三十二条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13650b78b3d6_32 := reached 20180501
theorem rule_13650b78b3d6_32 (d : Nat) (h : check_13650b78b3d6_32 d) (later : Nat) (le : d ≤ later) :
    check_13650b78b3d6_32 later := reached_later h le
example : ¬ check_13650b78b3d6_32 20180430 ∧ check_13650b78b3d6_32 20180501 := by
  unfold check_13650b78b3d6_32 reached
  decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第十九条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3076c6bc4a3_19 := reached 20021201
theorem rule_f3076c6bc4a3_19 (d : Nat) (h : check_f3076c6bc4a3_19 d) (later : Nat) (le : d ≤ later) :
    check_f3076c6bc4a3_19 later := reached_later h le
example : ¬ check_f3076c6bc4a3_19 20021130 ∧ check_f3076c6bc4a3_19 20021201 := by
  unfold check_f3076c6bc4a3_19 reached
  decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第六十四条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54f0da2e9810_64 := reached 20160701
theorem rule_54f0da2e9810_64 (d : Nat) (h : check_54f0da2e9810_64 d) (later : Nat) (le : d ≤ later) :
    check_54f0da2e9810_64 later := reached_later h le
example : ¬ check_54f0da2e9810_64 20160630 ∧ check_54f0da2e9810_64 20160701 := by
  unfold check_54f0da2e9810_64 reached
  decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第四十四条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42b2993ab379_44 := reached 20040101
theorem rule_42b2993ab379_44 (d : Nat) (h : check_42b2993ab379_44 d) (later : Nat) (le : d ≤ later) :
    check_42b2993ab379_44 later := reached_later h le
example : ¬ check_42b2993ab379_44 20031231 ∧ check_42b2993ab379_44 20040101 := by
  unfold check_42b2993ab379_44 reached
  decide

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十九条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5c2b52a8d2a_49 := reached 20260901
theorem rule_a5c2b52a8d2a_49 (d : Nat) (h : check_a5c2b52a8d2a_49 d) (later : Nat) (le : d ≤ later) :
    check_a5c2b52a8d2a_49 later := reached_later h le
example : ¬ check_a5c2b52a8d2a_49 20260831 ∧ check_a5c2b52a8d2a_49 20260901 := by
  unfold check_a5c2b52a8d2a_49 reached
  decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第三十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c32c259efb03_35 (published day : Nat) := reached published day
theorem rule_c32c259efb03_35 (published d later : Nat) (h : check_c32c259efb03_35 published d) (le : d ≤ later) :
    check_c32c259efb03_35 published later := reached_later h le
example : ¬ check_c32c259efb03_35 20240229 20240228 := by
  unfold check_c32c259efb03_35 reached
  decide
example : check_c32c259efb03_35 20240229 20240229 ∧ check_c32c259efb03_35 20240229 20240301 := by
  unfold check_c32c259efb03_35 reached
  decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第四十三条（节选）　本办法自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0cabe18ee21_43 := reached 20020901
theorem rule_f0cabe18ee21_43 (d : Nat) (h : check_f0cabe18ee21_43 d) (later : Nat) (le : d ≤ later) :
    check_f0cabe18ee21_43 later := reached_later h le
example : ¬ check_f0cabe18ee21_43 20020831 ∧ check_f0cabe18ee21_43 20020901 := by
  unfold check_f0cabe18ee21_43 reached
  decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第五十三条（节选）　本办法自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_476f77a6b93b_53 := reached 20121101
theorem rule_476f77a6b93b_53 (d : Nat) (h : check_476f77a6b93b_53 d) (later : Nat) (le : d ≤ later) :
    check_476f77a6b93b_53 later := reached_later h le
example : ¬ check_476f77a6b93b_53 20121031 ∧ check_476f77a6b93b_53 20121101 := by
  unfold check_476f77a6b93b_53 reached
  decide

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f05d2daff2d5_37 (published day : Nat) := reached published day
theorem rule_f05d2daff2d5_37 (published d later : Nat) (h : check_f05d2daff2d5_37 published d) (le : d ≤ later) :
    check_f05d2daff2d5_37 published later := reached_later h le
example : ¬ check_f05d2daff2d5_37 20240229 20240228 := by
  unfold check_f05d2daff2d5_37 reached
  decide
example : check_f05d2daff2d5_37 20240229 20240229 ∧ check_f05d2daff2d5_37 20240229 20240301 := by
  unfold check_f05d2daff2d5_37 reached
  decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第五十五条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_368ae3638870_55 := reached 20070101
theorem rule_368ae3638870_55 (d : Nat) (h : check_368ae3638870_55 d) (later : Nat) (le : d ≤ later) :
    check_368ae3638870_55 later := reached_later h le
example : ¬ check_368ae3638870_55 20061231 ∧ check_368ae3638870_55 20070101 := by
  unfold check_368ae3638870_55 reached
  decide

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第五十条（节选）　本办法自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_685ed0246023_50 := reached 20021001
theorem rule_685ed0246023_50 (d : Nat) (h : check_685ed0246023_50 d) (later : Nat) (le : d ≤ later) :
    check_685ed0246023_50 later := reached_later h le
example : ¬ check_685ed0246023_50 20020930 ∧ check_685ed0246023_50 20021001 := by
  unfold check_685ed0246023_50 reached
  decide

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第三十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_964c4b0f9b44_30 (published day : Nat) := reached published day
theorem rule_964c4b0f9b44_30 (published d later : Nat) (h : check_964c4b0f9b44_30 published d) (le : d ≤ later) :
    check_964c4b0f9b44_30 published later := reached_later h le
example : ¬ check_964c4b0f9b44_30 20240229 20240228 := by
  unfold check_964c4b0f9b44_30 reached
  decide
example : check_964c4b0f9b44_30 20240229 20240229 ∧ check_964c4b0f9b44_30 20240229 20240301 := by
  unfold check_964c4b0f9b44_30 reached
  decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第三十七条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d33ab4920b9_37 := reached 20190101
theorem rule_1d33ab4920b9_37 (d : Nat) (h : check_1d33ab4920b9_37 d) (later : Nat) (le : d ≤ later) :
    check_1d33ab4920b9_37 later := reached_later h le
example : ¬ check_1d33ab4920b9_37 20181231 ∧ check_1d33ab4920b9_37 20190101 := by
  unfold check_1d33ab4920b9_37 reached
  decide

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第二十一条（节选）　本办法自1997年9月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8862429a8bcc_21 := reached 19970910
theorem rule_8862429a8bcc_21 (d : Nat) (h : check_8862429a8bcc_21 d) (later : Nat) (le : d ≤ later) :
    check_8862429a8bcc_21 later := reached_later h le
example : ¬ check_8862429a8bcc_21 19970909 ∧ check_8862429a8bcc_21 19970910 := by
  unfold check_8862429a8bcc_21 reached
  decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十八条（节选）　本办法自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d911870738d1_48 := reached 20120701
theorem rule_d911870738d1_48 (d : Nat) (h : check_d911870738d1_48 d) (later : Nat) (le : d ≤ later) :
    check_d911870738d1_48 later := reached_later h le
example : ¬ check_d911870738d1_48 20120630 ∧ check_d911870738d1_48 20120701 := by
  unfold check_d911870738d1_48 reached
  decide

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十九条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_652dc64df345_29 := reached 20140101
theorem rule_652dc64df345_29 (d : Nat) (h : check_652dc64df345_29 d) (later : Nat) (le : d ≤ later) :
    check_652dc64df345_29 later := reached_later h le
example : ¬ check_652dc64df345_29 20131231 ∧ check_652dc64df345_29 20140101 := by
  unfold check_652dc64df345_29 reached
  decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十八条（节选）　本办法自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_faaa796157c7_48 := reached 19960101
theorem rule_faaa796157c7_48 (d : Nat) (h : check_faaa796157c7_48 d) (later : Nat) (le : d ≤ later) :
    check_faaa796157c7_48 later := reached_later h le
example : ¬ check_faaa796157c7_48 19951231 ∧ check_faaa796157c7_48 19960101 := by
  unfold check_faaa796157c7_48 reached
  decide

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a606f180ae58_36 (published day : Nat) := reached published day
theorem rule_a606f180ae58_36 (published d later : Nat) (h : check_a606f180ae58_36 published d) (le : d ≤ later) :
    check_a606f180ae58_36 published later := reached_later h le
example : ¬ check_a606f180ae58_36 20240229 20240228 := by
  unfold check_a606f180ae58_36 reached
  decide
example : check_a606f180ae58_36 20240229 20240229 ∧ check_a606f180ae58_36 20240229 20240301 := by
  unfold check_a606f180ae58_36 reached
  decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第五十三条（节选）　本办法自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8c53797ea94_53 := reached 20110901
theorem rule_c8c53797ea94_53 (d : Nat) (h : check_c8c53797ea94_53 d) (later : Nat) (le : d ≤ later) :
    check_c8c53797ea94_53 later := reached_later h le
example : ¬ check_c8c53797ea94_53 20110831 ∧ check_c8c53797ea94_53 20110901 := by
  unfold check_c8c53797ea94_53 reached
  decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十五条（节选）　本办法自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8466f6c8c5a3_95 := reached 20060601
theorem rule_8466f6c8c5a3_95 (d : Nat) (h : check_8466f6c8c5a3_95 d) (later : Nat) (le : d ≤ later) :
    check_8466f6c8c5a3_95 later := reached_later h le
example : ¬ check_8466f6c8c5a3_95 20060531 ∧ check_8466f6c8c5a3_95 20060601 := by
  unfold check_8466f6c8c5a3_95 reached
  decide

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第四十三条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adda88e9c657_43 := reached 20160701
theorem rule_adda88e9c657_43 (d : Nat) (h : check_adda88e9c657_43 d) (later : Nat) (le : d ≤ later) :
    check_adda88e9c657_43 later := reached_later h le
example : ¬ check_adda88e9c657_43 20160630 ∧ check_adda88e9c657_43 20160701 := by
  unfold check_adda88e9c657_43 reached
  decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第三十三条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27b8b8410cb3_33 := reached 20161201
theorem rule_27b8b8410cb3_33 (d : Nat) (h : check_27b8b8410cb3_33 d) (later : Nat) (le : d ≤ later) :
    check_27b8b8410cb3_33 later := reached_later h le
example : ¬ check_27b8b8410cb3_33 20161130 ∧ check_27b8b8410cb3_33 20161201 := by
  unfold check_27b8b8410cb3_33 reached
  decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第四十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01e6c2befb13_40 := reached 20180101
theorem rule_01e6c2befb13_40 (d : Nat) (h : check_01e6c2befb13_40 d) (later : Nat) (le : d ≤ later) :
    check_01e6c2befb13_40 later := reached_later h le
example : ¬ check_01e6c2befb13_40 20171231 ∧ check_01e6c2befb13_40 20180101 := by
  unfold check_01e6c2befb13_40 reached
  decide

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第六十六条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_444d655d7443_66 := reached 20230701
theorem rule_444d655d7443_66 (d : Nat) (h : check_444d655d7443_66 d) (later : Nat) (le : d ≤ later) :
    check_444d655d7443_66 later := reached_later h le
example : ¬ check_444d655d7443_66 20230630 ∧ check_444d655d7443_66 20230701 := by
  unfold check_444d655d7443_66 reached
  decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十七条（节选）　本条例自1997年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_572cf33c114c_47 := reached 19970801
theorem rule_572cf33c114c_47 (d : Nat) (h : check_572cf33c114c_47 d) (later : Nat) (le : d ≤ later) :
    check_572cf33c114c_47 later := reached_later h le
example : ¬ check_572cf33c114c_47 19970731 ∧ check_572cf33c114c_47 19970801 := by
  unfold check_572cf33c114c_47 reached
  decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1f575bc8621_48 (published day : Nat) := reached published day
theorem rule_f1f575bc8621_48 (published d later : Nat) (h : check_f1f575bc8621_48 published d) (le : d ≤ later) :
    check_f1f575bc8621_48 published later := reached_later h le
example : ¬ check_f1f575bc8621_48 20240229 20240228 := by
  unfold check_f1f575bc8621_48 reached
  decide
example : check_f1f575bc8621_48 20240229 20240229 ∧ check_f1f575bc8621_48 20240229 20240301 := by
  unfold check_f1f575bc8621_48 reached
  decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a4dde59e5ff_44 (published day : Nat) := reached published day
theorem rule_9a4dde59e5ff_44 (published d later : Nat) (h : check_9a4dde59e5ff_44 published d) (le : d ≤ later) :
    check_9a4dde59e5ff_44 published later := reached_later h le
example : ¬ check_9a4dde59e5ff_44 20240229 20240228 := by
  unfold check_9a4dde59e5ff_44 reached
  decide
example : check_9a4dde59e5ff_44 20240229 20240229 ∧ check_9a4dde59e5ff_44 20240229 20240301 := by
  unfold check_9a4dde59e5ff_44 reached
  decide

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ef5f872e704_43 (published day : Nat) := reached published day
theorem rule_8ef5f872e704_43 (published d later : Nat) (h : check_8ef5f872e704_43 published d) (le : d ≤ later) :
    check_8ef5f872e704_43 published later := reached_later h le
example : ¬ check_8ef5f872e704_43 20240229 20240228 := by
  unfold check_8ef5f872e704_43 reached
  decide
example : check_8ef5f872e704_43 20240229 20240229 ∧ check_8ef5f872e704_43 20240229 20240301 := by
  unfold check_8ef5f872e704_43 reached
  decide

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第三十六条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c1378a6bab0_36 := reached 20260701
theorem rule_5c1378a6bab0_36 (d : Nat) (h : check_5c1378a6bab0_36 d) (later : Nat) (le : d ≤ later) :
    check_5c1378a6bab0_36 later := reached_later h le
example : ¬ check_5c1378a6bab0_36 20260630 ∧ check_5c1378a6bab0_36 20260701 := by
  unfold check_5c1378a6bab0_36 reached
  decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第四十六条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_639556777e20_46 := reached 20041201
theorem rule_639556777e20_46 (d : Nat) (h : check_639556777e20_46 d) (later : Nat) (le : d ≤ later) :
    check_639556777e20_46 later := reached_later h le
example : ¬ check_639556777e20_46 20041130 ∧ check_639556777e20_46 20041201 := by
  unfold check_639556777e20_46 reached
  decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第四十六条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3386188d33d6_46 := reached 20170901
theorem rule_3386188d33d6_46 (d : Nat) (h : check_3386188d33d6_46 d) (later : Nat) (le : d ≤ later) :
    check_3386188d33d6_46 later := reached_later h le
example : ¬ check_3386188d33d6_46 20170831 ∧ check_3386188d33d6_46 20170901 := by
  unfold check_3386188d33d6_46 reached
  decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二十八条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab5d506e1e08_28 := reached 20041101
theorem rule_ab5d506e1e08_28 (d : Nat) (h : check_ab5d506e1e08_28 d) (later : Nat) (le : d ≤ later) :
    check_ab5d506e1e08_28 later := reached_later h le
example : ¬ check_ab5d506e1e08_28 20041031 ∧ check_ab5d506e1e08_28 20041101 := by
  unfold check_ab5d506e1e08_28 reached
  decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第四十一条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfbeabfd8dc9_41 := reached 20110101
theorem rule_bfbeabfd8dc9_41 (d : Nat) (h : check_bfbeabfd8dc9_41 d) (later : Nat) (le : d ≤ later) :
    check_bfbeabfd8dc9_41 later := reached_later h le
example : ¬ check_bfbeabfd8dc9_41 20101231 ∧ check_bfbeabfd8dc9_41 20110101 := by
  unfold check_bfbeabfd8dc9_41 reached
  decide

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第六十二条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8874c67ea657_62 := reached 20210301
theorem rule_8874c67ea657_62 (d : Nat) (h : check_8874c67ea657_62 d) (later : Nat) (le : d ≤ later) :
    check_8874c67ea657_62 later := reached_later h le
example : ¬ check_8874c67ea657_62 20210228 ∧ check_8874c67ea657_62 20210301 := by
  unfold check_8874c67ea657_62 reached
  decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第六十四条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50e39c7537f2_64 := reached 20060101
theorem rule_50e39c7537f2_64 (d : Nat) (h : check_50e39c7537f2_64 d) (later : Nat) (le : d ≤ later) :
    check_50e39c7537f2_64 later := reached_later h le
example : ¬ check_50e39c7537f2_64 20051231 ∧ check_50e39c7537f2_64 20060101 := by
  unfold check_50e39c7537f2_64 reached
  decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第二十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_733d5bc98035_27 := reached 20180101
theorem rule_733d5bc98035_27 (d : Nat) (h : check_733d5bc98035_27 d) (later : Nat) (le : d ≤ later) :
    check_733d5bc98035_27 later := reached_later h le
example : ¬ check_733d5bc98035_27 20171231 ∧ check_733d5bc98035_27 20180101 := by
  unfold check_733d5bc98035_27 reached
  decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第三十九条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd402b52b1fa_39 := reached 20110301
theorem rule_cd402b52b1fa_39 (d : Nat) (h : check_cd402b52b1fa_39 d) (later : Nat) (le : d ≤ later) :
    check_cd402b52b1fa_39 later := reached_later h le
example : ¬ check_cd402b52b1fa_39 20110228 ∧ check_cd402b52b1fa_39 20110301 := by
  unfold check_cd402b52b1fa_39 reached
  decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第三十八条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77ad534b25e0_38 := reached 20140301
theorem rule_77ad534b25e0_38 (d : Nat) (h : check_77ad534b25e0_38 d) (later : Nat) (le : d ≤ later) :
    check_77ad534b25e0_38 later := reached_later h le
example : ¬ check_77ad534b25e0_38 20140228 ∧ check_77ad534b25e0_38 20140301 := by
  unfold check_77ad534b25e0_38 reached
  decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第四十四条（节选）　本办法自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a37f9b61e1a_44 := reached 20120701
theorem rule_0a37f9b61e1a_44 (d : Nat) (h : check_0a37f9b61e1a_44 d) (later : Nat) (le : d ≤ later) :
    check_0a37f9b61e1a_44 later := reached_later h le
example : ¬ check_0a37f9b61e1a_44 20120630 ∧ check_0a37f9b61e1a_44 20120701 := by
  unfold check_0a37f9b61e1a_44 reached
  decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edb23f184acc_45 := reached 20080101
theorem rule_edb23f184acc_45 (d : Nat) (h : check_edb23f184acc_45 d) (later : Nat) (le : d ≤ later) :
    check_edb23f184acc_45 later := reached_later h le
example : ¬ check_edb23f184acc_45 20071231 ∧ check_edb23f184acc_45 20080101 := by
  unfold check_edb23f184acc_45 reached
  decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第四十二条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c7969bfd8c5_42 := reached 20091001
theorem rule_8c7969bfd8c5_42 (d : Nat) (h : check_8c7969bfd8c5_42 d) (later : Nat) (le : d ≤ later) :
    check_8c7969bfd8c5_42 later := reached_later h le
example : ¬ check_8c7969bfd8c5_42 20090930 ∧ check_8c7969bfd8c5_42 20091001 := by
  unfold check_8c7969bfd8c5_42 reached
  decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第六十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93dc882ded32_60 := reached 20211001
theorem rule_93dc882ded32_60 (d : Nat) (h : check_93dc882ded32_60 d) (later : Nat) (le : d ≤ later) :
    check_93dc882ded32_60 later := reached_later h le
example : ¬ check_93dc882ded32_60 20210930 ∧ check_93dc882ded32_60 20211001 := by
  unfold check_93dc882ded32_60 reached
  decide

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d499ecdbddb1_48 := reached 20260101
theorem rule_d499ecdbddb1_48 (d : Nat) (h : check_d499ecdbddb1_48 d) (later : Nat) (le : d ≤ later) :
    check_d499ecdbddb1_48 later := reached_later h le
example : ¬ check_d499ecdbddb1_48 20251231 ∧ check_d499ecdbddb1_48 20260101 := by
  unfold check_d499ecdbddb1_48 reached
  decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第六十三条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c112990b7c6_63 := reached 20040701
theorem rule_1c112990b7c6_63 (d : Nat) (h : check_1c112990b7c6_63 d) (later : Nat) (le : d ≤ later) :
    check_1c112990b7c6_63 later := reached_later h le
example : ¬ check_1c112990b7c6_63 20040630 ∧ check_1c112990b7c6_63 20040701 := by
  unfold check_1c112990b7c6_63 reached
  decide

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第三十七条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8ea50ba8504_37 := reached 20100101
theorem rule_b8ea50ba8504_37 (d : Nat) (h : check_b8ea50ba8504_37 d) (later : Nat) (le : d ≤ later) :
    check_b8ea50ba8504_37 later := reached_later h le
example : ¬ check_b8ea50ba8504_37 20091231 ∧ check_b8ea50ba8504_37 20100101 := by
  unfold check_b8ea50ba8504_37 reached
  decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第五十一条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5d48e7916ba_51 := reached 19980101
theorem rule_a5d48e7916ba_51 (d : Nat) (h : check_a5d48e7916ba_51 d) (later : Nat) (le : d ≤ later) :
    check_a5d48e7916ba_51 later := reached_later h le
example : ¬ check_a5d48e7916ba_51 19971231 ∧ check_a5d48e7916ba_51 19980101 := by
  unfold check_a5d48e7916ba_51 reached
  decide

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十七条（节选）　本规定自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7aa86c76a68_27 := reached 20221001
theorem rule_c7aa86c76a68_27 (d : Nat) (h : check_c7aa86c76a68_27 d) (later : Nat) (le : d ≤ later) :
    check_c7aa86c76a68_27 later := reached_later h le
example : ¬ check_c7aa86c76a68_27 20220930 ∧ check_c7aa86c76a68_27 20221001 := by
  unfold check_c7aa86c76a68_27 reached
  decide

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第四十三条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1ecc1898a52_43 := reached 20261001
theorem rule_a1ecc1898a52_43 (d : Nat) (h : check_a1ecc1898a52_43 d) (later : Nat) (le : d ≤ later) :
    check_a1ecc1898a52_43 later := reached_later h le
example : ¬ check_a1ecc1898a52_43 20260930 ∧ check_a1ecc1898a52_43 20261001 := by
  unfold check_a1ecc1898a52_43 reached
  decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第四十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7934e130489a_46 := reached 20080101
theorem rule_7934e130489a_46 (d : Nat) (h : check_7934e130489a_46 d) (later : Nat) (le : d ≤ later) :
    check_7934e130489a_46 later := reached_later h le
example : ¬ check_7934e130489a_46 20071231 ∧ check_7934e130489a_46 20080101 := by
  unfold check_7934e130489a_46 reached
  decide

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第三十五条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97c2d006f5e4_35 := reached 20170701
theorem rule_97c2d006f5e4_35 (d : Nat) (h : check_97c2d006f5e4_35 d) (later : Nat) (le : d ≤ later) :
    check_97c2d006f5e4_35 later := reached_later h le
example : ¬ check_97c2d006f5e4_35 20170630 ∧ check_97c2d006f5e4_35 20170701 := by
  unfold check_97c2d006f5e4_35 reached
  decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第六十一条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b99909327e05_61 := reached 20150901
theorem rule_b99909327e05_61 (d : Nat) (h : check_b99909327e05_61 d) (later : Nat) (le : d ≤ later) :
    check_b99909327e05_61 later := reached_later h le
example : ¬ check_b99909327e05_61 20150831 ∧ check_b99909327e05_61 20150901 := by
  unfold check_b99909327e05_61 reached
  decide

end LocalLaw.Supplement
