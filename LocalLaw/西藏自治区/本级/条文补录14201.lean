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

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_845ea936d5af_21 (published day : Nat) := reached published day
theorem rule_845ea936d5af_21 (published d later : Nat) (h : check_845ea936d5af_21 published d) (le : d ≤ later) :
    check_845ea936d5af_21 published later := reached_later h le
example : ¬ check_845ea936d5af_21 20240229 20240228 := by
  unfold check_845ea936d5af_21 reached
  decide
example : check_845ea936d5af_21 20240229 20240229 ∧ check_845ea936d5af_21 20240229 20240301 := by
  unfold check_845ea936d5af_21 reached
  decide

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_015693da6be6_20 (published day : Nat) := reached published day
theorem rule_015693da6be6_20 (published d later : Nat) (h : check_015693da6be6_20 published d) (le : d ≤ later) :
    check_015693da6be6_20 published later := reached_later h le
example : ¬ check_015693da6be6_20 20240229 20240228 := by
  unfold check_015693da6be6_20 reached
  decide
example : check_015693da6be6_20 20240229 20240229 ∧ check_015693da6be6_20 20240229 20240301 := by
  unfold check_015693da6be6_20 reached
  decide

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6075cdd2f89f_27 (published day : Nat) := reached published day
theorem rule_6075cdd2f89f_27 (published d later : Nat) (h : check_6075cdd2f89f_27 published d) (le : d ≤ later) :
    check_6075cdd2f89f_27 published later := reached_later h le
example : ¬ check_6075cdd2f89f_27 20240229 20240228 := by
  unfold check_6075cdd2f89f_27 reached
  decide
example : check_6075cdd2f89f_27 20240229 20240229 ∧ check_6075cdd2f89f_27 20240229 20240301 := by
  unfold check_6075cdd2f89f_27 reached
  decide

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f30a440b444a_19 (published day : Nat) := reached published day
theorem rule_f30a440b444a_19 (published d later : Nat) (h : check_f30a440b444a_19 published d) (le : d ≤ later) :
    check_f30a440b444a_19 published later := reached_later h le
example : ¬ check_f30a440b444a_19 20240229 20240228 := by
  unfold check_f30a440b444a_19 reached
  decide
example : check_f30a440b444a_19 20240229 20240229 ∧ check_f30a440b444a_19 20240229 20240301 := by
  unfold check_f30a440b444a_19 reached
  decide

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十七条（节选）　本条例自2008年9月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e96f363da99_17 := reached 20080926
theorem rule_0e96f363da99_17 (d : Nat) (h : check_0e96f363da99_17 d) (later : Nat) (le : d ≤ later) :
    check_0e96f363da99_17 later := reached_later h le
example : ¬ check_0e96f363da99_17 20080925 ∧ check_0e96f363da99_17 20080926 := by
  unfold check_0e96f363da99_17 reached
  decide

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十六条（节选）　本规定自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b64dcdc4c1c4_16 := reached 20080101
theorem rule_b64dcdc4c1c4_16 (d : Nat) (h : check_b64dcdc4c1c4_16 d) (later : Nat) (le : d ≤ later) :
    check_b64dcdc4c1c4_16 later := reached_later h le
example : ¬ check_b64dcdc4c1c4_16 20071231 ∧ check_b64dcdc4c1c4_16 20080101 := by
  unfold check_b64dcdc4c1c4_16 reached
  decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0f536742ce6_62 (published day : Nat) := reached published day
theorem rule_e0f536742ce6_62 (published d later : Nat) (h : check_e0f536742ce6_62 published d) (le : d ≤ later) :
    check_e0f536742ce6_62 published later := reached_later h le
example : ¬ check_e0f536742ce6_62 20240229 20240228 := by
  unfold check_e0f536742ce6_62 reached
  decide
example : check_e0f536742ce6_62 20240229 20240229 ∧ check_e0f536742ce6_62 20240229 20240301 := by
  unfold check_e0f536742ce6_62 reached
  decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第七十二条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e82a8b2dd0b1_72 := reached 20070301
theorem rule_e82a8b2dd0b1_72 (d : Nat) (h : check_e82a8b2dd0b1_72 d) (later : Nat) (le : d ≤ later) :
    check_e82a8b2dd0b1_72 later := reached_later h le
