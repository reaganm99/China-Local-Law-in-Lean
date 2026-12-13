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

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百一十条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b6702646b86_110 := reached 20190501
theorem rule_4b6702646b86_110 (d : Nat) (h : check_4b6702646b86_110 d) (later : Nat) (le : d ≤ later) :
    check_4b6702646b86_110 later := reached_later h le
example : ¬ check_4b6702646b86_110 20190430 ∧ check_4b6702646b86_110 20190501 := by
  unfold check_4b6702646b86_110 reached
  decide

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第三十一条（节选）　本条例自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f57fb986f099_31 := reached 20050801
theorem rule_f57fb986f099_31 (d : Nat) (h : check_f57fb986f099_31 d) (later : Nat) (le : d ≤ later) :
    check_f57fb986f099_31 later := reached_later h le
example : ¬ check_f57fb986f099_31 20050731 ∧ check_f57fb986f099_31 20050801 := by
  unfold check_f57fb986f099_31 reached
  decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三十八条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a93a91a588b_38 := reached 20091001
theorem rule_7a93a91a588b_38 (d : Nat) (h : check_7a93a91a588b_38 d) (later : Nat) (le : d ≤ later) :
    check_7a93a91a588b_38 later := reached_later h le
example : ¬ check_7a93a91a588b_38 20090930 ∧ check_7a93a91a588b_38 20091001 := by
  unfold check_7a93a91a588b_38 reached
  decide

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第七十四条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d2013bf8d66_74 := reached 20220101
theorem rule_9d2013bf8d66_74 (d : Nat) (h : check_9d2013bf8d66_74 d) (later : Nat) (le : d ≤ later) :
    check_9d2013bf8d66_74 later := reached_later h le
example : ¬ check_9d2013bf8d66_74 20211231 ∧ check_9d2013bf8d66_74 20220101 := by
  unfold check_9d2013bf8d66_74 reached
  decide

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十八条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5137605e8517_88 := reached 20230301
theorem rule_5137605e8517_88 (d : Nat) (h : check_5137605e8517_88 d) (later : Nat) (le : d ≤ later) :
    check_5137605e8517_88 later := reached_later h le
example : ¬ check_5137605e8517_88 20230228 ∧ check_5137605e8517_88 20230301 := by
  unfold check_5137605e8517_88 reached
  decide

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十八条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2708d2804de_38 := reached 20160901
theorem rule_b2708d2804de_38 (d : Nat) (h : check_b2708d2804de_38 d) (later : Nat) (le : d ≤ later) :
    check_b2708d2804de_38 later := reached_later h le
example : ¬ check_b2708d2804de_38 20160831 ∧ check_b2708d2804de_38 20160901 := by
  unfold check_b2708d2804de_38 reached
  decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第五十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b3bd28c1598_53 := reached 20230101
theorem rule_9b3bd28c1598_53 (d : Nat) (h : check_9b3bd28c1598_53 d) (later : Nat) (le : d ≤ later) :
    check_9b3bd28c1598_53 later := reached_later h le
example : ¬ check_9b3bd28c1598_53 20221231 ∧ check_9b3bd28c1598_53 20230101 := by
  unfold check_9b3bd28c1598_53 reached
  decide

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十七条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb2e8e50a99c_47 := reached 20021201
theorem rule_eb2e8e50a99c_47 (d : Nat) (h : check_eb2e8e50a99c_47 d) (later : Nat) (le : d ≤ later) :
    check_eb2e8e50a99c_47 later := reached_later h le
example : ¬ check_eb2e8e50a99c_47 20021130 ∧ check_eb2e8e50a99c_47 20021201 := by
  unfold check_eb2e8e50a99c_47 reached
  decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2fabd448f96_37 (published day : Nat) := reached published day
theorem rule_e2fabd448f96_37 (published d later : Nat) (h : check_e2fabd448f96_37 published d) (le : d ≤ later) :
    check_e2fabd448f96_37 published later := reached_later h le
example : ¬ check_e2fabd448f96_37 20240229 20240228 := by
  unfold check_e2fabd448f96_37 reached
  decide
example : check_e2fabd448f96_37 20240229 20240229 ∧ check_e2fabd448f96_37 20240229 20240301 := by
  unfold check_e2fabd448f96_37 reached
  decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十七条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc69ed600c13_27 := reached 20100101
theorem rule_dc69ed600c13_27 (d : Nat) (h : check_dc69ed600c13_27 d) (later : Nat) (le : d ≤ later) :
    check_dc69ed600c13_27 later := reached_later h le
example : ¬ check_dc69ed600c13_27 20091231 ∧ check_dc69ed600c13_27 20100101 := by
  unfold check_dc69ed600c13_27 reached
  decide

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第二十二条（节选）　本办法自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1245f747905_22 := reached 20250301
theorem rule_c1245f747905_22 (d : Nat) (h : check_c1245f747905_22 d) (later : Nat) (le : d ≤ later) :
    check_c1245f747905_22 later := reached_later h le
example : ¬ check_c1245f747905_22 20250228 ∧ check_c1245f747905_22 20250301 := by
  unfold check_c1245f747905_22 reached
  decide

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第二十条（节选）　本办法自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9923312a773f_20 := reached 20060301
theorem rule_9923312a773f_20 (d : Nat) (h : check_9923312a773f_20 d) (later : Nat) (le : d ≤ later) :
    check_9923312a773f_20 later := reached_later h le
example : ¬ check_9923312a773f_20 20060228 ∧ check_9923312a773f_20 20060301 := by
  unfold check_9923312a773f_20 reached
  decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ed353778875_68 (published day : Nat) := reached published day
theorem rule_4ed353778875_68 (published d later : Nat) (h : check_4ed353778875_68 published d) (le : d ≤ later) :
    check_4ed353778875_68 published later := reached_later h le
example : ¬ check_4ed353778875_68 20240229 20240228 := by
  unfold check_4ed353778875_68 reached
  decide
