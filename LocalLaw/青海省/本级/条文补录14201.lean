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

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第四十三条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca7e241896f9_43 := reached 20150101
theorem rule_ca7e241896f9_43 (d : Nat) (h : check_ca7e241896f9_43 d) (later : Nat) (le : d ≤ later) :
    check_ca7e241896f9_43 later := reached_later h le
example : ¬ check_ca7e241896f9_43 20141231 ∧ check_ca7e241896f9_43 20150101 := by
  unfold check_ca7e241896f9_43 reached
  decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第四十一条（节选）　本条例自2003年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ca40e61779d_41 := reached 20030801
theorem rule_4ca40e61779d_41 (d : Nat) (h : check_4ca40e61779d_41 d) (later : Nat) (le : d ≤ later) :
    check_4ca40e61779d_41 later := reached_later h le
example : ¬ check_4ca40e61779d_41 20030731 ∧ check_4ca40e61779d_41 20030801 := by
  unfold check_4ca40e61779d_41 reached
  decide

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十七条（节选）　本条例自1990年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b97a36c3f65_47 := reached 19900501
theorem rule_9b97a36c3f65_47 (d : Nat) (h : check_9b97a36c3f65_47 d) (later : Nat) (le : d ≤ later) :
    check_9b97a36c3f65_47 later := reached_later h le
example : ¬ check_9b97a36c3f65_47 19900430 ∧ check_9b97a36c3f65_47 19900501 := by
  unfold check_9b97a36c3f65_47 reached
  decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aab7dead4818_24 (published day : Nat) := reached published day
theorem rule_aab7dead4818_24 (published d later : Nat) (h : check_aab7dead4818_24 published d) (le : d ≤ later) :
    check_aab7dead4818_24 published later := reached_later h le
example : ¬ check_aab7dead4818_24 20240229 20240228 := by
  unfold check_aab7dead4818_24 reached
  decide
example : check_aab7dead4818_24 20240229 20240229 ∧ check_aab7dead4818_24 20240229 20240301 := by
  unfold check_aab7dead4818_24 reached
  decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第七十六条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e847b4816944_76 := reached 20240301
theorem rule_e847b4816944_76 (d : Nat) (h : check_e847b4816944_76 d) (later : Nat) (le : d ≤ later) :
    check_e847b4816944_76 later := reached_later h le
example : ¬ check_e847b4816944_76 20240229 ∧ check_e847b4816944_76 20240301 := by
  unfold check_e847b4816944_76 reached
  decide

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第十六条（节选）　本规定自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd7700c51e5c_16 := reached 20010101
theorem rule_cd7700c51e5c_16 (d : Nat) (h : check_cd7700c51e5c_16 d) (later : Nat) (le : d ≤ later) :
    check_cd7700c51e5c_16 later := reached_later h le
example : ¬ check_cd7700c51e5c_16 20001231 ∧ check_cd7700c51e5c_16 20010101 := by
  unfold check_cd7700c51e5c_16 reached
  decide

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第五十三条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2000a668a9f_53 (published day : Nat) := reached published day
theorem rule_e2000a668a9f_53 (published d later : Nat) (h : check_e2000a668a9f_53 published d) (le : d ≤ later) :
    check_e2000a668a9f_53 published later := reached_later h le
example : ¬ check_e2000a668a9f_53 20240229 20240228 := by
  unfold check_e2000a668a9f_53 reached
  decide
example : check_e2000a668a9f_53 20240229 20240229 ∧ check_e2000a668a9f_53 20240229 20240301 := by
  unfold check_e2000a668a9f_53 reached
  decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十九条（节选）　本规则自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b84ce2eb02a2_69 := reached 20250301
theorem rule_b84ce2eb02a2_69 (d : Nat) (h : check_b84ce2eb02a2_69 d) (later : Nat) (le : d ≤ later) :
    check_b84ce2eb02a2_69 later := reached_later h le
example : ¬ check_b84ce2eb02a2_69 20250228 ∧ check_b84ce2eb02a2_69 20250301 := by
  unfold check_b84ce2eb02a2_69 reached
  decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第四十一条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b40bb51e2733_41 := reached 20051201
theorem rule_b40bb51e2733_41 (d : Nat) (h : check_b40bb51e2733_41 d) (later : Nat) (le : d ≤ later) :
    check_b40bb51e2733_41 later := reached_later h le
example : ¬ check_b40bb51e2733_41 20051130 ∧ check_b40bb51e2733_41 20051201 := by
  unfold check_b40bb51e2733_41 reached
  decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第四十六条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e4dd505878b_46 := reached 20140901
theorem rule_2e4dd505878b_46 (d : Nat) (h : check_2e4dd505878b_46 d) (later : Nat) (le : d ≤ later) :
    check_2e4dd505878b_46 later := reached_later h le