example : ¬ check_e82a8b2dd0b1_72 20070228 ∧ check_e82a8b2dd0b1_72 20070301 := by
  unfold check_e82a8b2dd0b1_72 reached
  decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第五十二条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81acc089d611_52 := reached 20181001
theorem rule_81acc089d611_52 (d : Nat) (h : check_81acc089d611_52 d) (later : Nat) (le : d ≤ later) :
    check_81acc089d611_52 later := reached_later h le
example : ¬ check_81acc089d611_52 20180930 ∧ check_81acc089d611_52 20181001 := by
  unfold check_81acc089d611_52 reached
  decide

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41dd7a62095c_17 (published day : Nat) := reached published day
theorem rule_41dd7a62095c_17 (published d later : Nat) (h : check_41dd7a62095c_17 published d) (le : d ≤ later) :
    check_41dd7a62095c_17 published later := reached_later h le
example : ¬ check_41dd7a62095c_17 20240229 20240228 := by
  unfold check_41dd7a62095c_17 reached
  decide
example : check_41dd7a62095c_17 20240229 20240229 ∧ check_41dd7a62095c_17 20240229 20240301 := by
  unfold check_41dd7a62095c_17 reached
  decide

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89497bbd3ef3_23 (published day : Nat) := reached published day
theorem rule_89497bbd3ef3_23 (published d later : Nat) (h : check_89497bbd3ef3_23 published d) (le : d ≤ later) :
    check_89497bbd3ef3_23 published later := reached_later h le
example : ¬ check_89497bbd3ef3_23 20240229 20240228 := by
  unfold check_89497bbd3ef3_23 reached
  decide
example : check_89497bbd3ef3_23 20240229 20240229 ∧ check_89497bbd3ef3_23 20240229 20240301 := by
  unfold check_89497bbd3ef3_23 reached
  decide

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五十六条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c5e40ec8ca9_56 := reached 20190301
theorem rule_1c5e40ec8ca9_56 (d : Nat) (h : check_1c5e40ec8ca9_56 d) (later : Nat) (le : d ≤ later) :
    check_1c5e40ec8ca9_56 later := reached_later h le
example : ¬ check_1c5e40ec8ca9_56 20190228 ∧ check_1c5e40ec8ca9_56 20190301 := by
  unfold check_1c5e40ec8ca9_56 reached
  decide

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第六十条（节选）　本办法自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7c3d480147a_60 := reached 20080601
theorem rule_b7c3d480147a_60 (d : Nat) (h : check_b7c3d480147a_60 d) (later : Nat) (le : d ≤ later) :
    check_b7c3d480147a_60 later := reached_later h le
example : ¬ check_b7c3d480147a_60 20080531 ∧ check_b7c3d480147a_60 20080601 := by
  unfold check_b7c3d480147a_60 reached
  decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第五十条（节选）　本办法自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62a7c8aac3fc_50 := reached 20190301
theorem rule_62a7c8aac3fc_50 (d : Nat) (h : check_62a7c8aac3fc_50 d) (later : Nat) (le : d ≤ later) :
    check_62a7c8aac3fc_50 later := reached_later h le
example : ¬ check_62a7c8aac3fc_50 20190228 ∧ check_62a7c8aac3fc_50 20190301 := by
  unfold check_62a7c8aac3fc_50 reached
  decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第七十条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_758e72528b0c_70 (published day : Nat) := reached published day
theorem rule_758e72528b0c_70 (published d later : Nat) (h : check_758e72528b0c_70 published d) (le : d ≤ later) :
    check_758e72528b0c_70 published later := reached_later h le
example : ¬ check_758e72528b0c_70 20240229 20240228 := by
  unfold check_758e72528b0c_70 reached
  decide
example : check_758e72528b0c_70 20240229 20240229 ∧ check_758e72528b0c_70 20240229 20240301 := by
  unfold check_758e72528b0c_70 reached
  decide

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67c994c5df06_26 (published day : Nat) := reached published day
theorem rule_67c994c5df06_26 (published d later : Nat) (h : check_67c994c5df06_26 published d) (le : d ≤ later) :
    check_67c994c5df06_26 published later := reached_later h le
example : ¬ check_67c994c5df06_26 20240229 20240228 := by
  unfold check_67c994c5df06_26 reached
  decide