example : check_4ed353778875_68 20240229 20240229 ∧ check_4ed353778875_68 20240229 20240301 := by
  unfold check_4ed353778875_68 reached
  decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_294b2a91c307_68 (published day : Nat) := reached published day
theorem rule_294b2a91c307_68 (published d later : Nat) (h : check_294b2a91c307_68 published d) (le : d ≤ later) :
    check_294b2a91c307_68 published later := reached_later h le
example : ¬ check_294b2a91c307_68 20240229 20240228 := by
  unfold check_294b2a91c307_68 reached
  decide
example : check_294b2a91c307_68 20240229 20240229 ∧ check_294b2a91c307_68 20240229 20240301 := by
  unfold check_294b2a91c307_68 reached
  decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第四十四条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ea037ef26d3_44 := reached 20151001
theorem rule_1ea037ef26d3_44 (d : Nat) (h : check_1ea037ef26d3_44 d) (later : Nat) (le : d ≤ later) :
    check_1ea037ef26d3_44 later := reached_later h le
example : ¬ check_1ea037ef26d3_44 20150930 ∧ check_1ea037ef26d3_44 20151001 := by
  unfold check_1ea037ef26d3_44 reached
  decide

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第三十五条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dea78ae7455_35 := reached 20141001
theorem rule_7dea78ae7455_35 (d : Nat) (h : check_7dea78ae7455_35 d) (later : Nat) (le : d ≤ later) :
    check_7dea78ae7455_35 later := reached_later h le
example : ¬ check_7dea78ae7455_35 20140930 ∧ check_7dea78ae7455_35 20141001 := by
  unfold check_7dea78ae7455_35 reached
  decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第三十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae37a3ab3520_33 := reached 20080101
theorem rule_ae37a3ab3520_33 (d : Nat) (h : check_ae37a3ab3520_33 d) (later : Nat) (le : d ≤ later) :
    check_ae37a3ab3520_33 later := reached_later h le
example : ¬ check_ae37a3ab3520_33 20071231 ∧ check_ae37a3ab3520_33 20080101 := by
  unfold check_ae37a3ab3520_33 reached
  decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第八十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db1269d466ad_82 := reached 20210101
theorem rule_db1269d466ad_82 (d : Nat) (h : check_db1269d466ad_82 d) (later : Nat) (le : d ≤ later) :
    check_db1269d466ad_82 later := reached_later h le
example : ¬ check_db1269d466ad_82 20201231 ∧ check_db1269d466ad_82 20210101 := by
  unfold check_db1269d466ad_82 reached
  decide

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第二十七条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a6dba065945_27 := reached 20251201
theorem rule_3a6dba065945_27 (d : Nat) (h : check_3a6dba065945_27 d) (later : Nat) (le : d ≤ later) :
    check_3a6dba065945_27 later := reached_later h le
example : ¬ check_3a6dba065945_27 20251130 ∧ check_3a6dba065945_27 20251201 := by
  unfold check_3a6dba065945_27 reached
  decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第五十八条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f9882335c0b_58 := reached 20200701
theorem rule_7f9882335c0b_58 (d : Nat) (h : check_7f9882335c0b_58 d) (later : Nat) (le : d ≤ later) :
    check_7f9882335c0b_58 later := reached_later h le
example : ¬ check_7f9882335c0b_58 20200630 ∧ check_7f9882335c0b_58 20200701 := by
  unfold check_7f9882335c0b_58 reached
  decide

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49cd1e9671ef_66 := reached 20240501
theorem rule_49cd1e9671ef_66 (d : Nat) (h : check_49cd1e9671ef_66 d) (later : Nat) (le : d ≤ later) :
    check_49cd1e9671ef_66 later := reached_later h le
example : ¬ check_49cd1e9671ef_66 20240430 ∧ check_49cd1e9671ef_66 20240501 := by
  unfold check_49cd1e9671ef_66 reached
  decide

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第三十四条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1787c6279cac_34 := reached 20160501
theorem rule_1787c6279cac_34 (d : Nat) (h : check_1787c6279cac_34 d) (later : Nat) (le : d ≤ later) :
    check_1787c6279cac_34 later := reached_later h le
example : ¬ check_1787c6279cac_34 20160430 ∧ check_1787c6279cac_34 20160501 := by
  unfold check_1787c6279cac_34 reached
  decide

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第三十三条（节选）　本条例自2012年12月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ceedc21338d_33 := reached 20121231
theorem rule_0ceedc21338d_33 (d : Nat) (h : check_0ceedc21338d_33 d) (later : Nat) (le : d ≤ later) :
    check_0ceedc21338d_33 later := reached_later h le
example : ¬ check_0ceedc21338d_33 20121230 ∧ check_0ceedc21338d_33 20121231 := by
  unfold check_0ceedc21338d_33 reached
  decide

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第五十三条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9387840c209b_53 := reached 20141201
theorem rule_9387840c209b_53 (d : Nat) (h : check_9387840c209b_53 d) (later : Nat) (le : d ≤ later) :
    check_9387840c209b_53 later := reached_later h le
example : ¬ check_9387840c209b_53 20141130 ∧ check_9387840c209b_53 20141201 := by
  unfold check_9387840c209b_53 reached
  decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第七十三条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6b5b679d27a_73 := reached 20211001
theorem rule_b6b5b679d27a_73 (d : Nat) (h : check_b6b5b679d27a_73 d) (later : Nat) (le : d ≤ later) :
    check_b6b5b679d27a_73 later := reached_later h le
example : ¬ check_b6b5b679d27a_73 20210930 ∧ check_b6b5b679d27a_73 20211001 := by
  unfold check_b6b5b679d27a_73 reached
  decide

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b451e5b27fff_19 (published day : Nat) := reached published day
theorem rule_b451e5b27fff_19 (published d later : Nat) (h : check_b451e5b27fff_19 published d) (le : d ≤ later) :
    check_b451e5b27fff_19 published later := reached_later h le
