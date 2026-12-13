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

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三十五条（节选）　本规定自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c70014a067ec_35 := reached 20150101
theorem rule_c70014a067ec_35 (d : Nat) (h : check_c70014a067ec_35 d) (later : Nat) (le : d ≤ later) :
    check_c70014a067ec_35 later := reached_later h le
example : ¬ check_c70014a067ec_35 20141231 ∧ check_c70014a067ec_35 20150101 := by
  unfold check_c70014a067ec_35 reached
  decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三十九条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be37a6e5850b_39 := reached 20040701
theorem rule_be37a6e5850b_39 (d : Nat) (h : check_be37a6e5850b_39 d) (later : Nat) (le : d ≤ later) :
    check_be37a6e5850b_39 later := reached_later h le
example : ¬ check_be37a6e5850b_39 20040630 ∧ check_be37a6e5850b_39 20040701 := by
  unfold check_be37a6e5850b_39 reached
  decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十八条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_450c1c9ee4cc_68 := reached 20151001
theorem rule_450c1c9ee4cc_68 (d : Nat) (h : check_450c1c9ee4cc_68 d) (later : Nat) (le : d ≤ later) :
    check_450c1c9ee4cc_68 later := reached_later h le
example : ¬ check_450c1c9ee4cc_68 20150930 ∧ check_450c1c9ee4cc_68 20151001 := by
  unfold check_450c1c9ee4cc_68 reached
  decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第三十二条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a29dac7b1305_32 := reached 20081101
theorem rule_a29dac7b1305_32 (d : Nat) (h : check_a29dac7b1305_32 d) (later : Nat) (le : d ≤ later) :
    check_a29dac7b1305_32 later := reached_later h le
example : ¬ check_a29dac7b1305_32 20081031 ∧ check_a29dac7b1305_32 20081101 := by
  unfold check_a29dac7b1305_32 reached
  decide

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第十三条（节选）　本规定自1995年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42b3b55a88c7_13 := reached 19950801
theorem rule_42b3b55a88c7_13 (d : Nat) (h : check_42b3b55a88c7_13 d) (later : Nat) (le : d ≤ later) :
    check_42b3b55a88c7_13 later := reached_later h le
example : ¬ check_42b3b55a88c7_13 19950731 ∧ check_42b3b55a88c7_13 19950801 := by
  unfold check_42b3b55a88c7_13 reached
  decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第四十四条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84ff438e164a_44 := reached 20020501
theorem rule_84ff438e164a_44 (d : Nat) (h : check_84ff438e164a_44 d) (later : Nat) (le : d ≤ later) :
    check_84ff438e164a_44 later := reached_later h le
example : ¬ check_84ff438e164a_44 20020430 ∧ check_84ff438e164a_44 20020501 := by
  unfold check_84ff438e164a_44 reached
  decide

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第二十一条（节选）　本办法自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_214e34e24580_21 := reached 20060501
theorem rule_214e34e24580_21 (d : Nat) (h : check_214e34e24580_21 d) (later : Nat) (le : d ≤ later) :
    check_214e34e24580_21 later := reached_later h le
example : ¬ check_214e34e24580_21 20060430 ∧ check_214e34e24580_21 20060501 := by
  unfold check_214e34e24580_21 reached
  decide

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三十七条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4eb250060ce2_37 := reached 20060701
theorem rule_4eb250060ce2_37 (d : Nat) (h : check_4eb250060ce2_37 d) (later : Nat) (le : d ≤ later) :
    check_4eb250060ce2_37 later := reached_later h le
example : ¬ check_4eb250060ce2_37 20060630 ∧ check_4eb250060ce2_37 20060701 := by
  unfold check_4eb250060ce2_37 reached
  decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第五十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7fd25d443ef_56 := reached 20170101
theorem rule_c7fd25d443ef_56 (d : Nat) (h : check_c7fd25d443ef_56 d) (later : Nat) (le : d ≤ later) :
    check_c7fd25d443ef_56 later := reached_later h le
