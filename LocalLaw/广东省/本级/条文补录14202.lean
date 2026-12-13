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

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十九条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61ad0282761c_29 := reached 20221101
theorem rule_61ad0282761c_29 (d : Nat) (h : check_61ad0282761c_29 d) (later : Nat) (le : d ≤ later) :
    check_61ad0282761c_29 later := reached_later h le
example : ¬ check_61ad0282761c_29 20221031 ∧ check_61ad0282761c_29 20221101 := by
  unfold check_61ad0282761c_29 reached
  decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第三十五条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7155a6f3d66_35 := reached 20170501
theorem rule_d7155a6f3d66_35 (d : Nat) (h : check_d7155a6f3d66_35 d) (later : Nat) (le : d ≤ later) :
    check_d7155a6f3d66_35 later := reached_later h le
example : ¬ check_d7155a6f3d66_35 20170430 ∧ check_d7155a6f3d66_35 20170501 := by
  unfold check_d7155a6f3d66_35 reached
  decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第四十三条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ed78d4841c5_43 := reached 20060301
theorem rule_1ed78d4841c5_43 (d : Nat) (h : check_1ed78d4841c5_43 d) (later : Nat) (le : d ≤ later) :
    check_1ed78d4841c5_43 later := reached_later h le
example : ¬ check_1ed78d4841c5_43 20060228 ∧ check_1ed78d4841c5_43 20060301 := by
  unfold check_1ed78d4841c5_43 reached
  decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第四十三条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c63a87e21e80_43 := reached 20160701
theorem rule_c63a87e21e80_43 (d : Nat) (h : check_c63a87e21e80_43 d) (later : Nat) (le : d ≤ later) :
    check_c63a87e21e80_43 later := reached_later h le
example : ¬ check_c63a87e21e80_43 20160630 ∧ check_c63a87e21e80_43 20160701 := by
  unfold check_c63a87e21e80_43 reached
  decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第五十条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42a641fe546f_50 := reached 20091001
theorem rule_42a641fe546f_50 (d : Nat) (h : check_42a641fe546f_50 d) (later : Nat) (le : d ≤ later) :
    check_42a641fe546f_50 later := reached_later h le
example : ¬ check_42a641fe546f_50 20090930 ∧ check_42a641fe546f_50 20091001 := by
  unfold check_42a641fe546f_50 reached
  decide

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第四十二条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1606ed57b61b_42 := reached 20091001
theorem rule_1606ed57b61b_42 (d : Nat) (h : check_1606ed57b61b_42 d) (later : Nat) (le : d ≤ later) :
    check_1606ed57b61b_42 later := reached_later h le
example : ¬ check_1606ed57b61b_42 20090930 ∧ check_1606ed57b61b_42 20091001 := by
  unfold check_1606ed57b61b_42 reached
  decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dcb392ab084b_48 := reached 20150101
theorem rule_dcb392ab084b_48 (d : Nat) (h : check_dcb392ab084b_48 d) (later : Nat) (le : d ≤ later) :
    check_dcb392ab084b_48 later := reached_later h le
example : ¬ check_dcb392ab084b_48 20141231 ∧ check_dcb392ab084b_48 20150101 := by
  unfold check_dcb392ab084b_48 reached
  decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十六条（节选）　本条例自2008年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff0f08617738_46 := reached 20080401
theorem rule_ff0f08617738_46 (d : Nat) (h : check_ff0f08617738_46 d) (later : Nat) (le : d ≤ later) :
    check_ff0f08617738_46 later := reached_later h le
example : ¬ check_ff0f08617738_46 20080331 ∧ check_ff0f08617738_46 20080401 := by
  unfold check_ff0f08617738_46 reached
  decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第七十二条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9798e26ad56c_72 := reached 20111001
theorem rule_9798e26ad56c_72 (d : Nat) (h : check_9798e26ad56c_72 d) (later : Nat) (le : d ≤ later) :
    check_9798e26ad56c_72 later := reached_later h le
example : ¬ check_9798e26ad56c_72 20110930 ∧ check_9798e26ad56c_72 20111001 := by
  unfold check_9798e26ad56c_72 reached
  decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七十四条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_853061e5b1f4_74 := reached 20140501
theorem rule_853061e5b1f4_74 (d : Nat) (h : check_853061e5b1f4_74 d) (later : Nat) (le : d ≤ later) :
    check_853061e5b1f4_74 later := reached_later h le