example : ¬ check_2e4dd505878b_46 20140831 ∧ check_2e4dd505878b_46 20140901 := by
  unfold check_2e4dd505878b_46 reached
  decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十六条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33061315807e_46 := reached 20090801
theorem rule_33061315807e_46 (d : Nat) (h : check_33061315807e_46 d) (later : Nat) (le : d ≤ later) :
    check_33061315807e_46 later := reached_later h le
example : ¬ check_33061315807e_46 20090731 ∧ check_33061315807e_46 20090801 := by
  unfold check_33061315807e_46 reached
  decide

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第四十三条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8c0584e3717_43 := reached 20221201
theorem rule_a8c0584e3717_43 (d : Nat) (h : check_a8c0584e3717_43 d) (later : Nat) (le : d ≤ later) :
    check_a8c0584e3717_43 later := reached_later h le
example : ¬ check_a8c0584e3717_43 20221130 ∧ check_a8c0584e3717_43 20221201 := by
  unfold check_a8c0584e3717_43 reached
  decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十六条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15f3f914075c_46 := reached 20171001
theorem rule_15f3f914075c_46 (d : Nat) (h : check_15f3f914075c_46 d) (later : Nat) (le : d ≤ later) :
    check_15f3f914075c_46 later := reached_later h le
example : ¬ check_15f3f914075c_46 20170930 ∧ check_15f3f914075c_46 20171001 := by
  unfold check_15f3f914075c_46 reached
  decide

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十八条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1da674b2f354_38 := reached 20050101
theorem rule_1da674b2f354_38 (d : Nat) (h : check_1da674b2f354_38 d) (later : Nat) (le : d ≤ later) :
    check_1da674b2f354_38 later := reached_later h le
example : ¬ check_1da674b2f354_38 20041231 ∧ check_1da674b2f354_38 20050101 := by
  unfold check_1da674b2f354_38 reached
  decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第三十五条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a241f85d914_35 := reached 20160201
theorem rule_4a241f85d914_35 (d : Nat) (h : check_4a241f85d914_35 d) (later : Nat) (le : d ≤ later) :
    check_4a241f85d914_35 later := reached_later h le
example : ¬ check_4a241f85d914_35 20160131 ∧ check_4a241f85d914_35 20160201 := by
  unfold check_4a241f85d914_35 reached
  decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十九条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f6298c8bfef_29 := reached 20080801
theorem rule_8f6298c8bfef_29 (d : Nat) (h : check_8f6298c8bfef_29 d) (later : Nat) (le : d ≤ later) :
    check_8f6298c8bfef_29 later := reached_later h le
example : ¬ check_8f6298c8bfef_29 20080731 ∧ check_8f6298c8bfef_29 20080801 := by
  unfold check_8f6298c8bfef_29 reached
  decide

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十八条（节选）　本规定自1999年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19b73bc83fbb_28 := reached 19990201
theorem rule_19b73bc83fbb_28 (d : Nat) (h : check_19b73bc83fbb_28 d) (later : Nat) (le : d ≤ later) :
    check_19b73bc83fbb_28 later := reached_later h le
example : ¬ check_19b73bc83fbb_28 19990131 ∧ check_19b73bc83fbb_28 19990201 := by
  unfold check_19b73bc83fbb_28 reached
  decide

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十九条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5cdea476cfb_29 := reached 20161001
theorem rule_a5cdea476cfb_29 (d : Nat) (h : check_a5cdea476cfb_29 d) (later : Nat) (le : d ≤ later) :
    check_a5cdea476cfb_29 later := reached_later h le
example : ¬ check_a5cdea476cfb_29 20160930 ∧ check_a5cdea476cfb_29 20161001 := by
  unfold check_a5cdea476cfb_29 reached
  decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十九条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10e746c3e530_59 := reached 20141001
theorem rule_10e746c3e530_59 (d : Nat) (h : check_10e746c3e530_59 d) (later : Nat) (le : d ≤ later) :
    check_10e746c3e530_59 later := reached_later h le
example : ¬ check_10e746c3e530_59 20140930 ∧ check_10e746c3e530_59 20141001 := by
  unfold check_10e746c3e530_59 reached
  decide

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十六条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_725980c6b219_76 := reached 20240801
theorem rule_725980c6b219_76 (d : Nat) (h : check_725980c6b219_76 d) (later : Nat) (le : d ≤ later) :
    check_725980c6b219_76 later := reached_later h le
example : ¬ check_725980c6b219_76 20240731 ∧ check_725980c6b219_76 20240801 := by
  unfold check_725980c6b219_76 reached
  decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十八条（节选）　本条例自2026年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97e01ac587f5_58 := reached 20260801
theorem rule_97e01ac587f5_58 (d : Nat) (h : check_97e01ac587f5_58 d) (later : Nat) (le : d ≤ later) :
    check_97e01ac587f5_58 later := reached_later h le