example : ¬ check_b451e5b27fff_19 20240229 20240228 := by
  unfold check_b451e5b27fff_19 reached
  decide
example : check_b451e5b27fff_19 20240229 20240229 ∧ check_b451e5b27fff_19 20240229 20240301 := by
  unfold check_b451e5b27fff_19 reached
  decide

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第二十七条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e18a7c7c51a_27 := reached 20030101
theorem rule_1e18a7c7c51a_27 (d : Nat) (h : check_1e18a7c7c51a_27 d) (later : Nat) (le : d ≤ later) :
    check_1e18a7c7c51a_27 later := reached_later h le
example : ¬ check_1e18a7c7c51a_27 20021231 ∧ check_1e18a7c7c51a_27 20030101 := by
  unfold check_1e18a7c7c51a_27 reached
  decide

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第六十条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17f09cc88a5e_60 := reached 20160301
theorem rule_17f09cc88a5e_60 (d : Nat) (h : check_17f09cc88a5e_60 d) (later : Nat) (le : d ≤ later) :
    check_17f09cc88a5e_60 later := reached_later h le
example : ¬ check_17f09cc88a5e_60 20160229 ∧ check_17f09cc88a5e_60 20160301 := by
  unfold check_17f09cc88a5e_60 reached
  decide

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第五十条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c30386814eb_50 := reached 20221201
theorem rule_0c30386814eb_50 (d : Nat) (h : check_0c30386814eb_50 d) (later : Nat) (le : d ≤ later) :
    check_0c30386814eb_50 later := reached_later h le
example : ¬ check_0c30386814eb_50 20221130 ∧ check_0c30386814eb_50 20221201 := by
  unfold check_0c30386814eb_50 reached
  decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十八条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b7b3c3720a4_48 := reached 20120101
theorem rule_0b7b3c3720a4_48 (d : Nat) (h : check_0b7b3c3720a4_48 d) (later : Nat) (le : d ≤ later) :
    check_0b7b3c3720a4_48 later := reached_later h le
example : ¬ check_0b7b3c3720a4_48 20111231 ∧ check_0b7b3c3720a4_48 20120101 := by
  unfold check_0b7b3c3720a4_48 reached
  decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十八条（节选）　本条例自2000年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1ae4f51926f_78 := reached 20001101
theorem rule_e1ae4f51926f_78 (d : Nat) (h : check_e1ae4f51926f_78 d) (later : Nat) (le : d ≤ later) :
    check_e1ae4f51926f_78 later := reached_later h le
example : ¬ check_e1ae4f51926f_78 20001031 ∧ check_e1ae4f51926f_78 20001101 := by
  unfold check_e1ae4f51926f_78 reached
  decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第八十六条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56e31841522b_86 := reached 20221201
theorem rule_56e31841522b_86 (d : Nat) (h : check_56e31841522b_86 d) (later : Nat) (le : d ≤ later) :
    check_56e31841522b_86 later := reached_later h le
example : ¬ check_56e31841522b_86 20221130 ∧ check_56e31841522b_86 20221201 := by
  unfold check_56e31841522b_86 reached
  decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第三十六条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7881c7da7e2e_36 := reached 20050101
theorem rule_7881c7da7e2e_36 (d : Nat) (h : check_7881c7da7e2e_36 d) (later : Nat) (le : d ≤ later) :
    check_7881c7da7e2e_36 later := reached_later h le
example : ¬ check_7881c7da7e2e_36 20041231 ∧ check_7881c7da7e2e_36 20050101 := by
  unfold check_7881c7da7e2e_36 reached
  decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第四十二条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_911b9463b56c_42 := reached 20140301
theorem rule_911b9463b56c_42 (d : Nat) (h : check_911b9463b56c_42 d) (later : Nat) (le : d ≤ later) :
    check_911b9463b56c_42 later := reached_later h le
example : ¬ check_911b9463b56c_42 20140228 ∧ check_911b9463b56c_42 20140301 := by
  unfold check_911b9463b56c_42 reached
  decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第四十四条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b293e4f4efd_44 := reached 20071201
theorem rule_6b293e4f4efd_44 (d : Nat) (h : check_6b293e4f4efd_44 d) (later : Nat) (le : d ≤ later) :
    check_6b293e4f4efd_44 later := reached_later h le
example : ¬ check_6b293e4f4efd_44 20071130 ∧ check_6b293e4f4efd_44 20071201 := by
  unfold check_6b293e4f4efd_44 reached
  decide

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第四十条（节选）　本条例自1999年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65d92ce3a959_40 := reached 19990201
theorem rule_65d92ce3a959_40 (d : Nat) (h : check_65d92ce3a959_40 d) (later : Nat) (le : d ≤ later) :
    check_65d92ce3a959_40 later := reached_later h le
example : ¬ check_65d92ce3a959_40 19990131 ∧ check_65d92ce3a959_40 19990201 := by
  unfold check_65d92ce3a959_40 reached
  decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第三十三条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10687ce7411d_33 := reached 20160101
theorem rule_10687ce7411d_33 (d : Nat) (h : check_10687ce7411d_33 d) (later : Nat) (le : d ≤ later) :
    check_10687ce7411d_33 later := reached_later h le
example : ¬ check_10687ce7411d_33 20151231 ∧ check_10687ce7411d_33 20160101 := by
  unfold check_10687ce7411d_33 reached
  decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第六十四条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_712c51b3bf79_64 := reached 20260501
theorem rule_712c51b3bf79_64 (d : Nat) (h : check_712c51b3bf79_64 d) (later : Nat) (le : d ≤ later) :
    check_712c51b3bf79_64 later := reached_later h le
example : ¬ check_712c51b3bf79_64 20260430 ∧ check_712c51b3bf79_64 20260501 := by
  unfold check_712c51b3bf79_64 reached
  decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十八条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1053381eeca_58 := reached 20200601