example : check_67c994c5df06_26 20240229 20240229 ∧ check_67c994c5df06_26 20240229 20240301 := by
  unfold check_67c994c5df06_26 reached
  decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十八条（节选）　本办法自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c06d4353a3e2_48 := reached 20180101
theorem rule_c06d4353a3e2_48 (d : Nat) (h : check_c06d4353a3e2_48 d) (later : Nat) (le : d ≤ later) :
    check_c06d4353a3e2_48 later := reached_later h le
example : ¬ check_c06d4353a3e2_48 20171231 ∧ check_c06d4353a3e2_48 20180101 := by
  unfold check_c06d4353a3e2_48 reached
  decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第七十八条（节选）　本办法自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c340bb3ca0_78 := reached 20100501
theorem rule_c2c340bb3ca0_78 (d : Nat) (h : check_c2c340bb3ca0_78 d) (later : Nat) (le : d ≤ later) :
    check_c2c340bb3ca0_78 later := reached_later h le
example : ¬ check_c2c340bb3ca0_78 20100430 ∧ check_c2c340bb3ca0_78 20100501 := by
  unfold check_c2c340bb3ca0_78 reached
  decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第三十条（节选）　本办法自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d25459ebc595_30 := reached 20120601
theorem rule_d25459ebc595_30 (d : Nat) (h : check_d25459ebc595_30 d) (later : Nat) (le : d ≤ later) :
    check_d25459ebc595_30 later := reached_later h le
example : ¬ check_d25459ebc595_30 20120531 ∧ check_d25459ebc595_30 20120601 := by
  unfold check_d25459ebc595_30 reached
  decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第五十五条（节选）　本办法自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2baa97a9bbce_55 := reached 20101001
theorem rule_2baa97a9bbce_55 (d : Nat) (h : check_2baa97a9bbce_55 d) (later : Nat) (le : d ≤ later) :
    check_2baa97a9bbce_55 later := reached_later h le
example : ¬ check_2baa97a9bbce_55 20100930 ∧ check_2baa97a9bbce_55 20101001 := by
  unfold check_2baa97a9bbce_55 reached
  decide

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第六十五条（节选）　本办法自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dfd55235607_65 := reached 20131201
theorem rule_1dfd55235607_65 (d : Nat) (h : check_1dfd55235607_65 d) (later : Nat) (le : d ≤ later) :
    check_1dfd55235607_65 later := reached_later h le
example : ¬ check_1dfd55235607_65 20131130 ∧ check_1dfd55235607_65 20131201 := by
  unfold check_1dfd55235607_65 reached
  decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第三十条（节选）　本办法自1999年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d3f842df26e_30 := reached 19991101
theorem rule_2d3f842df26e_30 (d : Nat) (h : check_2d3f842df26e_30 d) (later : Nat) (le : d ≤ later) :
    check_2d3f842df26e_30 later := reached_later h le
example : ¬ check_2d3f842df26e_30 19991031 ∧ check_2d3f842df26e_30 19991101 := by
  unfold check_2d3f842df26e_30 reached
  decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第五十三条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e236ca883642_53 := reached 20131001
theorem rule_e236ca883642_53 (d : Nat) (h : check_e236ca883642_53 d) (later : Nat) (le : d ≤ later) :
    check_e236ca883642_53 later := reached_later h le
example : ¬ check_e236ca883642_53 20130930 ∧ check_e236ca883642_53 20131001 := by
  unfold check_e236ca883642_53 reached
  decide

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第五十四条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a384ddce6c1_54 := reached 20131001
theorem rule_2a384ddce6c1_54 (d : Nat) (h : check_2a384ddce6c1_54 d) (later : Nat) (le : d ≤ later) :
    check_2a384ddce6c1_54 later := reached_later h le
example : ¬ check_2a384ddce6c1_54 20130930 ∧ check_2a384ddce6c1_54 20131001 := by
  unfold check_2a384ddce6c1_54 reached
  decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第七十条（节选）　本办法自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb986fca3ed3_70 := reached 20171001
theorem rule_eb986fca3ed3_70 (d : Nat) (h : check_eb986fca3ed3_70 d) (later : Nat) (le : d ≤ later) :
    check_eb986fca3ed3_70 later := reached_later h le