example : ¬ check_97e01ac587f5_58 20260731 ∧ check_97e01ac587f5_58 20260801 := by
  unfold check_97e01ac587f5_58 reached
  decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第四十一条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a5f89e11c3b_41 := reached 20040301
theorem rule_1a5f89e11c3b_41 (d : Nat) (h : check_1a5f89e11c3b_41 d) (later : Nat) (le : d ≤ later) :
    check_1a5f89e11c3b_41 later := reached_later h le
example : ¬ check_1a5f89e11c3b_41 20040229 ∧ check_1a5f89e11c3b_41 20040301 := by
  unfold check_1a5f89e11c3b_41 reached
  decide

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第二十一条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fb85d647a08_21 := reached 20121201
theorem rule_7fb85d647a08_21 (d : Nat) (h : check_7fb85d647a08_21 d) (later : Nat) (le : d ≤ later) :
    check_7fb85d647a08_21 later := reached_later h le
example : ¬ check_7fb85d647a08_21 20121130 ∧ check_7fb85d647a08_21 20121201 := by
  unfold check_7fb85d647a08_21 reached
  decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十七条（节选）　本条例自2000年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbe7b8f32a14_47 := reached 20000601
theorem rule_fbe7b8f32a14_47 (d : Nat) (h : check_fbe7b8f32a14_47 d) (later : Nat) (le : d ≤ later) :
    check_fbe7b8f32a14_47 later := reached_later h le
example : ¬ check_fbe7b8f32a14_47 20000531 ∧ check_fbe7b8f32a14_47 20000601 := by
  unfold check_fbe7b8f32a14_47 reached
  decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第五十八条（节选）　本条例自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_938f4dc14bcd_58 := reached 20190201
theorem rule_938f4dc14bcd_58 (d : Nat) (h : check_938f4dc14bcd_58 d) (later : Nat) (le : d ≤ later) :
    check_938f4dc14bcd_58 later := reached_later h le
example : ¬ check_938f4dc14bcd_58 20190131 ∧ check_938f4dc14bcd_58 20190201 := by
  unfold check_938f4dc14bcd_58 reached
  decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第七十一条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3c20823b84a_71 := reached 20211001
theorem rule_f3c20823b84a_71 (d : Nat) (h : check_f3c20823b84a_71 d) (later : Nat) (le : d ≤ later) :
    check_f3c20823b84a_71 later := reached_later h le
example : ¬ check_f3c20823b84a_71 20210930 ∧ check_f3c20823b84a_71 20211001 := by
  unfold check_f3c20823b84a_71 reached
  decide

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第六十条（节选）　本办法自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_824ff4829c3a_60 := reached 20091201
theorem rule_824ff4829c3a_60 (d : Nat) (h : check_824ff4829c3a_60 d) (later : Nat) (le : d ≤ later) :
    check_824ff4829c3a_60 later := reached_later h le
example : ¬ check_824ff4829c3a_60 20091130 ∧ check_824ff4829c3a_60 20091201 := by
  unfold check_824ff4829c3a_60 reached
  decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第三十一条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21f017c20b8f_31 := reached 20041001
theorem rule_21f017c20b8f_31 (d : Nat) (h : check_21f017c20b8f_31 d) (later : Nat) (le : d ≤ later) :
    check_21f017c20b8f_31 later := reached_later h le
example : ¬ check_21f017c20b8f_31 20040930 ∧ check_21f017c20b8f_31 20041001 := by
  unfold check_21f017c20b8f_31 reached
  decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第三十二条（节选）　本办法自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68c14068fbf3_32 := reached 19990701
theorem rule_68c14068fbf3_32 (d : Nat) (h : check_68c14068fbf3_32 d) (later : Nat) (le : d ≤ later) :
    check_68c14068fbf3_32 later := reached_later h le
example : ¬ check_68c14068fbf3_32 19990630 ∧ check_68c14068fbf3_32 19990701 := by
  unfold check_68c14068fbf3_32 reached
  decide

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第四十一条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f743455ffc4_41 := reached 20100301
theorem rule_3f743455ffc4_41 (d : Nat) (h : check_3f743455ffc4_41 d) (later : Nat) (le : d ≤ later) :
    check_3f743455ffc4_41 later := reached_later h le
example : ¬ check_3f743455ffc4_41 20100228 ∧ check_3f743455ffc4_41 20100301 := by
  unfold check_3f743455ffc4_41 reached
  decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第六十条（节选）　本办法自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29cdf146ee94_60 := reached 20081001
theorem rule_29cdf146ee94_60 (d : Nat) (h : check_29cdf146ee94_60 d) (later : Nat) (le : d ≤ later) :
    check_29cdf146ee94_60 later := reached_later h le
example : ¬ check_29cdf146ee94_60 20080930 ∧ check_29cdf146ee94_60 20081001 := by
  unfold check_29cdf146ee94_60 reached
  decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十八条（节选）　本办法自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06da40a84176_68 := reached 20120301