example : ¬ check_c7fd25d443ef_56 20161231 ∧ check_c7fd25d443ef_56 20170101 := by
  unfold check_c7fd25d443ef_56 reached
  decide

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第二十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b1025dee55c_23 := reached 20100101
theorem rule_8b1025dee55c_23 (d : Nat) (h : check_8b1025dee55c_23 d) (later : Nat) (le : d ≤ later) :
    check_8b1025dee55c_23 later := reached_later h le
example : ¬ check_8b1025dee55c_23 20091231 ∧ check_8b1025dee55c_23 20100101 := by
  unfold check_8b1025dee55c_23 reached
  decide

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第四十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acc2d22a4989_45 := reached 20190101
theorem rule_acc2d22a4989_45 (d : Nat) (h : check_acc2d22a4989_45 d) (later : Nat) (le : d ≤ later) :
    check_acc2d22a4989_45 later := reached_later h le
example : ¬ check_acc2d22a4989_45 20181231 ∧ check_acc2d22a4989_45 20190101 := by
  unfold check_acc2d22a4989_45 reached
  decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三十八条（节选）　本办法自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06f1855bafa6_38 := reached 20160301
theorem rule_06f1855bafa6_38 (d : Nat) (h : check_06f1855bafa6_38 d) (later : Nat) (le : d ≤ later) :
    check_06f1855bafa6_38 later := reached_later h le
example : ¬ check_06f1855bafa6_38 20160229 ∧ check_06f1855bafa6_38 20160301 := by
  unfold check_06f1855bafa6_38 reached
  decide

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十九条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_367c357a3d58_39 := reached 20050901
theorem rule_367c357a3d58_39 (d : Nat) (h : check_367c357a3d58_39 d) (later : Nat) (le : d ≤ later) :
    check_367c357a3d58_39 later := reached_later h le
example : ¬ check_367c357a3d58_39 20050831 ∧ check_367c357a3d58_39 20050901 := by
  unfold check_367c357a3d58_39 reached
  decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec16154cc421_32 (published day : Nat) := reached published day
theorem rule_ec16154cc421_32 (published d later : Nat) (h : check_ec16154cc421_32 published d) (le : d ≤ later) :
    check_ec16154cc421_32 published later := reached_later h le
example : ¬ check_ec16154cc421_32 20240229 20240228 := by
  unfold check_ec16154cc421_32 reached
  decide
example : check_ec16154cc421_32 20240229 20240229 ∧ check_ec16154cc421_32 20240229 20240301 := by
  unfold check_ec16154cc421_32 reached
  decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第三十三条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e3a5f471a41_33 := reached 20130901
theorem rule_9e3a5f471a41_33 (d : Nat) (h : check_9e3a5f471a41_33 d) (later : Nat) (le : d ≤ later) :
    check_9e3a5f471a41_33 later := reached_later h le
example : ¬ check_9e3a5f471a41_33 20130831 ∧ check_9e3a5f471a41_33 20130901 := by
  unfold check_9e3a5f471a41_33 reached
  decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第四十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8d377d02356_40 (published day : Nat) := reached published day
theorem rule_a8d377d02356_40 (published d later : Nat) (h : check_a8d377d02356_40 published d) (le : d ≤ later) :
    check_a8d377d02356_40 published later := reached_later h le
example : ¬ check_a8d377d02356_40 20240229 20240228 := by
  unfold check_a8d377d02356_40 reached
  decide
example : check_a8d377d02356_40 20240229 20240229 ∧ check_a8d377d02356_40 20240229 20240301 := by
  unfold check_a8d377d02356_40 reached
  decide

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第三十二条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9c9473f78d8_32 := reached 20090501
theorem rule_f9c9473f78d8_32 (d : Nat) (h : check_f9c9473f78d8_32 d) (later : Nat) (le : d ≤ later) :
    check_f9c9473f78d8_32 later := reached_later h le