theorem rule_d1053381eeca_58 (d : Nat) (h : check_d1053381eeca_58 d) (later : Nat) (le : d ≤ later) :
    check_d1053381eeca_58 later := reached_later h le
example : ¬ check_d1053381eeca_58 20200531 ∧ check_d1053381eeca_58 20200601 := by
  unfold check_d1053381eeca_58 reached
  decide

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十九条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39d80c234802_39 := reached 20050301
theorem rule_39d80c234802_39 (d : Nat) (h : check_39d80c234802_39 d) (later : Nat) (le : d ≤ later) :
    check_39d80c234802_39 later := reached_later h le
example : ¬ check_39d80c234802_39 20050228 ∧ check_39d80c234802_39 20050301 := by
  unfold check_39d80c234802_39 reached
  decide

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第三十二条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd0e0ea9d2b9_32 := reached 20150501
theorem rule_bd0e0ea9d2b9_32 (d : Nat) (h : check_bd0e0ea9d2b9_32 d) (later : Nat) (le : d ≤ later) :
    check_bd0e0ea9d2b9_32 later := reached_later h le
example : ¬ check_bd0e0ea9d2b9_32 20150430 ∧ check_bd0e0ea9d2b9_32 20150501 := by
  unfold check_bd0e0ea9d2b9_32 reached
  decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第六十二条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9e081984c0b_62 := reached 20210201
theorem rule_f9e081984c0b_62 (d : Nat) (h : check_f9e081984c0b_62 d) (later : Nat) (le : d ≤ later) :
    check_f9e081984c0b_62 later := reached_later h le
example : ¬ check_f9e081984c0b_62 20210131 ∧ check_f9e081984c0b_62 20210201 := by
  unfold check_f9e081984c0b_62 reached
  decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第六十三条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59d375b99fa9_63 := reached 20181001
theorem rule_59d375b99fa9_63 (d : Nat) (h : check_59d375b99fa9_63 d) (later : Nat) (le : d ≤ later) :
    check_59d375b99fa9_63 later := reached_later h le
example : ¬ check_59d375b99fa9_63 20180930 ∧ check_59d375b99fa9_63 20181001 := by
  unfold check_59d375b99fa9_63 reached
  decide

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdf7ffda665f_48 := reached 20210701
theorem rule_fdf7ffda665f_48 (d : Nat) (h : check_fdf7ffda665f_48 d) (later : Nat) (le : d ≤ later) :
    check_fdf7ffda665f_48 later := reached_later h le
example : ¬ check_fdf7ffda665f_48 20210630 ∧ check_fdf7ffda665f_48 20210701 := by
  unfold check_fdf7ffda665f_48 reached
  decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第九十二条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6c8d2f959a6_92 := reached 20010301
theorem rule_b6c8d2f959a6_92 (d : Nat) (h : check_b6c8d2f959a6_92 d) (later : Nat) (le : d ≤ later) :
    check_b6c8d2f959a6_92 later := reached_later h le
example : ¬ check_b6c8d2f959a6_92 20010228 ∧ check_b6c8d2f959a6_92 20010301 := by
  unfold check_b6c8d2f959a6_92 reached
  decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第六十条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8878110c6bcf_60 := reached 20130501
theorem rule_8878110c6bcf_60 (d : Nat) (h : check_8878110c6bcf_60 d) (later : Nat) (le : d ≤ later) :
    check_8878110c6bcf_60 later := reached_later h le
example : ¬ check_8878110c6bcf_60 20130430 ∧ check_8878110c6bcf_60 20130501 := by
  unfold check_8878110c6bcf_60 reached
  decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第四十四条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2890a8c09f0c_44 := reached 20020301
theorem rule_2890a8c09f0c_44 (d : Nat) (h : check_2890a8c09f0c_44 d) (later : Nat) (le : d ≤ later) :
    check_2890a8c09f0c_44 later := reached_later h le
example : ¬ check_2890a8c09f0c_44 20020228 ∧ check_2890a8c09f0c_44 20020301 := by
  unfold check_2890a8c09f0c_44 reached
  decide

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第二十条（节选）　本条例自2020年4月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_563c5e062326_20 := reached 20200415
theorem rule_563c5e062326_20 (d : Nat) (h : check_563c5e062326_20 d) (later : Nat) (le : d ≤ later) :
    check_563c5e062326_20 later := reached_later h le
example : ¬ check_563c5e062326_20 20200414 ∧ check_563c5e062326_20 20200415 := by
  unfold check_563c5e062326_20 reached
  decide

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84326c0042c0_49 (published day : Nat) := reached published day
theorem rule_84326c0042c0_49 (published d later : Nat) (h : check_84326c0042c0_49 published d) (le : d ≤ later) :
    check_84326c0042c0_49 published later := reached_later h le
example : ¬ check_84326c0042c0_49 20240229 20240228 := by
  unfold check_84326c0042c0_49 reached
  decide
example : check_84326c0042c0_49 20240229 20240229 ∧ check_84326c0042c0_49 20240229 20240301 := by
  unfold check_84326c0042c0_49 reached
  decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第五十三条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fa0cd95c18d_53 := reached 20170501
theorem rule_8fa0cd95c18d_53 (d : Nat) (h : check_8fa0cd95c18d_53 d) (later : Nat) (le : d ≤ later) :
    check_8fa0cd95c18d_53 later := reached_later h le
example : ¬ check_8fa0cd95c18d_53 20170430 ∧ check_8fa0cd95c18d_53 20170501 := by
  unfold check_8fa0cd95c18d_53 reached
  decide

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第四十二条（节选）　本条例自2004年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b945cfbd49e3_42 := reached 20040401
theorem rule_b945cfbd49e3_42 (d : Nat) (h : check_b945cfbd49e3_42 d) (later : Nat) (le : d ≤ later) :
    check_b945cfbd49e3_42 later := reached_later h le