example : ¬ check_eb986fca3ed3_70 20170930 ∧ check_eb986fca3ed3_70 20171001 := by
  unfold check_eb986fca3ed3_70 reached
  decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十九条（节选）　本办法自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa2f8c3a4e9c_39 := reached 20060301
theorem rule_aa2f8c3a4e9c_39 (d : Nat) (h : check_aa2f8c3a4e9c_39 d) (later : Nat) (le : d ≤ later) :
    check_aa2f8c3a4e9c_39 later := reached_later h le
example : ¬ check_aa2f8c3a4e9c_39 20060228 ∧ check_aa2f8c3a4e9c_39 20060301 := by
  unfold check_aa2f8c3a4e9c_39 reached
  decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第四十条（节选）　本办法自2016年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_942944ab0fa6_40 := reached 20160101
theorem rule_942944ab0fa6_40 (d : Nat) (h : check_942944ab0fa6_40 d) (later : Nat) (le : d ≤ later) :
    check_942944ab0fa6_40 later := reached_later h le
example : ¬ check_942944ab0fa6_40 20151231 ∧ check_942944ab0fa6_40 20160101 := by
  unfold check_942944ab0fa6_40 reached
  decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六十六条（节选）　本办法自1995年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dd67b2d6b66_66 := reached 19950301
theorem rule_6dd67b2d6b66_66 (d : Nat) (h : check_6dd67b2d6b66_66 d) (later : Nat) (le : d ≤ later) :
    check_6dd67b2d6b66_66 later := reached_later h le
example : ¬ check_6dd67b2d6b66_66 19950228 ∧ check_6dd67b2d6b66_66 19950301 := by
  unfold check_6dd67b2d6b66_66 reached
  decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第五十一条（节选）　本办法自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff32757226c4_51 := reached 20211001
theorem rule_ff32757226c4_51 (d : Nat) (h : check_ff32757226c4_51 d) (later : Nat) (le : d ≤ later) :
    check_ff32757226c4_51 later := reached_later h le
example : ¬ check_ff32757226c4_51 20210930 ∧ check_ff32757226c4_51 20211001 := by
  unfold check_ff32757226c4_51 reached
  decide

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十五条（节选）　本办法自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2d48b415f45_35 := reached 20051201
theorem rule_e2d48b415f45_35 (d : Nat) (h : check_e2d48b415f45_35 d) (later : Nat) (le : d ≤ later) :
    check_e2d48b415f45_35 later := reached_later h le
example : ¬ check_e2d48b415f45_35 20051130 ∧ check_e2d48b415f45_35 20051201 := by
  unfold check_e2d48b415f45_35 reached
  decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第五十二条（节选）　本办法自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e43192586c54_52 := reached 20120601
theorem rule_e43192586c54_52 (d : Nat) (h : check_e43192586c54_52 d) (later : Nat) (le : d ≤ later) :
    check_e43192586c54_52 later := reached_later h le
example : ¬ check_e43192586c54_52 20120531 ∧ check_e43192586c54_52 20120601 := by
  unfold check_e43192586c54_52 reached
  decide

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十九条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d526e8aaf9ea_29 := reached 20060101
theorem rule_d526e8aaf9ea_29 (d : Nat) (h : check_d526e8aaf9ea_29 d) (later : Nat) (le : d ≤ later) :
    check_d526e8aaf9ea_29 later := reached_later h le
example : ¬ check_d526e8aaf9ea_29 20051231 ∧ check_d526e8aaf9ea_29 20060101 := by
  unfold check_d526e8aaf9ea_29 reached
  decide

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第二十五条（节选）　本办法自2002年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35d7427320a8_25 := reached 20020601
theorem rule_35d7427320a8_25 (d : Nat) (h : check_35d7427320a8_25 d) (later : Nat) (le : d ≤ later) :
    check_35d7427320a8_25 later := reached_later h le
example : ¬ check_35d7427320a8_25 20020531 ∧ check_35d7427320a8_25 20020601 := by
  unfold check_35d7427320a8_25 reached
  decide

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c081b77cdcfa_25 (published day : Nat) := reached published day
theorem rule_c081b77cdcfa_25 (published d later : Nat) (h : check_c081b77cdcfa_25 published d) (le : d ≤ later) :
    check_c081b77cdcfa_25 published later := reached_later h le