example : ¬ check_f9c9473f78d8_32 20090430 ∧ check_f9c9473f78d8_32 20090501 := by
  unfold check_f9c9473f78d8_32 reached
  decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第四十三条（节选）　本条例自2013年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c37f3c31ecf_43 := reached 20130601
theorem rule_1c37f3c31ecf_43 (d : Nat) (h : check_1c37f3c31ecf_43 d) (later : Nat) (le : d ≤ later) :
    check_1c37f3c31ecf_43 later := reached_later h le
example : ¬ check_1c37f3c31ecf_43 20130531 ∧ check_1c37f3c31ecf_43 20130601 := by
  unfold check_1c37f3c31ecf_43 reached
  decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十五条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4f65ec0abb4_65 := reached 20150801
theorem rule_c4f65ec0abb4_65 (d : Nat) (h : check_c4f65ec0abb4_65 d) (later : Nat) (le : d ≤ later) :
    check_c4f65ec0abb4_65 later := reached_later h le
example : ¬ check_c4f65ec0abb4_65 20150731 ∧ check_c4f65ec0abb4_65 20150801 := by
  unfold check_c4f65ec0abb4_65 reached
  decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第二十一条（节选）　本办法自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a452a06586d9_21 := reached 20050101
theorem rule_a452a06586d9_21 (d : Nat) (h : check_a452a06586d9_21 d) (later : Nat) (le : d ≤ later) :
    check_a452a06586d9_21 later := reached_later h le
example : ¬ check_a452a06586d9_21 20041231 ∧ check_a452a06586d9_21 20050101 := by
  unfold check_a452a06586d9_21 reached
  decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第三十九条（节选）　本办法自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da961abc1585_39 := reached 20141201
theorem rule_da961abc1585_39 (d : Nat) (h : check_da961abc1585_39 d) (later : Nat) (le : d ≤ later) :
    check_da961abc1585_39 later := reached_later h le
example : ¬ check_da961abc1585_39 20141130 ∧ check_da961abc1585_39 20141201 := by
  unfold check_da961abc1585_39 reached
  decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第五十一条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dc7230bb69a_51 := reached 20110101
theorem rule_9dc7230bb69a_51 (d : Nat) (h : check_9dc7230bb69a_51 d) (later : Nat) (le : d ≤ later) :
    check_9dc7230bb69a_51 later := reached_later h le
example : ¬ check_9dc7230bb69a_51 20101231 ∧ check_9dc7230bb69a_51 20110101 := by
  unfold check_9dc7230bb69a_51 reached
  decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第三十三条（节选）　本规定自2000年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bba5986f57b5_33 := reached 20000301
theorem rule_bba5986f57b5_33 (d : Nat) (h : check_bba5986f57b5_33 d) (later : Nat) (le : d ≤ later) :
    check_bba5986f57b5_33 later := reached_later h le
example : ¬ check_bba5986f57b5_33 20000229 ∧ check_bba5986f57b5_33 20000301 := by
  unfold check_bba5986f57b5_33 reached
  decide

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十八条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24f50eb6686a_28 := reached 20241001
theorem rule_24f50eb6686a_28 (d : Nat) (h : check_24f50eb6686a_28 d) (later : Nat) (le : d ≤ later) :
    check_24f50eb6686a_28 later := reached_later h le
example : ¬ check_24f50eb6686a_28 20240930 ∧ check_24f50eb6686a_28 20241001 := by
  unfold check_24f50eb6686a_28 reached
  decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第六十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc53312064fc_60 := reached 20120101
theorem rule_dc53312064fc_60 (d : Nat) (h : check_dc53312064fc_60 d) (later : Nat) (le : d ≤ later) :
    check_dc53312064fc_60 later := reached_later h le