example : ¬ check_b945cfbd49e3_42 20040331 ∧ check_b945cfbd49e3_42 20040401 := by
  unfold check_b945cfbd49e3_42 reached
  decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第七十三条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85a0262c198f_73 (published day : Nat) := reached published day
theorem rule_85a0262c198f_73 (published d later : Nat) (h : check_85a0262c198f_73 published d) (le : d ≤ later) :
    check_85a0262c198f_73 published later := reached_later h le
example : ¬ check_85a0262c198f_73 20240229 20240228 := by
  unfold check_85a0262c198f_73 reached
  decide
example : check_85a0262c198f_73 20240229 20240229 ∧ check_85a0262c198f_73 20240229 20240301 := by
  unfold check_85a0262c198f_73 reached
  decide

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第四十六条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d0a2d9c3018_46 := reached 20220901
theorem rule_2d0a2d9c3018_46 (d : Nat) (h : check_2d0a2d9c3018_46 d) (later : Nat) (le : d ≤ later) :
    check_2d0a2d9c3018_46 later := reached_later h le
example : ¬ check_2d0a2d9c3018_46 20220831 ∧ check_2d0a2d9c3018_46 20220901 := by
  unfold check_2d0a2d9c3018_46 reached
  decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第八十四条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3896a6eb331_84 := reached 20250301
theorem rule_b3896a6eb331_84 (d : Nat) (h : check_b3896a6eb331_84 d) (later : Nat) (le : d ≤ later) :
    check_b3896a6eb331_84 later := reached_later h le
example : ¬ check_b3896a6eb331_84 20250228 ∧ check_b3896a6eb331_84 20250301 := by
  unfold check_b3896a6eb331_84 reached
  decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第八十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ab3ca9b6267_82 := reached 20210501
theorem rule_9ab3ca9b6267_82 (d : Nat) (h : check_9ab3ca9b6267_82 d) (later : Nat) (le : d ≤ later) :
    check_9ab3ca9b6267_82 later := reached_later h le
example : ¬ check_9ab3ca9b6267_82 20210430 ∧ check_9ab3ca9b6267_82 20210501 := by
  unfold check_9ab3ca9b6267_82 reached
  decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十八条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a2b1f5bf235_78 := reached 20220901
theorem rule_0a2b1f5bf235_78 (d : Nat) (h : check_0a2b1f5bf235_78 d) (later : Nat) (le : d ≤ later) :
    check_0a2b1f5bf235_78 later := reached_later h le
example : ¬ check_0a2b1f5bf235_78 20220831 ∧ check_0a2b1f5bf235_78 20220901 := by
  unfold check_0a2b1f5bf235_78 reached
  decide

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第五十四条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3aa230e66e8c_54 := reached 20250301
theorem rule_3aa230e66e8c_54 (d : Nat) (h : check_3aa230e66e8c_54 d) (later : Nat) (le : d ≤ later) :
    check_3aa230e66e8c_54 later := reached_later h le
example : ¬ check_3aa230e66e8c_54 20250228 ∧ check_3aa230e66e8c_54 20250301 := by
  unfold check_3aa230e66e8c_54 reached
  decide

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第三十二条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1b8ff1eb0d5_32 := reached 20181201
theorem rule_d1b8ff1eb0d5_32 (d : Nat) (h : check_d1b8ff1eb0d5_32 d) (later : Nat) (le : d ≤ later) :
    check_d1b8ff1eb0d5_32 later := reached_later h le
example : ¬ check_d1b8ff1eb0d5_32 20181130 ∧ check_d1b8ff1eb0d5_32 20181201 := by
  unfold check_d1b8ff1eb0d5_32 reached
  decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第六十五条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76758f2bcbd7_65 := reached 20210701
theorem rule_76758f2bcbd7_65 (d : Nat) (h : check_76758f2bcbd7_65 d) (later : Nat) (le : d ≤ later) :
    check_76758f2bcbd7_65 later := reached_later h le
example : ¬ check_76758f2bcbd7_65 20210630 ∧ check_76758f2bcbd7_65 20210701 := by
  unfold check_76758f2bcbd7_65 reached
  decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第四十六条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e47db444bd04_46 := reached 20090301
theorem rule_e47db444bd04_46 (d : Nat) (h : check_e47db444bd04_46 d) (later : Nat) (le : d ≤ later) :
    check_e47db444bd04_46 later := reached_later h le
example : ¬ check_e47db444bd04_46 20090228 ∧ check_e47db444bd04_46 20090301 := by
  unfold check_e47db444bd04_46 reached
  decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第五十四条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_447d787a3cf1_54 := reached 20110301
theorem rule_447d787a3cf1_54 (d : Nat) (h : check_447d787a3cf1_54 d) (later : Nat) (le : d ≤ later) :
    check_447d787a3cf1_54 later := reached_later h le
example : ¬ check_447d787a3cf1_54 20110228 ∧ check_447d787a3cf1_54 20110301 := by
  unfold check_447d787a3cf1_54 reached
  decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第六十五条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29cc7912d1b1_65 := reached 20100701
theorem rule_29cc7912d1b1_65 (d : Nat) (h : check_29cc7912d1b1_65 d) (later : Nat) (le : d ≤ later) :
    check_29cc7912d1b1_65 later := reached_later h le
example : ¬ check_29cc7912d1b1_65 20100630 ∧ check_29cc7912d1b1_65 20100701 := by
  unfold check_29cc7912d1b1_65 reached
  decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第七十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1761c1f1f33c_72 := reached 20230501
theorem rule_1761c1f1f33c_72 (d : Nat) (h : check_1761c1f1f33c_72 d) (later : Nat) (le : d ≤ later) :
    check_1761c1f1f33c_72 later := reached_later h le
example : ¬ check_1761c1f1f33c_72 20230430 ∧ check_1761c1f1f33c_72 20230501 := by
  unfold check_1761c1f1f33c_72 reached
  decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第四十五条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f9de4c4238f_45 := reached 20020501