example : ¬ check_c081b77cdcfa_25 20240229 20240228 := by
  unfold check_c081b77cdcfa_25 reached
  decide
example : check_c081b77cdcfa_25 20240229 20240229 ∧ check_c081b77cdcfa_25 20240229 20240301 := by
  unfold check_c081b77cdcfa_25 reached
  decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十九条（节选）　本办法自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f78473c90f6_49 := reached 20140601
theorem rule_2f78473c90f6_49 (d : Nat) (h : check_2f78473c90f6_49 d) (later : Nat) (le : d ≤ later) :
    check_2f78473c90f6_49 later := reached_later h le
example : ¬ check_2f78473c90f6_49 20140531 ∧ check_2f78473c90f6_49 20140601 := by
  unfold check_2f78473c90f6_49 reached
  decide

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f54429fa6d9_10 := reached 20160101
theorem rule_8f54429fa6d9_10 (d : Nat) (h : check_8f54429fa6d9_10 d) (later : Nat) (le : d ≤ later) :
    check_8f54429fa6d9_10 later := reached_later h le
example : ¬ check_8f54429fa6d9_10 20151231 ∧ check_8f54429fa6d9_10 20160101 := by
  unfold check_8f54429fa6d9_10 reached
  decide

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第三十四条（节选）　本条例自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc75d3aab00d_34 := reached 20151101
theorem rule_bc75d3aab00d_34 (d : Nat) (h : check_bc75d3aab00d_34 d) (later : Nat) (le : d ≤ later) :
    check_bc75d3aab00d_34 later := reached_later h le
example : ¬ check_bc75d3aab00d_34 20151031 ∧ check_bc75d3aab00d_34 20151101 := by
  unfold check_bc75d3aab00d_34 reached
  decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十七条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80f33d97f99c_77 := reached 20220801
theorem rule_80f33d97f99c_77 (d : Nat) (h : check_80f33d97f99c_77 d) (later : Nat) (le : d ≤ later) :
    check_80f33d97f99c_77 later := reached_later h le
example : ¬ check_80f33d97f99c_77 20220731 ∧ check_80f33d97f99c_77 20220801 := by
  unfold check_80f33d97f99c_77 reached
  decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第五十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06ac4c5cfcec_51 (published day : Nat) := reached published day
theorem rule_06ac4c5cfcec_51 (published d later : Nat) (h : check_06ac4c5cfcec_51 published d) (le : d ≤ later) :
    check_06ac4c5cfcec_51 published later := reached_later h le
example : ¬ check_06ac4c5cfcec_51 20240229 20240228 := by
  unfold check_06ac4c5cfcec_51 reached
  decide
example : check_06ac4c5cfcec_51 20240229 20240229 ∧ check_06ac4c5cfcec_51 20240229 20240301 := by
  unfold check_06ac4c5cfcec_51 reached
  decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十八条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fc350cb0dbe_58 := reached 20150401
theorem rule_0fc350cb0dbe_58 (d : Nat) (h : check_0fc350cb0dbe_58 d) (later : Nat) (le : d ≤ later) :
    check_0fc350cb0dbe_58 later := reached_later h le
example : ¬ check_0fc350cb0dbe_58 20150331 ∧ check_0fc350cb0dbe_58 20150401 := by
  unfold check_0fc350cb0dbe_58 reached
  decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十六条（节选）　本条例自2015年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4981980315b6_36 := reached 20150305
theorem rule_4981980315b6_36 (d : Nat) (h : check_4981980315b6_36 d) (later : Nat) (le : d ≤ later) :
    check_4981980315b6_36 later := reached_later h le
example : ¬ check_4981980315b6_36 20150304 ∧ check_4981980315b6_36 20150305 := by
  unfold check_4981980315b6_36 reached
  decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第七十四条（节选）　本条例自2009年12月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b62d991f8e76_74 := reached 20091230
theorem rule_b62d991f8e76_74 (d : Nat) (h : check_b62d991f8e76_74 d) (later : Nat) (le : d ≤ later) :
    check_b62d991f8e76_74 later := reached_later h le
