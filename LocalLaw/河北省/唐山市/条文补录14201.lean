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

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第三十四条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5b6c16f48c5_34 := reached 20051101
theorem rule_e5b6c16f48c5_34 (d : Nat) (h : check_e5b6c16f48c5_34 d) (later : Nat) (le : d ≤ later) :
    check_e5b6c16f48c5_34 later := reached_later h le
example : ¬ check_e5b6c16f48c5_34 20051031 ∧ check_e5b6c16f48c5_34 20051101 := by
  unfold check_e5b6c16f48c5_34 reached
  decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第六十六条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d91180beef9_66 := reached 20190701
theorem rule_7d91180beef9_66 (d : Nat) (h : check_7d91180beef9_66 d) (later : Nat) (le : d ≤ later) :
    check_7d91180beef9_66 later := reached_later h le
example : ¬ check_7d91180beef9_66 20190630 ∧ check_7d91180beef9_66 20190701 := by
  unfold check_7d91180beef9_66 reached
  decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第四十三条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c68c1d4b17_43 := reached 20090101
theorem rule_95c68c1d4b17_43 (d : Nat) (h : check_95c68c1d4b17_43 d) (later : Nat) (le : d ≤ later) :
    check_95c68c1d4b17_43 later := reached_later h le
example : ¬ check_95c68c1d4b17_43 20081231 ∧ check_95c68c1d4b17_43 20090101 := by
  unfold check_95c68c1d4b17_43 reached
  decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第四十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac3e881e7463_40 := reached 20240101
theorem rule_ac3e881e7463_40 (d : Nat) (h : check_ac3e881e7463_40 d) (later : Nat) (le : d ≤ later) :
    check_ac3e881e7463_40 later := reached_later h le
example : ¬ check_ac3e881e7463_40 20231231 ∧ check_ac3e881e7463_40 20240101 := by
  unfold check_ac3e881e7463_40 reached
  decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第三十九条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ddfff664a6d_39 := reached 20030701
theorem rule_0ddfff664a6d_39 (d : Nat) (h : check_0ddfff664a6d_39 d) (later : Nat) (le : d ≤ later) :
    check_0ddfff664a6d_39 later := reached_later h le
example : ¬ check_0ddfff664a6d_39 20030630 ∧ check_0ddfff664a6d_39 20030701 := by
  unfold check_0ddfff664a6d_39 reached
  decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第六十条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f42f8f9dbd44_60 := reached 20180701
theorem rule_f42f8f9dbd44_60 (d : Nat) (h : check_f42f8f9dbd44_60 d) (later : Nat) (le : d ≤ later) :
    check_f42f8f9dbd44_60 later := reached_later h le
example : ¬ check_f42f8f9dbd44_60 20180630 ∧ check_f42f8f9dbd44_60 20180701 := by
  unfold check_f42f8f9dbd44_60 reached
  decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第八十五条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67ab0d795a1d_85 := reached 20131001
theorem rule_67ab0d795a1d_85 (d : Nat) (h : check_67ab0d795a1d_85 d) (later : Nat) (le : d ≤ later) :
    check_67ab0d795a1d_85 later := reached_later h le
example : ¬ check_67ab0d795a1d_85 20130930 ∧ check_67ab0d795a1d_85 20131001 := by
  unfold check_67ab0d795a1d_85 reached
  decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第六十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f7c494d0a49_61 := reached 20210101
theorem rule_8f7c494d0a49_61 (d : Nat) (h : check_8f7c494d0a49_61 d) (later : Nat) (le : d ≤ later) :
    check_8f7c494d0a49_61 later := reached_later h le
example : ¬ check_8f7c494d0a49_61 20201231 ∧ check_8f7c494d0a49_61 20210101 := by
  unfold check_8f7c494d0a49_61 reached
  decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第四十二条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c9bd2872cb0_42 := reached 20131101
theorem rule_2c9bd2872cb0_42 (d : Nat) (h : check_2c9bd2872cb0_42 d) (later : Nat) (le : d ≤ later) :
    check_2c9bd2872cb0_42 later := reached_later h le
example : ¬ check_2c9bd2872cb0_42 20131031 ∧ check_2c9bd2872cb0_42 20131101 := by
  unfold check_2c9bd2872cb0_42 reached
  decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a6112abb562_44 (published day : Nat) := reached published day
theorem rule_5a6112abb562_44 (published d later : Nat) (h : check_5a6112abb562_44 published d) (le : d ≤ later) :
    check_5a6112abb562_44 published later := reached_later h le
example : ¬ check_5a6112abb562_44 20240229 20240228 := by
  unfold check_5a6112abb562_44 reached
  decide