theorem rule_6f9de4c4238f_45 (d : Nat) (h : check_6f9de4c4238f_45 d) (later : Nat) (le : d ≤ later) :
    check_6f9de4c4238f_45 later := reached_later h le
example : ¬ check_6f9de4c4238f_45 20020430 ∧ check_6f9de4c4238f_45 20020501 := by
  unfold check_6f9de4c4238f_45 reached
  decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb839f39828d_26 (published day : Nat) := reached published day
theorem rule_bb839f39828d_26 (published d later : Nat) (h : check_bb839f39828d_26 published d) (le : d ≤ later) :
    check_bb839f39828d_26 published later := reached_later h le
example : ¬ check_bb839f39828d_26 20240229 20240228 := by
  unfold check_bb839f39828d_26 reached
  decide
example : check_bb839f39828d_26 20240229 20240229 ∧ check_bb839f39828d_26 20240229 20240301 := by
  unfold check_bb839f39828d_26 reached
  decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第六十条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbe0ac9e59a3_60 := reached 20230901
theorem rule_cbe0ac9e59a3_60 (d : Nat) (h : check_cbe0ac9e59a3_60 d) (later : Nat) (le : d ≤ later) :
    check_cbe0ac9e59a3_60 later := reached_later h le
example : ¬ check_cbe0ac9e59a3_60 20230831 ∧ check_cbe0ac9e59a3_60 20230901 := by
  unfold check_cbe0ac9e59a3_60 reached
  decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34af40edb745_40 (published day : Nat) := reached published day
theorem rule_34af40edb745_40 (published d later : Nat) (h : check_34af40edb745_40 published d) (le : d ≤ later) :
    check_34af40edb745_40 published later := reached_later h le
example : ¬ check_34af40edb745_40 20240229 20240228 := by
  unfold check_34af40edb745_40 reached
  decide
example : check_34af40edb745_40 20240229 20240229 ∧ check_34af40edb745_40 20240229 20240301 := by
  unfold check_34af40edb745_40 reached
  decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第八十七条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30fd59594ff7_87 := reached 20150301
theorem rule_30fd59594ff7_87 (d : Nat) (h : check_30fd59594ff7_87 d) (later : Nat) (le : d ≤ later) :
    check_30fd59594ff7_87 later := reached_later h le
example : ¬ check_30fd59594ff7_87 20150228 ∧ check_30fd59594ff7_87 20150301 := by
  unfold check_30fd59594ff7_87 reached
  decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十七条（节选）　本条例自2008年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5c26ac4078e_67 := reached 20080605
theorem rule_f5c26ac4078e_67 (d : Nat) (h : check_f5c26ac4078e_67 d) (later : Nat) (le : d ≤ later) :
    check_f5c26ac4078e_67 later := reached_later h le
example : ¬ check_f5c26ac4078e_67 20080604 ∧ check_f5c26ac4078e_67 20080605 := by
  unfold check_f5c26ac4078e_67 reached
  decide

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第五十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e4bcff4c1f2_50 := reached 20190101
theorem rule_2e4bcff4c1f2_50 (d : Nat) (h : check_2e4bcff4c1f2_50 d) (later : Nat) (le : d ≤ later) :
    check_2e4bcff4c1f2_50 later := reached_later h le
example : ¬ check_2e4bcff4c1f2_50 20181231 ∧ check_2e4bcff4c1f2_50 20190101 := by
  unfold check_2e4bcff4c1f2_50 reached
  decide

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第四十四条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13606added3b_44 := reached 20090901
theorem rule_13606added3b_44 (d : Nat) (h : check_13606added3b_44 d) (later : Nat) (le : d ≤ later) :
    check_13606added3b_44 later := reached_later h le
example : ¬ check_13606added3b_44 20090831 ∧ check_13606added3b_44 20090901 := by
  unfold check_13606added3b_44 reached
  decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第七十七条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_003a0d56f5bc_77 := reached 20230701
theorem rule_003a0d56f5bc_77 (d : Nat) (h : check_003a0d56f5bc_77 d) (later : Nat) (le : d ≤ later) :
    check_003a0d56f5bc_77 later := reached_later h le
example : ¬ check_003a0d56f5bc_77 20230630 ∧ check_003a0d56f5bc_77 20230701 := by
  unfold check_003a0d56f5bc_77 reached
  decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第七十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35d9f85b351c_70 := reached 20200301
theorem rule_35d9f85b351c_70 (d : Nat) (h : check_35d9f85b351c_70 d) (later : Nat) (le : d ≤ later) :
    check_35d9f85b351c_70 later := reached_later h le
example : ¬ check_35d9f85b351c_70 20200229 ∧ check_35d9f85b351c_70 20200301 := by
  unfold check_35d9f85b351c_70 reached
  decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十五条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8eb20f487d2_55 := reached 20110101
theorem rule_d8eb20f487d2_55 (d : Nat) (h : check_d8eb20f487d2_55 d) (later : Nat) (le : d ≤ later) :
    check_d8eb20f487d2_55 later := reached_later h le
example : ¬ check_d8eb20f487d2_55 20101231 ∧ check_d8eb20f487d2_55 20110101 := by
  unfold check_d8eb20f487d2_55 reached
  decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51d89eaec1fd_39 (published day : Nat) := reached published day
theorem rule_51d89eaec1fd_39 (published d later : Nat) (h : check_51d89eaec1fd_39 published d) (le : d ≤ later) :
    check_51d89eaec1fd_39 published later := reached_later h le
example : ¬ check_51d89eaec1fd_39 20240229 20240228 := by
  unfold check_51d89eaec1fd_39 reached
  decide
example : check_51d89eaec1fd_39 20240229 20240229 ∧ check_51d89eaec1fd_39 20240229 20240301 := by
  unfold check_51d89eaec1fd_39 reached
  decide

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第五十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_082aca1a2496_50 (published day : Nat) := reached published day
theorem rule_082aca1a2496_50 (published d later : Nat) (h : check_082aca1a2496_50 published d) (le : d ≤ later) :
    check_082aca1a2496_50 published later := reached_later h le