example : ¬ check_b62d991f8e76_74 20091229 ∧ check_b62d991f8e76_74 20091230 := by
  unfold check_b62d991f8e76_74 reached
  decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第九十二条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88912db05c36_92 := reached 20170201
theorem rule_88912db05c36_92 (d : Nat) (h : check_88912db05c36_92 d) (later : Nat) (le : d ≤ later) :
    check_88912db05c36_92 later := reached_later h le
example : ¬ check_88912db05c36_92 20170131 ∧ check_88912db05c36_92 20170201 := by
  unfold check_88912db05c36_92 reached
  decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第五十九条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bb85db506d1_59 := reached 20210601
theorem rule_0bb85db506d1_59 (d : Nat) (h : check_0bb85db506d1_59 d) (later : Nat) (le : d ≤ later) :
    check_0bb85db506d1_59 later := reached_later h le
example : ¬ check_0bb85db506d1_59 20210531 ∧ check_0bb85db506d1_59 20210601 := by
  unfold check_0bb85db506d1_59 reached
  decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第七十五条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_655d09f74285_75 := reached 20110301
theorem rule_655d09f74285_75 (d : Nat) (h : check_655d09f74285_75 d) (later : Nat) (le : d ≤ later) :
    check_655d09f74285_75 later := reached_later h le
example : ¬ check_655d09f74285_75 20110228 ∧ check_655d09f74285_75 20110301 := by
  unfold check_655d09f74285_75 reached
  decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第五十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94a51d5fa0e1_50 := reached 20130101
theorem rule_94a51d5fa0e1_50 (d : Nat) (h : check_94a51d5fa0e1_50 d) (later : Nat) (le : d ≤ later) :
    check_94a51d5fa0e1_50 later := reached_later h le
example : ¬ check_94a51d5fa0e1_50 20121231 ∧ check_94a51d5fa0e1_50 20130101 := by
  unfold check_94a51d5fa0e1_50 reached
  decide

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第三十六条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dab0a617fa17_36 := reached 20020901
theorem rule_dab0a617fa17_36 (d : Nat) (h : check_dab0a617fa17_36 d) (later : Nat) (le : d ≤ later) :
    check_dab0a617fa17_36 later := reached_later h le
example : ¬ check_dab0a617fa17_36 20020831 ∧ check_dab0a617fa17_36 20020901 := by
  unfold check_dab0a617fa17_36 reached
  decide

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十七条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f40b13485c62_37 := reached 20071201
theorem rule_f40b13485c62_37 (d : Nat) (h : check_f40b13485c62_37 d) (later : Nat) (le : d ≤ later) :
    check_f40b13485c62_37 later := reached_later h le
example : ¬ check_f40b13485c62_37 20071130 ∧ check_f40b13485c62_37 20071201 := by
  unfold check_f40b13485c62_37 reached
  decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第六十二条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b3607fc53e0_62 := reached 20240801
theorem rule_1b3607fc53e0_62 (d : Nat) (h : check_1b3607fc53e0_62 d) (later : Nat) (le : d ≤ later) :
    check_1b3607fc53e0_62 later := reached_later h le
example : ¬ check_1b3607fc53e0_62 20240731 ∧ check_1b3607fc53e0_62 20240801 := by
  unfold check_1b3607fc53e0_62 reached
  decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十七条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_485bb695aa8b_47 := reached 20170201
theorem rule_485bb695aa8b_47 (d : Nat) (h : check_485bb695aa8b_47 d) (later : Nat) (le : d ≤ later) :
    check_485bb695aa8b_47 later := reached_later h le
example : ¬ check_485bb695aa8b_47 20170131 ∧ check_485bb695aa8b_47 20170201 := by
  unfold check_485bb695aa8b_47 reached
  decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7f4c34d8333_36 := reached 20230101
theorem rule_d7f4c34d8333_36 (d : Nat) (h : check_d7f4c34d8333_36 d) (later : Nat) (le : d ≤ later) :
    check_d7f4c34d8333_36 later := reached_later h le
example : ¬ check_d7f4c34d8333_36 20221231 ∧ check_d7f4c34d8333_36 20230101 := by
  unfold check_d7f4c34d8333_36 reached
  decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第七十条（节选）　本条例自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94352a7cabee_70 := reached 19990701