example : ¬ check_853061e5b1f4_74 20140430 ∧ check_853061e5b1f4_74 20140501 := by
  unfold check_853061e5b1f4_74 reached
  decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86217c80e785_68 (published day : Nat) := reached published day
theorem rule_86217c80e785_68 (published d later : Nat) (h : check_86217c80e785_68 published d) (le : d ≤ later) :
    check_86217c80e785_68 published later := reached_later h le
example : ¬ check_86217c80e785_68 20240229 20240228 := by
  unfold check_86217c80e785_68 reached
  decide
example : check_86217c80e785_68 20240229 20240229 ∧ check_86217c80e785_68 20240229 20240301 := by
  unfold check_86217c80e785_68 reached
  decide

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十六条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb38f7e91d65_46 := reached 20171101
theorem rule_eb38f7e91d65_46 (d : Nat) (h : check_eb38f7e91d65_46 d) (later : Nat) (le : d ≤ later) :
    check_eb38f7e91d65_46 later := reached_later h le
example : ¬ check_eb38f7e91d65_46 20171031 ∧ check_eb38f7e91d65_46 20171101 := by
  unfold check_eb38f7e91d65_46 reached
  decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四十六条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f545c813c3d9_46 := reached 20111001
theorem rule_f545c813c3d9_46 (d : Nat) (h : check_f545c813c3d9_46 d) (later : Nat) (le : d ≤ later) :
    check_f545c813c3d9_46 later := reached_later h le
example : ¬ check_f545c813c3d9_46 20110930 ∧ check_f545c813c3d9_46 20111001 := by
  unfold check_f545c813c3d9_46 reached
  decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第五十七条（节选）　本条例自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_591612901918_57 := reached 20010501
theorem rule_591612901918_57 (d : Nat) (h : check_591612901918_57 d) (later : Nat) (le : d ≤ later) :
    check_591612901918_57 later := reached_later h le
example : ¬ check_591612901918_57 20010430 ∧ check_591612901918_57 20010501 := by
  unfold check_591612901918_57 reached
  decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第二十四条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25e18ebc5137_24 := reached 20090501
theorem rule_25e18ebc5137_24 (d : Nat) (h : check_25e18ebc5137_24 d) (later : Nat) (le : d ≤ later) :
    check_25e18ebc5137_24 later := reached_later h le
example : ¬ check_25e18ebc5137_24 20090430 ∧ check_25e18ebc5137_24 20090501 := by
  unfold check_25e18ebc5137_24 reached
  decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第七十五条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_963e732d8d37_75 := reached 20160901
theorem rule_963e732d8d37_75 (d : Nat) (h : check_963e732d8d37_75 d) (later : Nat) (le : d ≤ later) :
    check_963e732d8d37_75 later := reached_later h le
example : ¬ check_963e732d8d37_75 20160831 ∧ check_963e732d8d37_75 20160901 := by
  unfold check_963e732d8d37_75 reached
  decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第六十一条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a2b557dc59b_61 := reached 20151001
theorem rule_3a2b557dc59b_61 (d : Nat) (h : check_3a2b557dc59b_61 d) (later : Nat) (le : d ≤ later) :
    check_3a2b557dc59b_61 later := reached_later h le
example : ¬ check_3a2b557dc59b_61 20150930 ∧ check_3a2b557dc59b_61 20151001 := by
  unfold check_3a2b557dc59b_61 reached
  decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十五条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba9d2c273243_65 := reached 20100301
theorem rule_ba9d2c273243_65 (d : Nat) (h : check_ba9d2c273243_65 d) (later : Nat) (le : d ≤ later) :
    check_ba9d2c273243_65 later := reached_later h le
example : ¬ check_ba9d2c273243_65 20100228 ∧ check_ba9d2c273243_65 20100301 := by
  unfold check_ba9d2c273243_65 reached
  decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c7d64412b9d_36 (published day : Nat) := reached published day
theorem rule_9c7d64412b9d_36 (published d later : Nat) (h : check_9c7d64412b9d_36 published d) (le : d ≤ later) :
    check_9c7d64412b9d_36 published later := reached_later h le
example : ¬ check_9c7d64412b9d_36 20240229 20240228 := by
  unfold check_9c7d64412b9d_36 reached
  decide
example : check_9c7d64412b9d_36 20240229 20240229 ∧ check_9c7d64412b9d_36 20240229 20240301 := by
  unfold check_9c7d64412b9d_36 reached
  decide

end LocalLaw.Supplement