example : ¬ check_082aca1a2496_50 20240229 20240228 := by
  unfold check_082aca1a2496_50 reached
  decide
example : check_082aca1a2496_50 20240229 20240229 ∧ check_082aca1a2496_50 20240229 20240301 := by
  unfold check_082aca1a2496_50 reached
  decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第三十四条（节选）　本办法自1995年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25d9b6c42f86_34 := reached 19951201
theorem rule_25d9b6c42f86_34 (d : Nat) (h : check_25d9b6c42f86_34 d) (later : Nat) (le : d ≤ later) :
    check_25d9b6c42f86_34 later := reached_later h le
example : ¬ check_25d9b6c42f86_34 19951130 ∧ check_25d9b6c42f86_34 19951201 := by
  unfold check_25d9b6c42f86_34 reached
  decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十五条（节选）　本办法自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c677d2a6b44_45 := reached 20021201
theorem rule_7c677d2a6b44_45 (d : Nat) (h : check_7c677d2a6b44_45 d) (later : Nat) (le : d ≤ later) :
    check_7c677d2a6b44_45 later := reached_later h le
example : ¬ check_7c677d2a6b44_45 20021130 ∧ check_7c677d2a6b44_45 20021201 := by
  unfold check_7c677d2a6b44_45 reached
  decide

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b8f62231854_28 (published day : Nat) := reached published day
theorem rule_1b8f62231854_28 (published d later : Nat) (h : check_1b8f62231854_28 published d) (le : d ≤ later) :
    check_1b8f62231854_28 published later := reached_later h le
example : ¬ check_1b8f62231854_28 20240229 20240228 := by
  unfold check_1b8f62231854_28 reached
  decide
example : check_1b8f62231854_28 20240229 20240229 ∧ check_1b8f62231854_28 20240229 20240301 := by
  unfold check_1b8f62231854_28 reached
  decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第四十条（节选）　本办法自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59e9445b233c_40 := reached 19970101
theorem rule_59e9445b233c_40 (d : Nat) (h : check_59e9445b233c_40 d) (later : Nat) (le : d ≤ later) :
    check_59e9445b233c_40 later := reached_later h le
example : ¬ check_59e9445b233c_40 19961231 ∧ check_59e9445b233c_40 19970101 := by
  unfold check_59e9445b233c_40 reached
  decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第四十条（节选）　本办法自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_390bd60ff713_40 := reached 20161001
theorem rule_390bd60ff713_40 (d : Nat) (h : check_390bd60ff713_40 d) (later : Nat) (le : d ≤ later) :
    check_390bd60ff713_40 later := reached_later h le
example : ¬ check_390bd60ff713_40 20160930 ∧ check_390bd60ff713_40 20161001 := by
  unfold check_390bd60ff713_40 reached
  decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00d744c7fbe9_39 (published day : Nat) := reached published day
theorem rule_00d744c7fbe9_39 (published d later : Nat) (h : check_00d744c7fbe9_39 published d) (le : d ≤ later) :
    check_00d744c7fbe9_39 published later := reached_later h le
example : ¬ check_00d744c7fbe9_39 20240229 20240228 := by
  unfold check_00d744c7fbe9_39 reached
  decide
example : check_00d744c7fbe9_39 20240229 20240229 ∧ check_00d744c7fbe9_39 20240229 20240301 := by
  unfold check_00d744c7fbe9_39 reached
  decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十七条（节选）　本办法自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74545fd0383b_47 := reached 20150601
theorem rule_74545fd0383b_47 (d : Nat) (h : check_74545fd0383b_47 d) (later : Nat) (le : d ≤ later) :
    check_74545fd0383b_47 later := reached_later h le
example : ¬ check_74545fd0383b_47 20150531 ∧ check_74545fd0383b_47 20150601 := by
  unfold check_74545fd0383b_47 reached
  decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_222e627e9f62_28 (published day : Nat) := reached published day
theorem rule_222e627e9f62_28 (published d later : Nat) (h : check_222e627e9f62_28 published d) (le : d ≤ later) :
    check_222e627e9f62_28 published later := reached_later h le
example : ¬ check_222e627e9f62_28 20240229 20240228 := by
  unfold check_222e627e9f62_28 reached
  decide
example : check_222e627e9f62_28 20240229 20240229 ∧ check_222e627e9f62_28 20240229 20240301 := by
  unfold check_222e627e9f62_28 reached
  decide

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03ca84255abe_10 := reached 20160101
theorem rule_03ca84255abe_10 (d : Nat) (h : check_03ca84255abe_10 d) (later : Nat) (le : d ≤ later) :
    check_03ca84255abe_10 later := reached_later h le
example : ¬ check_03ca84255abe_10 20151231 ∧ check_03ca84255abe_10 20160101 := by
  unfold check_03ca84255abe_10 reached
  decide

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十八条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe8beeab724c_48 := reached 20190601
theorem rule_fe8beeab724c_48 (d : Nat) (h : check_fe8beeab724c_48 d) (later : Nat) (le : d ≤ later) :
    check_fe8beeab724c_48 later := reached_later h le
example : ¬ check_fe8beeab724c_48 20190531 ∧ check_fe8beeab724c_48 20190601 := by
  unfold check_fe8beeab724c_48 reached
  decide

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d012392b9e7c_45 := reached 20220901
theorem rule_d012392b9e7c_45 (d : Nat) (h : check_d012392b9e7c_45 d) (later : Nat) (le : d ≤ later) :
    check_d012392b9e7c_45 later := reached_later h le
example : ¬ check_d012392b9e7c_45 20220831 ∧ check_d012392b9e7c_45 20220901 := by
  unfold check_d012392b9e7c_45 reached
  decide

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第九十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_496d2491ef89_90 := reached 20220501
theorem rule_496d2491ef89_90 (d : Nat) (h : check_496d2491ef89_90 d) (later : Nat) (le : d ≤ later) :
    check_496d2491ef89_90 later := reached_later h le