example : ¬ check_dc53312064fc_60 20111231 ∧ check_dc53312064fc_60 20120101 := by
  unfold check_dc53312064fc_60 reached
  decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第二十三条（节选）　本规定自2001年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf3ea7570375_23 := reached 20010201
theorem rule_cf3ea7570375_23 (d : Nat) (h : check_cf3ea7570375_23 d) (later : Nat) (le : d ≤ later) :
    check_cf3ea7570375_23 later := reached_later h le
example : ¬ check_cf3ea7570375_23 20010131 ∧ check_cf3ea7570375_23 20010201 := by
  unfold check_cf3ea7570375_23 reached
  decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第二十四条（节选）　本办法自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15b5ac0d291c_24 := reached 20060501
theorem rule_15b5ac0d291c_24 (d : Nat) (h : check_15b5ac0d291c_24 d) (later : Nat) (le : d ≤ later) :
    check_15b5ac0d291c_24 later := reached_later h le
example : ¬ check_15b5ac0d291c_24 20060430 ∧ check_15b5ac0d291c_24 20060501 := by
  unfold check_15b5ac0d291c_24 reached
  decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第六十三条（节选）　本条例自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01e3bef050d1_63 := reached 20140801
theorem rule_01e3bef050d1_63 (d : Nat) (h : check_01e3bef050d1_63 d) (later : Nat) (le : d ≤ later) :
    check_01e3bef050d1_63 later := reached_later h le
example : ¬ check_01e3bef050d1_63 20140731 ∧ check_01e3bef050d1_63 20140801 := by
  unfold check_01e3bef050d1_63 reached
  decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c90f1998add_31 (published day : Nat) := reached published day
theorem rule_6c90f1998add_31 (published d later : Nat) (h : check_6c90f1998add_31 published d) (le : d ≤ later) :
    check_6c90f1998add_31 published later := reached_later h le
example : ¬ check_6c90f1998add_31 20240229 20240228 := by
  unfold check_6c90f1998add_31 reached
  decide
example : check_6c90f1998add_31 20240229 20240229 ∧ check_6c90f1998add_31 20240229 20240301 := by
  unfold check_6c90f1998add_31 reached
  decide

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第二十四条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4acb9d271eeb_24 := reached 20100501
theorem rule_4acb9d271eeb_24 (d : Nat) (h : check_4acb9d271eeb_24 d) (later : Nat) (le : d ≤ later) :
    check_4acb9d271eeb_24 later := reached_later h le
example : ¬ check_4acb9d271eeb_24 20100430 ∧ check_4acb9d271eeb_24 20100501 := by
  unfold check_4acb9d271eeb_24 reached
  decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第五十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c5e029e881_53 := reached 20140101
theorem rule_95c5e029e881_53 (d : Nat) (h : check_95c5e029e881_53 d) (later : Nat) (le : d ≤ later) :
    check_95c5e029e881_53 later := reached_later h le
example : ¬ check_95c5e029e881_53 20131231 ∧ check_95c5e029e881_53 20140101 := by
  unfold check_95c5e029e881_53 reached
  decide

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第十一条（节选）　本办法自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e51f296a882d_11 := reached 20090501
theorem rule_e51f296a882d_11 (d : Nat) (h : check_e51f296a882d_11 d) (later : Nat) (le : d ≤ later) :
    check_e51f296a882d_11 later := reached_later h le
example : ¬ check_e51f296a882d_11 20090430 ∧ check_e51f296a882d_11 20090501 := by
  unfold check_e51f296a882d_11 reached
  decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第二十八条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8036a5a74981_28 := reached 20121101
theorem rule_8036a5a74981_28 (d : Nat) (h : check_8036a5a74981_28 d) (later : Nat) (le : d ≤ later) :
    check_8036a5a74981_28 later := reached_later h le
example : ¬ check_8036a5a74981_28 20121031 ∧ check_8036a5a74981_28 20121101 := by
  unfold check_8036a5a74981_28 reached
  decide

end LocalLaw.Supplement