example : check_5a6112abb562_44 20240229 20240229 ∧ check_5a6112abb562_44 20240229 20240301 := by
  unfold check_5a6112abb562_44 reached
  decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第二十条（节选）　本规定自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30e7bc99428b_20 := reached 20191101
theorem rule_30e7bc99428b_20 (d : Nat) (h : check_30e7bc99428b_20 d) (later : Nat) (le : d ≤ later) :
    check_30e7bc99428b_20 later := reached_later h le
example : ¬ check_30e7bc99428b_20 20191031 ∧ check_30e7bc99428b_20 20191101 := by
  unfold check_30e7bc99428b_20 reached
  decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四十九条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_935e61382b9c_49 := reached 19980301
theorem rule_935e61382b9c_49 (d : Nat) (h : check_935e61382b9c_49 d) (later : Nat) (le : d ≤ later) :
    check_935e61382b9c_49 later := reached_later h le
example : ¬ check_935e61382b9c_49 19980228 ∧ check_935e61382b9c_49 19980301 := by
  unfold check_935e61382b9c_49 reached
  decide

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第二十一条（节选）　本条例自2022年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b49eaeb42fd1_21 := reached 20220501
theorem rule_b49eaeb42fd1_21 (d : Nat) (h : check_b49eaeb42fd1_21 d) (later : Nat) (le : d ≤ later) :
    check_b49eaeb42fd1_21 later := reached_later h le
example : ¬ check_b49eaeb42fd1_21 20220430 ∧ check_b49eaeb42fd1_21 20220501 := by
  unfold check_b49eaeb42fd1_21 reached
  decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第六十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_988c0010ec3c_60 := reached 20190101
theorem rule_988c0010ec3c_60 (d : Nat) (h : check_988c0010ec3c_60 d) (later : Nat) (le : d ≤ later) :
    check_988c0010ec3c_60 later := reached_later h le
example : ¬ check_988c0010ec3c_60 20181231 ∧ check_988c0010ec3c_60 20190101 := by
  unfold check_988c0010ec3c_60 reached
  decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第四十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0630051f09c8_49 := reached 20190901
theorem rule_0630051f09c8_49 (d : Nat) (h : check_0630051f09c8_49 d) (later : Nat) (le : d ≤ later) :
    check_0630051f09c8_49 later := reached_later h le
example : ¬ check_0630051f09c8_49 20190831 ∧ check_0630051f09c8_49 20190901 := by
  unfold check_0630051f09c8_49 reached
  decide

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c63d367dcba8_23 (published day : Nat) := reached published day
theorem rule_c63d367dcba8_23 (published d later : Nat) (h : check_c63d367dcba8_23 published d) (le : d ≤ later) :
    check_c63d367dcba8_23 published later := reached_later h le
example : ¬ check_c63d367dcba8_23 20240229 20240228 := by
  unfold check_c63d367dcba8_23 reached
  decide
example : check_c63d367dcba8_23 20240229 20240229 ∧ check_c63d367dcba8_23 20240229 20240301 := by
  unfold check_c63d367dcba8_23 reached
  decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ee9238dac74_29 (published day : Nat) := reached published day
theorem rule_1ee9238dac74_29 (published d later : Nat) (h : check_1ee9238dac74_29 published d) (le : d ≤ later) :
    check_1ee9238dac74_29 published later := reached_later h le
example : ¬ check_1ee9238dac74_29 20240229 20240228 := by
  unfold check_1ee9238dac74_29 reached
  decide
example : check_1ee9238dac74_29 20240229 20240229 ∧ check_1ee9238dac74_29 20240229 20240301 := by
  unfold check_1ee9238dac74_29 reached
  decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e9999bb8be1_32 (published day : Nat) := reached published day
theorem rule_1e9999bb8be1_32 (published d later : Nat) (h : check_1e9999bb8be1_32 published d) (le : d ≤ later) :
    check_1e9999bb8be1_32 published later := reached_later h le
example : ¬ check_1e9999bb8be1_32 20240229 20240228 := by
  unfold check_1e9999bb8be1_32 reached
  decide
example : check_1e9999bb8be1_32 20240229 20240229 ∧ check_1e9999bb8be1_32 20240229 20240301 := by
  unfold check_1e9999bb8be1_32 reached
  decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第四十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_931d96bd138a_46 := reached 20200101
theorem rule_931d96bd138a_46 (d : Nat) (h : check_931d96bd138a_46 d) (later : Nat) (le : d ≤ later) :
    check_931d96bd138a_46 later := reached_later h le