theorem rule_94352a7cabee_70 (d : Nat) (h : check_94352a7cabee_70 d) (later : Nat) (le : d ≤ later) :
    check_94352a7cabee_70 later := reached_later h le
example : ¬ check_94352a7cabee_70 19990630 ∧ check_94352a7cabee_70 19990701 := by
  unfold check_94352a7cabee_70 reached
  decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53969ad9ee78_79 (published day : Nat) := reached published day
theorem rule_53969ad9ee78_79 (published d later : Nat) (h : check_53969ad9ee78_79 published d) (le : d ≤ later) :
    check_53969ad9ee78_79 published later := reached_later h le
example : ¬ check_53969ad9ee78_79 20240229 20240228 := by
  unfold check_53969ad9ee78_79 reached
  decide
example : check_53969ad9ee78_79 20240229 20240229 ∧ check_53969ad9ee78_79 20240229 20240301 := by
  unfold check_53969ad9ee78_79 reached
  decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四十四条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_573444d651a1_44 := reached 20091001
theorem rule_573444d651a1_44 (d : Nat) (h : check_573444d651a1_44 d) (later : Nat) (le : d ≤ later) :
    check_573444d651a1_44 later := reached_later h le
example : ¬ check_573444d651a1_44 20090930 ∧ check_573444d651a1_44 20091001 := by
  unfold check_573444d651a1_44 reached
  decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十五条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9964549933cd_45 := reached 20170801
theorem rule_9964549933cd_45 (d : Nat) (h : check_9964549933cd_45 d) (later : Nat) (le : d ≤ later) :
    check_9964549933cd_45 later := reached_later h le
example : ¬ check_9964549933cd_45 20170731 ∧ check_9964549933cd_45 20170801 := by
  unfold check_9964549933cd_45 reached
  decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二十八条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ca0e597db78_28 := reached 20050301
theorem rule_0ca0e597db78_28 (d : Nat) (h : check_0ca0e597db78_28 d) (later : Nat) (le : d ≤ later) :
    check_0ca0e597db78_28 later := reached_later h le
example : ¬ check_0ca0e597db78_28 20050228 ∧ check_0ca0e597db78_28 20050301 := by
  unfold check_0ca0e597db78_28 reached
  decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第九十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd73cbb174f5_95 := reached 20100101
theorem rule_cd73cbb174f5_95 (d : Nat) (h : check_cd73cbb174f5_95 d) (later : Nat) (le : d ≤ later) :
    check_cd73cbb174f5_95 later := reached_later h le
example : ¬ check_cd73cbb174f5_95 20091231 ∧ check_cd73cbb174f5_95 20100101 := by
  unfold check_cd73cbb174f5_95 reached
  decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第六十四条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d2d1d5d9e34_64 := reached 20120601
theorem rule_0d2d1d5d9e34_64 (d : Nat) (h : check_0d2d1d5d9e34_64 d) (later : Nat) (le : d ≤ later) :
    check_0d2d1d5d9e34_64 later := reached_later h le
example : ¬ check_0d2d1d5d9e34_64 20120531 ∧ check_0d2d1d5d9e34_64 20120601 := by
  unfold check_0d2d1d5d9e34_64 reached
  decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c351da1cef2c_67 (published day : Nat) := reached published day
theorem rule_c351da1cef2c_67 (published d later : Nat) (h : check_c351da1cef2c_67 published d) (le : d ≤ later) :
    check_c351da1cef2c_67 published later := reached_later h le
example : ¬ check_c351da1cef2c_67 20240229 20240228 := by
  unfold check_c351da1cef2c_67 reached
  decide
example : check_c351da1cef2c_67 20240229 20240229 ∧ check_c351da1cef2c_67 20240229 20240301 := by
  unfold check_c351da1cef2c_67 reached
  decide

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第三十条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67c3ed3cee5e_30 := reached 20150401
theorem rule_67c3ed3cee5e_30 (d : Nat) (h : check_67c3ed3cee5e_30 d) (later : Nat) (le : d ≤ later) :
    check_67c3ed3cee5e_30 later := reached_later h le
example : ¬ check_67c3ed3cee5e_30 20150331 ∧ check_67c3ed3cee5e_30 20150401 := by
  unfold check_67c3ed3cee5e_30 reached
  decide

end LocalLaw.Supplement