theorem rule_06da40a84176_68 (d : Nat) (h : check_06da40a84176_68 d) (later : Nat) (le : d ≤ later) :
    check_06da40a84176_68 later := reached_later h le
example : ¬ check_06da40a84176_68 20120229 ∧ check_06da40a84176_68 20120301 := by
  unfold check_06da40a84176_68 reached
  decide

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十七条（节选）　本办法自1994年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e3d8934cd13_27 := reached 19941001
theorem rule_2e3d8934cd13_27 (d : Nat) (h : check_2e3d8934cd13_27 d) (later : Nat) (le : d ≤ later) :
    check_2e3d8934cd13_27 later := reached_later h le
example : ¬ check_2e3d8934cd13_27 19940930 ∧ check_2e3d8934cd13_27 19941001 := by
  unfold check_2e3d8934cd13_27 reached
  decide

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第三十一条（节选）　本办法自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bce4ed058a1_31 := reached 19990701
theorem rule_3bce4ed058a1_31 (d : Nat) (h : check_3bce4ed058a1_31 d) (later : Nat) (le : d ≤ later) :
    check_3bce4ed058a1_31 later := reached_later h le
example : ¬ check_3bce4ed058a1_31 19990630 ∧ check_3bce4ed058a1_31 19990701 := by
  unfold check_3bce4ed058a1_31 reached
  decide

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第四十条（节选）　本办法自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfad5a081c20_40 := reached 20091201
theorem rule_dfad5a081c20_40 (d : Nat) (h : check_dfad5a081c20_40 d) (later : Nat) (le : d ≤ later) :
    check_dfad5a081c20_40 later := reached_later h le
example : ¬ check_dfad5a081c20_40 20091130 ∧ check_dfad5a081c20_40 20091201 := by
  unfold check_dfad5a081c20_40 reached
  decide

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二十四条（节选）　本办法自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34be0b939556_24 := reached 19970101
theorem rule_34be0b939556_24 (d : Nat) (h : check_34be0b939556_24 d) (later : Nat) (le : d ≤ later) :
    check_34be0b939556_24 later := reached_later h le
example : ¬ check_34be0b939556_24 19961231 ∧ check_34be0b939556_24 19970101 := by
  unfold check_34be0b939556_24 reached
  decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第四十一条（节选）　本办法自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9776e78a871_41 := reached 20040101
theorem rule_d9776e78a871_41 (d : Nat) (h : check_d9776e78a871_41 d) (later : Nat) (le : d ≤ later) :
    check_d9776e78a871_41 later := reached_later h le
example : ¬ check_d9776e78a871_41 20031231 ∧ check_d9776e78a871_41 20040101 := by
  unfold check_d9776e78a871_41 reached
  decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第六十三条（节选）　本办法自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b050fcd417b2_63 := reached 20120201
theorem rule_b050fcd417b2_63 (d : Nat) (h : check_b050fcd417b2_63 d) (later : Nat) (le : d ≤ later) :
    check_b050fcd417b2_63 later := reached_later h le
example : ¬ check_b050fcd417b2_63 20120131 ∧ check_b050fcd417b2_63 20120201 := by
  unfold check_b050fcd417b2_63 reached
  decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四十五条（节选）　本办法自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_655de84c6799_45 := reached 20171201
theorem rule_655de84c6799_45 (d : Nat) (h : check_655de84c6799_45 d) (later : Nat) (le : d ≤ later) :
    check_655de84c6799_45 later := reached_later h le
example : ¬ check_655de84c6799_45 20171130 ∧ check_655de84c6799_45 20171201 := by
  unfold check_655de84c6799_45 reached
  decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十八条（节选）　本办法自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fb228e6e27c_38 := reached 20030201
theorem rule_6fb228e6e27c_38 (d : Nat) (h : check_6fb228e6e27c_38 d) (later : Nat) (le : d ≤ later) :
    check_6fb228e6e27c_38 later := reached_later h le
example : ¬ check_6fb228e6e27c_38 20030131 ∧ check_6fb228e6e27c_38 20030201 := by
  unfold check_6fb228e6e27c_38 reached
  decide

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第三十七条（节选）　本办法自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2d07e3a94ca_37 := reached 20160601
theorem rule_c2d07e3a94ca_37 (d : Nat) (h : check_c2d07e3a94ca_37 d) (later : Nat) (le : d ≤ later) :
    check_c2d07e3a94ca_37 later := reached_later h le
example : ¬ check_c2d07e3a94ca_37 20160531 ∧ check_c2d07e3a94ca_37 20160601 := by
  unfold check_c2d07e3a94ca_37 reached
  decide

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第四十九条（节选）　本办法自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df3cae04d503_49 := reached 20050801
theorem rule_df3cae04d503_49 (d : Nat) (h : check_df3cae04d503_49 d) (later : Nat) (le : d ≤ later) :
    check_df3cae04d503_49 later := reached_later h le