example : ¬ check_496d2491ef89_90 20220430 ∧ check_496d2491ef89_90 20220501 := by
  unfold check_496d2491ef89_90 reached
  decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第三十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ceba6c05c3d_33 := reached 20120501
theorem rule_9ceba6c05c3d_33 (d : Nat) (h : check_9ceba6c05c3d_33 d) (later : Nat) (le : d ≤ later) :
    check_9ceba6c05c3d_33 later := reached_later h le
example : ¬ check_9ceba6c05c3d_33 20120430 ∧ check_9ceba6c05c3d_33 20120501 := by
  unfold check_9ceba6c05c3d_33 reached
  decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十五条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a48a7636af6_65 := reached 20050101
theorem rule_3a48a7636af6_65 (d : Nat) (h : check_3a48a7636af6_65 d) (later : Nat) (le : d ≤ later) :
    check_3a48a7636af6_65 later := reached_later h le
example : ¬ check_3a48a7636af6_65 20041231 ∧ check_3a48a7636af6_65 20050101 := by
  unfold check_3a48a7636af6_65 reached
  decide

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十九条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_123c48696ff8_19 := reached 20190701
theorem rule_123c48696ff8_19 (d : Nat) (h : check_123c48696ff8_19 d) (later : Nat) (le : d ≤ later) :
    check_123c48696ff8_19 later := reached_later h le
example : ¬ check_123c48696ff8_19 20190630 ∧ check_123c48696ff8_19 20190701 := by
  unfold check_123c48696ff8_19 reached
  decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第六十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48cf6f57df5d_62 := reached 20190301
theorem rule_48cf6f57df5d_62 (d : Nat) (h : check_48cf6f57df5d_62 d) (later : Nat) (le : d ≤ later) :
    check_48cf6f57df5d_62 later := reached_later h le
example : ¬ check_48cf6f57df5d_62 20190228 ∧ check_48cf6f57df5d_62 20190301 := by
  unfold check_48cf6f57df5d_62 reached
  decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第五十四条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d84512d94fc_54 := reached 20180501
theorem rule_5d84512d94fc_54 (d : Nat) (h : check_5d84512d94fc_54 d) (later : Nat) (le : d ≤ later) :
    check_5d84512d94fc_54 later := reached_later h le
example : ¬ check_5d84512d94fc_54 20180430 ∧ check_5d84512d94fc_54 20180501 := by
  unfold check_5d84512d94fc_54 reached
  decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第五十五条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c8035c2d78a_55 := reached 20000701
theorem rule_1c8035c2d78a_55 (d : Nat) (h : check_1c8035c2d78a_55 d) (later : Nat) (le : d ≤ later) :
    check_1c8035c2d78a_55 later := reached_later h le
example : ¬ check_1c8035c2d78a_55 20000630 ∧ check_1c8035c2d78a_55 20000701 := by
  unfold check_1c8035c2d78a_55 reached
  decide

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第四十四条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b9c0512a750_44 := reached 20180501
theorem rule_4b9c0512a750_44 (d : Nat) (h : check_4b9c0512a750_44 d) (later : Nat) (le : d ≤ later) :
    check_4b9c0512a750_44 later := reached_later h le
example : ¬ check_4b9c0512a750_44 20180430 ∧ check_4b9c0512a750_44 20180501 := by
  unfold check_4b9c0512a750_44 reached
  decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第六十一条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3de8dab7a2d_61 := reached 20160101
theorem rule_e3de8dab7a2d_61 (d : Nat) (h : check_e3de8dab7a2d_61 d) (later : Nat) (le : d ≤ later) :
    check_e3de8dab7a2d_61 later := reached_later h le
example : ¬ check_e3de8dab7a2d_61 20151231 ∧ check_e3de8dab7a2d_61 20160101 := by
  unfold check_e3de8dab7a2d_61 reached
  decide

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第五十五条（节选）　本条例自2021年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1baaeea07f40_55 := reached 20210305
theorem rule_1baaeea07f40_55 (d : Nat) (h : check_1baaeea07f40_55 d) (later : Nat) (le : d ≤ later) :
    check_1baaeea07f40_55 later := reached_later h le
example : ¬ check_1baaeea07f40_55 20210304 ∧ check_1baaeea07f40_55 20210305 := by
  unfold check_1baaeea07f40_55 reached
  decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第三十四条（节选）　本条例自2001年1月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afb0a8326d07_34 := reached 20010110
theorem rule_afb0a8326d07_34 (d : Nat) (h : check_afb0a8326d07_34 d) (later : Nat) (le : d ≤ later) :
    check_afb0a8326d07_34 later := reached_later h le
example : ¬ check_afb0a8326d07_34 20010109 ∧ check_afb0a8326d07_34 20010110 := by
  unfold check_afb0a8326d07_34 reached
  decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第八十二条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f012bf1d8d5_82 := reached 20230301
theorem rule_1f012bf1d8d5_82 (d : Nat) (h : check_1f012bf1d8d5_82 d) (later : Nat) (le : d ≤ later) :
    check_1f012bf1d8d5_82 later := reached_later h le
example : ¬ check_1f012bf1d8d5_82 20230228 ∧ check_1f012bf1d8d5_82 20230301 := by
  unfold check_1f012bf1d8d5_82 reached
  decide

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十六条（节选）　本规定自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0f37e75dc86_26 := reached 20221001
theorem rule_a0f37e75dc86_26 (d : Nat) (h : check_a0f37e75dc86_26 d) (later : Nat) (le : d ≤ later) :
    check_a0f37e75dc86_26 later := reached_later h le
example : ¬ check_a0f37e75dc86_26 20220930 ∧ check_a0f37e75dc86_26 20221001 := by
  unfold check_a0f37e75dc86_26 reached
  decide

end LocalLaw.Supplement