example : ¬ check_931d96bd138a_46 20191231 ∧ check_931d96bd138a_46 20200101 := by
  unfold check_931d96bd138a_46 reached
  decide

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第三十二条（节选）　本条例自2024年11月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a147b275d23_32 := reached 20241101
theorem rule_7a147b275d23_32 (d : Nat) (h : check_7a147b275d23_32 d) (later : Nat) (le : d ≤ later) :
    check_7a147b275d23_32 later := reached_later h le
example : ¬ check_7a147b275d23_32 20241031 ∧ check_7a147b275d23_32 20241101 := by
  unfold check_7a147b275d23_32 reached
  decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八十九条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25c00395baee_89 := reached 20260301
theorem rule_25c00395baee_89 (d : Nat) (h : check_25c00395baee_89 d) (later : Nat) (le : d ≤ later) :
    check_25c00395baee_89 later := reached_later h le
example : ¬ check_25c00395baee_89 20260228 ∧ check_25c00395baee_89 20260301 := by
  unfold check_25c00395baee_89 reached
  decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十七条（节选）　本条例自2005年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_effd397e1e1c_37 := reached 20050201
theorem rule_effd397e1e1c_37 (d : Nat) (h : check_effd397e1e1c_37 d) (later : Nat) (le : d ≤ later) :
    check_effd397e1e1c_37 later := reached_later h le
example : ¬ check_effd397e1e1c_37 20050131 ∧ check_effd397e1e1c_37 20050201 := by
  unfold check_effd397e1e1c_37 reached
  decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四十五条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eebbfd0624f9_45 := reached 20131001
theorem rule_eebbfd0624f9_45 (d : Nat) (h : check_eebbfd0624f9_45 d) (later : Nat) (le : d ≤ later) :
    check_eebbfd0624f9_45 later := reached_later h le
example : ¬ check_eebbfd0624f9_45 20130930 ∧ check_eebbfd0624f9_45 20131001 := by
  unfold check_eebbfd0624f9_45 reached
  decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第二十条（节选）　本规定自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70c5c3eef338_20 := reached 20240501
theorem rule_70c5c3eef338_20 (d : Nat) (h : check_70c5c3eef338_20 d) (later : Nat) (le : d ≤ later) :
    check_70c5c3eef338_20 later := reached_later h le
example : ¬ check_70c5c3eef338_20 20240430 ∧ check_70c5c3eef338_20 20240501 := by
  unfold check_70c5c3eef338_20 reached
  decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第四十一条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6489091798a8_41 := reached 20160601
theorem rule_6489091798a8_41 (d : Nat) (h : check_6489091798a8_41 d) (later : Nat) (le : d ≤ later) :
    check_6489091798a8_41 later := reached_later h le
example : ¬ check_6489091798a8_41 20160531 ∧ check_6489091798a8_41 20160601 := by
  unfold check_6489091798a8_41 reached
  decide

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第五十一条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd806be771ec_51 := reached 20210701
theorem rule_bd806be771ec_51 (d : Nat) (h : check_bd806be771ec_51 d) (later : Nat) (le : d ≤ later) :
    check_bd806be771ec_51 later := reached_later h le
example : ¬ check_bd806be771ec_51 20210630 ∧ check_bd806be771ec_51 20210701 := by
  unfold check_bd806be771ec_51 reached
  decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第五十三条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_514c960d3cd1_53 := reached 20150501
theorem rule_514c960d3cd1_53 (d : Nat) (h : check_514c960d3cd1_53 d) (later : Nat) (le : d ≤ later) :
    check_514c960d3cd1_53 later := reached_later h le
example : ¬ check_514c960d3cd1_53 20150430 ∧ check_514c960d3cd1_53 20150501 := by
  unfold check_514c960d3cd1_53 reached
  decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第三十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_481b91635ff2_37 := reached 20210901
theorem rule_481b91635ff2_37 (d : Nat) (h : check_481b91635ff2_37 d) (later : Nat) (le : d ≤ later) :
    check_481b91635ff2_37 later := reached_later h le
example : ¬ check_481b91635ff2_37 20210831 ∧ check_481b91635ff2_37 20210901 := by
  unfold check_481b91635ff2_37 reached
  decide

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十九条（节选）　本办法自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b15441ca0f6_19 := reached 20180101
theorem rule_6b15441ca0f6_19 (d : Nat) (h : check_6b15441ca0f6_19 d) (later : Nat) (le : d ≤ later) :
    check_6b15441ca0f6_19 later := reached_later h le
example : ¬ check_6b15441ca0f6_19 20171231 ∧ check_6b15441ca0f6_19 20180101 := by
  unfold check_6b15441ca0f6_19 reached
  decide

end LocalLaw.Supplement