example : ¬ check_df3cae04d503_49 20050731 ∧ check_df3cae04d503_49 20050801 := by
  unfold check_df3cae04d503_49 reached
  decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第五十二条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21a7bf31c675_52 := reached 20060101
theorem rule_21a7bf31c675_52 (d : Nat) (h : check_21a7bf31c675_52 d) (later : Nat) (le : d ≤ later) :
    check_21a7bf31c675_52 later := reached_later h le
example : ¬ check_21a7bf31c675_52 20051231 ∧ check_21a7bf31c675_52 20060101 := by
  unfold check_21a7bf31c675_52 reached
  decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第四十二条（节选）　本办法自1992年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0f29f0a6fec_42 := reached 19920401
theorem rule_a0f29f0a6fec_42 (d : Nat) (h : check_a0f29f0a6fec_42 d) (later : Nat) (le : d ≤ later) :
    check_a0f29f0a6fec_42 later := reached_later h le
example : ¬ check_a0f29f0a6fec_42 19920331 ∧ check_a0f29f0a6fec_42 19920401 := by
  unfold check_a0f29f0a6fec_42 reached
  decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第三十条（节选）　本办法自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb302f924219_30 := reached 20170901
theorem rule_cb302f924219_30 (d : Nat) (h : check_cb302f924219_30 d) (later : Nat) (le : d ≤ later) :
    check_cb302f924219_30 later := reached_later h le
example : ¬ check_cb302f924219_30 20170831 ∧ check_cb302f924219_30 20170901 := by
  unfold check_cb302f924219_30 reached
  decide

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四十四条（节选）　本办法自1995年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92ee84967417_44 := reached 19950501
theorem rule_92ee84967417_44 (d : Nat) (h : check_92ee84967417_44 d) (later : Nat) (le : d ≤ later) :
    check_92ee84967417_44 later := reached_later h le
example : ¬ check_92ee84967417_44 19950430 ∧ check_92ee84967417_44 19950501 := by
  unfold check_92ee84967417_44 reached
  decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五十六条（节选）　本办法自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7cf16e358ea_56 := reached 20110901
theorem rule_c7cf16e358ea_56 (d : Nat) (h : check_c7cf16e358ea_56 d) (later : Nat) (le : d ≤ later) :
    check_c7cf16e358ea_56 later := reached_later h le
example : ¬ check_c7cf16e358ea_56 20110831 ∧ check_c7cf16e358ea_56 20110901 := by
  unfold check_c7cf16e358ea_56 reached
  decide

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十八条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4ff5d87c899_68 := reached 20080101
theorem rule_d4ff5d87c899_68 (d : Nat) (h : check_d4ff5d87c899_68 d) (later : Nat) (le : d ≤ later) :
    check_d4ff5d87c899_68 later := reached_later h le
example : ¬ check_d4ff5d87c899_68 20071231 ∧ check_d4ff5d87c899_68 20080101 := by
  unfold check_d4ff5d87c899_68 reached
  decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十六条（节选）　本办法自2007年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_066e86fbdc3a_76 := reached 20070801
theorem rule_066e86fbdc3a_76 (d : Nat) (h : check_066e86fbdc3a_76 d) (later : Nat) (le : d ≤ later) :
    check_066e86fbdc3a_76 later := reached_later h le
example : ¬ check_066e86fbdc3a_76 20070731 ∧ check_066e86fbdc3a_76 20070801 := by
  unfold check_066e86fbdc3a_76 reached
  decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第二十二条（节选）　本办法自1991年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50a0708a700a_22 := reached 19910501
theorem rule_50a0708a700a_22 (d : Nat) (h : check_50a0708a700a_22 d) (later : Nat) (le : d ≤ later) :
    check_50a0708a700a_22 later := reached_later h le
example : ¬ check_50a0708a700a_22 19910430 ∧ check_50a0708a700a_22 19910501 := by
  unfold check_50a0708a700a_22 reached
  decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第四十一条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37664d9b87a1_41 := reached 20040101
theorem rule_37664d9b87a1_41 (d : Nat) (h : check_37664d9b87a1_41 d) (later : Nat) (le : d ≤ later) :
    check_37664d9b87a1_41 later := reached_later h le
example : ¬ check_37664d9b87a1_41 20031231 ∧ check_37664d9b87a1_41 20040101 := by
  unfold check_37664d9b87a1_41 reached
  decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第三十一条（节选）　本条例自1999年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0466b24a3275_31 := reached 19990901
theorem rule_0466b24a3275_31 (d : Nat) (h : check_0466b24a3275_31 d) (later : Nat) (le : d ≤ later) :
    check_0466b24a3275_31 later := reached_later h le
example : ¬ check_0466b24a3275_31 19990831 ∧ check_0466b24a3275_31 19990901 := by
  unfold check_0466b24a3275_31 reached
  decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第五十九条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b7d01b36648_59 := reached 20170301
theorem rule_6b7d01b36648_59 (d : Nat) (h : check_6b7d01b36648_59 d) (later : Nat) (le : d ≤ later) :
    check_6b7d01b36648_59 later := reached_later h le
example : ¬ check_6b7d01b36648_59 20170228 ∧ check_6b7d01b36648_59 20170301 := by
  unfold check_6b7d01b36648_59 reached
  decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第五十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a93a589f7836_51 (published day : Nat) := reached published day
theorem rule_a93a589f7836_51 (published d later : Nat) (h : check_a93a589f7836_51 published d) (le : d ≤ later) :
    check_a93a589f7836_51 published later := reached_later h le
example : ¬ check_a93a589f7836_51 20240229 20240228 := by
  unfold check_a93a589f7836_51 reached
  decide
example : check_a93a589f7836_51 20240229 20240229 ∧ check_a93a589f7836_51 20240229 20240301 := by
  unfold check_a93a589f7836_51 reached
  decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第五十二条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73df013f4bfe_52 := reached 20111201
theorem rule_73df013f4bfe_52 (d : Nat) (h : check_73df013f4bfe_52 d) (later : Nat) (le : d ≤ later) :
    check_73df013f4bfe_52 later := reached_later h le
example : ¬ check_73df013f4bfe_52 20111130 ∧ check_73df013f4bfe_52 20111201 := by
  unfold check_73df013f4bfe_52 reached
  decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第四十四条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36f94840e319_44 := reached 20000901
theorem rule_36f94840e319_44 (d : Nat) (h : check_36f94840e319_44 d) (later : Nat) (le : d ≤ later) :
    check_36f94840e319_44 later := reached_later h le
example : ¬ check_36f94840e319_44 20000831 ∧ check_36f94840e319_44 20000901 := by
  unfold check_36f94840e319_44 reached
  decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第四十二条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88d50fc3e043_42 := reached 20061001
theorem rule_88d50fc3e043_42 (d : Nat) (h : check_88d50fc3e043_42 d) (later : Nat) (le : d ≤ later) :
    check_88d50fc3e043_42 later := reached_later h le
example : ¬ check_88d50fc3e043_42 20060930 ∧ check_88d50fc3e043_42 20061001 := by
  unfold check_88d50fc3e043_42 reached
  decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第四十八条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6da46b3c6fbf_48 := reached 20150601
theorem rule_6da46b3c6fbf_48 (d : Nat) (h : check_6da46b3c6fbf_48 d) (later : Nat) (le : d ≤ later) :
    check_6da46b3c6fbf_48 later := reached_later h le
example : ¬ check_6da46b3c6fbf_48 20150531 ∧ check_6da46b3c6fbf_48 20150601 := by
  unfold check_6da46b3c6fbf_48 reached
  decide

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第三十二条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5ccae2ed23d_32 := reached 20240801
theorem rule_a5ccae2ed23d_32 (d : Nat) (h : check_a5ccae2ed23d_32 d) (later : Nat) (le : d ≤ later) :
    check_a5ccae2ed23d_32 later := reached_later h le
example : ¬ check_a5ccae2ed23d_32 20240731 ∧ check_a5ccae2ed23d_32 20240801 := by
  unfold check_a5ccae2ed23d_32 reached
  decide

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第二十六条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f407cb3cd8e6_26 := reached 20120601
theorem rule_f407cb3cd8e6_26 (d : Nat) (h : check_f407cb3cd8e6_26 d) (later : Nat) (le : d ≤ later) :
    check_f407cb3cd8e6_26 later := reached_later h le
example : ¬ check_f407cb3cd8e6_26 20120531 ∧ check_f407cb3cd8e6_26 20120601 := by
  unfold check_f407cb3cd8e6_26 reached
  decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第二十二条（节选）　本规定自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5aace081283_22 := reached 20251001
theorem rule_b5aace081283_22 (d : Nat) (h : check_b5aace081283_22 d) (later : Nat) (le : d ≤ later) :
    check_b5aace081283_22 later := reached_later h le
example : ¬ check_b5aace081283_22 20250930 ∧ check_b5aace081283_22 20251001 := by
  unfold check_b5aace081283_22 reached
  decide

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第四十三条（节选）　本条例自2025年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_949359fca10f_43 := reached 20250501
theorem rule_949359fca10f_43 (d : Nat) (h : check_949359fca10f_43 d) (later : Nat) (le : d ≤ later) :
    check_949359fca10f_43 later := reached_later h le
example : ¬ check_949359fca10f_43 20250430 ∧ check_949359fca10f_43 20250501 := by
  unfold check_949359fca10f_43 reached
  decide

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第十五条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4a70640f0d7_15 := reached 20010701
theorem rule_f4a70640f0d7_15 (d : Nat) (h : check_f4a70640f0d7_15 d) (later : Nat) (le : d ≤ later) :
    check_f4a70640f0d7_15 later := reached_later h le
example : ¬ check_f4a70640f0d7_15 20010630 ∧ check_f4a70640f0d7_15 20010701 := by
  unfold check_f4a70640f0d7_15 reached
  decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第五十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_886bc59cec07_54 := reached 20140101
theorem rule_886bc59cec07_54 (d : Nat) (h : check_886bc59cec07_54 d) (later : Nat) (le : d ≤ later) :
    check_886bc59cec07_54 later := reached_later h le
example : ¬ check_886bc59cec07_54 20131231 ∧ check_886bc59cec07_54 20140101 := by
  unfold check_886bc59cec07_54 reached
  decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第八十二条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5747f0801cf_82 := reached 20150701
theorem rule_e5747f0801cf_82 (d : Nat) (h : check_e5747f0801cf_82 d) (later : Nat) (le : d ≤ later) :
    check_e5747f0801cf_82 later := reached_later h le
example : ¬ check_e5747f0801cf_82 20150630 ∧ check_e5747f0801cf_82 20150701 := by
  unfold check_e5747f0801cf_82 reached
  decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第四十二条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78c568db1442_42 := reached 20181201
theorem rule_78c568db1442_42 (d : Nat) (h : check_78c568db1442_42 d) (later : Nat) (le : d ≤ later) :
    check_78c568db1442_42 later := reached_later h le
example : ¬ check_78c568db1442_42 20181130 ∧ check_78c568db1442_42 20181201 := by
  unfold check_78c568db1442_42 reached
  decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第五十一条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f59bb485620d_51 := reached 20221001
theorem rule_f59bb485620d_51 (d : Nat) (h : check_f59bb485620d_51 d) (later : Nat) (le : d ≤ later) :
    check_f59bb485620d_51 later := reached_later h le
example : ¬ check_f59bb485620d_51 20220930 ∧ check_f59bb485620d_51 20221001 := by
  unfold check_f59bb485620d_51 reached
  decide

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第四十三条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39a728ffefc6_43 := reached 20241001
theorem rule_39a728ffefc6_43 (d : Nat) (h : check_39a728ffefc6_43 d) (later : Nat) (le : d ≤ later) :
    check_39a728ffefc6_43 later := reached_later h le
example : ¬ check_39a728ffefc6_43 20240930 ∧ check_39a728ffefc6_43 20241001 := by
  unfold check_39a728ffefc6_43 reached
  decide

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十六条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d4de8d3b67a_36 := reached 20161201
theorem rule_5d4de8d3b67a_36 (d : Nat) (h : check_5d4de8d3b67a_36 d) (later : Nat) (le : d ≤ later) :
    check_5d4de8d3b67a_36 later := reached_later h le
example : ¬ check_5d4de8d3b67a_36 20161130 ∧ check_5d4de8d3b67a_36 20161201 := by
  unfold check_5d4de8d3b67a_36 reached
  decide

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十五条（节选）　本条例自1998年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bed4676d564_25 := reached 19980701
theorem rule_9bed4676d564_25 (d : Nat) (h : check_9bed4676d564_25 d) (later : Nat) (le : d ≤ later) :
    check_9bed4676d564_25 later := reached_later h le
example : ¬ check_9bed4676d564_25 19980630 ∧ check_9bed4676d564_25 19980701 := by
  unfold check_9bed4676d564_25 reached
  decide

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第三十二条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c0ae4883950_32 := reached 20060501
theorem rule_1c0ae4883950_32 (d : Nat) (h : check_1c0ae4883950_32 d) (later : Nat) (le : d ≤ later) :
    check_1c0ae4883950_32 later := reached_later h le
example : ¬ check_1c0ae4883950_32 20060430 ∧ check_1c0ae4883950_32 20060501 := by
  unfold check_1c0ae4883950_32 reached
  decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第五十五条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_522700cae99f_55 := reached 20120801
theorem rule_522700cae99f_55 (d : Nat) (h : check_522700cae99f_55 d) (later : Nat) (le : d ≤ later) :
    check_522700cae99f_55 later := reached_later h le
example : ¬ check_522700cae99f_55 20120731 ∧ check_522700cae99f_55 20120801 := by
  unfold check_522700cae99f_55 reached
  decide

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第二十三条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cfdc4feda78_23 := reached 20251001
theorem rule_2cfdc4feda78_23 (d : Nat) (h : check_2cfdc4feda78_23 d) (later : Nat) (le : d ≤ later) :
    check_2cfdc4feda78_23 later := reached_later h le
example : ¬ check_2cfdc4feda78_23 20250930 ∧ check_2cfdc4feda78_23 20251001 := by
  unfold check_2cfdc4feda78_23 reached
  decide

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四十五条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_485e4db4bdc5_45 := reached 20010801
theorem rule_485e4db4bdc5_45 (d : Nat) (h : check_485e4db4bdc5_45 d) (later : Nat) (le : d ≤ later) :
    check_485e4db4bdc5_45 later := reached_later h le
example : ¬ check_485e4db4bdc5_45 20010731 ∧ check_485e4db4bdc5_45 20010801 := by
  unfold check_485e4db4bdc5_45 reached
  decide

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十六条（节选）　本条例自1996年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ae117306670_26 := reached 19960401
theorem rule_0ae117306670_26 (d : Nat) (h : check_0ae117306670_26 d) (later : Nat) (le : d ≤ later) :
    check_0ae117306670_26 later := reached_later h le
example : ¬ check_0ae117306670_26 19960331 ∧ check_0ae117306670_26 19960401 := by
  unfold check_0ae117306670_26 reached
  decide

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第三十二条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_889904a46535_32 := reached 20040801
theorem rule_889904a46535_32 (d : Nat) (h : check_889904a46535_32 d) (later : Nat) (le : d ≤ later) :
    check_889904a46535_32 later := reached_later h le
example : ¬ check_889904a46535_32 20040731 ∧ check_889904a46535_32 20040801 := by
  unfold check_889904a46535_32 reached
  decide

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第三十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b67ee5ada2f_32 := reached 20180101
theorem rule_3b67ee5ada2f_32 (d : Nat) (h : check_3b67ee5ada2f_32 d) (later : Nat) (le : d ≤ later) :
    check_3b67ee5ada2f_32 later := reached_later h le
example : ¬ check_3b67ee5ada2f_32 20171231 ∧ check_3b67ee5ada2f_32 20180101 := by
  unfold check_3b67ee5ada2f_32 reached
  decide

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十九条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b44766a6920_69 := reached 20060701
theorem rule_2b44766a6920_69 (d : Nat) (h : check_2b44766a6920_69 d) (later : Nat) (le : d ≤ later) :
    check_2b44766a6920_69 later := reached_later h le
example : ¬ check_2b44766a6920_69 20060630 ∧ check_2b44766a6920_69 20060701 := by
  unfold check_2b44766a6920_69 reached
  decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第六十四条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66dc5d6ff3a0_64 := reached 20141001
theorem rule_66dc5d6ff3a0_64 (d : Nat) (h : check_66dc5d6ff3a0_64 d) (later : Nat) (le : d ≤ later) :
    check_66dc5d6ff3a0_64 later := reached_later h le
example : ¬ check_66dc5d6ff3a0_64 20140930 ∧ check_66dc5d6ff3a0_64 20141001 := by
  unfold check_66dc5d6ff3a0_64 reached
  decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第五十二条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53400582515a_52 := reached 20151201
theorem rule_53400582515a_52 (d : Nat) (h : check_53400582515a_52 d) (later : Nat) (le : d ≤ later) :
    check_53400582515a_52 later := reached_later h le
example : ¬ check_53400582515a_52 20151130 ∧ check_53400582515a_52 20151201 := by
  unfold check_53400582515a_52 reached
  decide

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第二十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a90a90ede142_25 := reached 20100101
theorem rule_a90a90ede142_25 (d : Nat) (h : check_a90a90ede142_25 d) (later : Nat) (le : d ≤ later) :
    check_a90a90ede142_25 later := reached_later h le
example : ¬ check_a90a90ede142_25 20091231 ∧ check_a90a90ede142_25 20100101 := by
  unfold check_a90a90ede142_25 reached
  decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六十四条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0da8de37db15_64 := reached 20220101
theorem rule_0da8de37db15_64 (d : Nat) (h : check_0da8de37db15_64 d) (later : Nat) (le : d ≤ later) :
    check_0da8de37db15_64 later := reached_later h le
example : ¬ check_0da8de37db15_64 20211231 ∧ check_0da8de37db15_64 20220101 := by
  unfold check_0da8de37db15_64 reached
  decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第五十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_356f829d330f_56 := reached 20170101
theorem rule_356f829d330f_56 (d : Nat) (h : check_356f829d330f_56 d) (later : Nat) (le : d ≤ later) :
    check_356f829d330f_56 later := reached_later h le
example : ¬ check_356f829d330f_56 20161231 ∧ check_356f829d330f_56 20170101 := by
  unfold check_356f829d330f_56 reached
  decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第四十六条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_138ffd036f79_46 := reached 20120601
theorem rule_138ffd036f79_46 (d : Nat) (h : check_138ffd036f79_46 d) (later : Nat) (le : d ≤ later) :
    check_138ffd036f79_46 later := reached_later h le
example : ¬ check_138ffd036f79_46 20120531 ∧ check_138ffd036f79_46 20120601 := by
  unfold check_138ffd036f79_46 reached
  decide

end LocalLaw.Supplement
