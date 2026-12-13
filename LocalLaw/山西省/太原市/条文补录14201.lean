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

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第三十条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12753e8c963d_30 := reached 20060501
theorem rule_12753e8c963d_30 (d : Nat) (h : check_12753e8c963d_30 d) (later : Nat) (le : d ≤ later) :
    check_12753e8c963d_30 later := reached_later h le
example : ¬ check_12753e8c963d_30 20060430 ∧ check_12753e8c963d_30 20060501 := by
  unfold check_12753e8c963d_30 reached
  decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第四十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_664e89766914_44 := reached 20170101
theorem rule_664e89766914_44 (d : Nat) (h : check_664e89766914_44 d) (later : Nat) (le : d ≤ later) :
    check_664e89766914_44 later := reached_later h le
example : ¬ check_664e89766914_44 20161231 ∧ check_664e89766914_44 20170101 := by
  unfold check_664e89766914_44 reached
  decide

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22dbd4157278_18 (published day : Nat) := reached published day
theorem rule_22dbd4157278_18 (published d later : Nat) (h : check_22dbd4157278_18 published d) (le : d ≤ later) :
    check_22dbd4157278_18 published later := reached_later h le
example : ¬ check_22dbd4157278_18 20240229 20240228 := by
  unfold check_22dbd4157278_18 reached
  decide
example : check_22dbd4157278_18 20240229 20240229 ∧ check_22dbd4157278_18 20240229 20240301 := by
  unfold check_22dbd4157278_18 reached
  decide

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第二十六条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e9bd1489c3a_26 := reached 20110901
theorem rule_3e9bd1489c3a_26 (d : Nat) (h : check_3e9bd1489c3a_26 d) (later : Nat) (le : d ≤ later) :
    check_3e9bd1489c3a_26 later := reached_later h le
example : ¬ check_3e9bd1489c3a_26 20110831 ∧ check_3e9bd1489c3a_26 20110901 := by
  unfold check_3e9bd1489c3a_26 reached
  decide

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed16f8c80978_11 (published day : Nat) := reached published day
theorem rule_ed16f8c80978_11 (published d later : Nat) (h : check_ed16f8c80978_11 published d) (le : d ≤ later) :
    check_ed16f8c80978_11 published later := reached_later h le
example : ¬ check_ed16f8c80978_11 20240229 20240228 := by
  unfold check_ed16f8c80978_11 reached
  decide
example : check_ed16f8c80978_11 20240229 20240229 ∧ check_ed16f8c80978_11 20240229 20240301 := by
  unfold check_ed16f8c80978_11 reached
  decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第四十三条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9910a0d76cfa_43 := reached 20070101
theorem rule_9910a0d76cfa_43 (d : Nat) (h : check_9910a0d76cfa_43 d) (later : Nat) (le : d ≤ later) :
    check_9910a0d76cfa_43 later := reached_later h le
example : ¬ check_9910a0d76cfa_43 20061231 ∧ check_9910a0d76cfa_43 20070101 := by
  unfold check_9910a0d76cfa_43 reached
  decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第二十六条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d6bf2d4a39f_26 := reached 20080101
theorem rule_4d6bf2d4a39f_26 (d : Nat) (h : check_4d6bf2d4a39f_26 d) (later : Nat) (le : d ≤ later) :
    check_4d6bf2d4a39f_26 later := reached_later h le
example : ¬ check_4d6bf2d4a39f_26 20071231 ∧ check_4d6bf2d4a39f_26 20080101 := by
  unfold check_4d6bf2d4a39f_26 reached
  decide

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第二十三条（节选）　本办法自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a7ec86dc159_23 := reached 20071101
theorem rule_1a7ec86dc159_23 (d : Nat) (h : check_1a7ec86dc159_23 d) (later : Nat) (le : d ≤ later) :
    check_1a7ec86dc159_23 later := reached_later h le
example : ¬ check_1a7ec86dc159_23 20071031 ∧ check_1a7ec86dc159_23 20071101 := by
  unfold check_1a7ec86dc159_23 reached
  decide

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十七条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d51a232df57c_47 := reached 20090501
theorem rule_d51a232df57c_47 (d : Nat) (h : check_d51a232df57c_47 d) (later : Nat) (le : d ≤ later) :
    check_d51a232df57c_47 later := reached_later h le
example : ¬ check_d51a232df57c_47 20090430 ∧ check_d51a232df57c_47 20090501 := by
  unfold check_d51a232df57c_47 reached
  decide

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第二十二条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c37173d4ef99_22 := reached 20100101
theorem rule_c37173d4ef99_22 (d : Nat) (h : check_c37173d4ef99_22 d) (later : Nat) (le : d ≤ later) :
    check_c37173d4ef99_22 later := reached_later h le
example : ¬ check_c37173d4ef99_22 20091231 ∧ check_c37173d4ef99_22 20100101 := by
  unfold check_c37173d4ef99_22 reached
  decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第五十一条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22daefde6d10_51 := reached 20081101
theorem rule_22daefde6d10_51 (d : Nat) (h : check_22daefde6d10_51 d) (later : Nat) (le : d ≤ later) :
    check_22daefde6d10_51 later := reached_later h le
example : ¬ check_22daefde6d10_51 20081031 ∧ check_22daefde6d10_51 20081101 := by
  unfold check_22daefde6d10_51 reached
  decide

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十七条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d37420083469_27 := reached 20130901
theorem rule_d37420083469_27 (d : Nat) (h : check_d37420083469_27 d) (later : Nat) (le : d ≤ later) :
    check_d37420083469_27 later := reached_later h le
example : ¬ check_d37420083469_27 20130831 ∧ check_d37420083469_27 20130901 := by
  unfold check_d37420083469_27 reached
  decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第六十七条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b05487710c02_67 := reached 20160501
theorem rule_b05487710c02_67 (d : Nat) (h : check_b05487710c02_67 d) (later : Nat) (le : d ≤ later) :
    check_b05487710c02_67 later := reached_later h le
example : ¬ check_b05487710c02_67 20160430 ∧ check_b05487710c02_67 20160501 := by
  unfold check_b05487710c02_67 reached
  decide

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第二十三条（节选）　本条例自2003年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b77e4da44fc_23 := reached 20030501
theorem rule_6b77e4da44fc_23 (d : Nat) (h : check_6b77e4da44fc_23 d) (later : Nat) (le : d ≤ later) :
    check_6b77e4da44fc_23 later := reached_later h le
example : ¬ check_6b77e4da44fc_23 20030430 ∧ check_6b77e4da44fc_23 20030501 := by
  unfold check_6b77e4da44fc_23 reached
  decide

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十八条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e843eefbe43f_38 := reached 20110501
theorem rule_e843eefbe43f_38 (d : Nat) (h : check_e843eefbe43f_38 d) (later : Nat) (le : d ≤ later) :
    check_e843eefbe43f_38 later := reached_later h le
example : ¬ check_e843eefbe43f_38 20110430 ∧ check_e843eefbe43f_38 20110501 := by
  unfold check_e843eefbe43f_38 reached
  decide

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88cca4dc22a5_9 (published day : Nat) := reached published day
theorem rule_88cca4dc22a5_9 (published d later : Nat) (h : check_88cca4dc22a5_9 published d) (le : d ≤ later) :
    check_88cca4dc22a5_9 published later := reached_later h le
example : ¬ check_88cca4dc22a5_9 20240229 20240228 := by
  unfold check_88cca4dc22a5_9 reached
  decide
example : check_88cca4dc22a5_9 20240229 20240229 ∧ check_88cca4dc22a5_9 20240229 20240301 := by
  unfold check_88cca4dc22a5_9 reached
  decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第四十二条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa05841297a5_42 := reached 20150601
theorem rule_fa05841297a5_42 (d : Nat) (h : check_fa05841297a5_42 d) (later : Nat) (le : d ≤ later) :
    check_fa05841297a5_42 later := reached_later h le
example : ¬ check_fa05841297a5_42 20150531 ∧ check_fa05841297a5_42 20150601 := by
  unfold check_fa05841297a5_42 reached
  decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第三十三条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b4e1c458090_33 := reached 20140501
theorem rule_0b4e1c458090_33 (d : Nat) (h : check_0b4e1c458090_33 d) (later : Nat) (le : d ≤ later) :
    check_0b4e1c458090_33 later := reached_later h le
example : ¬ check_0b4e1c458090_33 20140430 ∧ check_0b4e1c458090_33 20140501 := by
  unfold check_0b4e1c458090_33 reached
  decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第三十二条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3241ce50f9c9_32 := reached 20120301
theorem rule_3241ce50f9c9_32 (d : Nat) (h : check_3241ce50f9c9_32 d) (later : Nat) (le : d ≤ later) :
    check_3241ce50f9c9_32 later := reached_later h le
example : ¬ check_3241ce50f9c9_32 20120229 ∧ check_3241ce50f9c9_32 20120301 := by
  unfold check_3241ce50f9c9_32 reached
  decide

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第三十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a40f2a7cf73e_32 := reached 20200501
theorem rule_a40f2a7cf73e_32 (d : Nat) (h : check_a40f2a7cf73e_32 d) (later : Nat) (le : d ≤ later) :
    check_a40f2a7cf73e_32 later := reached_later h le
example : ¬ check_a40f2a7cf73e_32 20200430 ∧ check_a40f2a7cf73e_32 20200501 := by
  unfold check_a40f2a7cf73e_32 reached
  decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab59f7882512_49 (published day : Nat) := reached published day
theorem rule_ab59f7882512_49 (published d later : Nat) (h : check_ab59f7882512_49 published d) (le : d ≤ later) :
    check_ab59f7882512_49 published later := reached_later h le
example : ¬ check_ab59f7882512_49 20240229 20240228 := by
  unfold check_ab59f7882512_49 reached
  decide
example : check_ab59f7882512_49 20240229 20240229 ∧ check_ab59f7882512_49 20240229 20240301 := by
  unfold check_ab59f7882512_49 reached
  decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第四十七条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d7fe684ef23_47 := reached 20090501
theorem rule_0d7fe684ef23_47 (d : Nat) (h : check_0d7fe684ef23_47 d) (later : Nat) (le : d ≤ later) :
    check_0d7fe684ef23_47 later := reached_later h le
example : ¬ check_0d7fe684ef23_47 20090430 ∧ check_0d7fe684ef23_47 20090501 := by
  unfold check_0d7fe684ef23_47 reached
  decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第七十三条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95e8e9156565_73 := reached 20160501
theorem rule_95e8e9156565_73 (d : Nat) (h : check_95e8e9156565_73 d) (later : Nat) (le : d ≤ later) :
    check_95e8e9156565_73 later := reached_later h le
example : ¬ check_95e8e9156565_73 20160430 ∧ check_95e8e9156565_73 20160501 := by
  unfold check_95e8e9156565_73 reached
  decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第五十六条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e25811167d23_56 := reached 20110501
theorem rule_e25811167d23_56 (d : Nat) (h : check_e25811167d23_56 d) (later : Nat) (le : d ≤ later) :
    check_e25811167d23_56 later := reached_later h le
example : ¬ check_e25811167d23_56 20110430 ∧ check_e25811167d23_56 20110501 := by
  unfold check_e25811167d23_56 reached
  decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第五十三条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67c417e9b154_53 := reached 20100501
theorem rule_67c417e9b154_53 (d : Nat) (h : check_67c417e9b154_53 d) (later : Nat) (le : d ≤ later) :
    check_67c417e9b154_53 later := reached_later h le
example : ¬ check_67c417e9b154_53 20100430 ∧ check_67c417e9b154_53 20100501 := by
  unfold check_67c417e9b154_53 reached
  decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四十四条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51625aff058f_44 := reached 20150501
theorem rule_51625aff058f_44 (d : Nat) (h : check_51625aff058f_44 d) (later : Nat) (le : d ≤ later) :
    check_51625aff058f_44 later := reached_later h le
example : ¬ check_51625aff058f_44 20150430 ∧ check_51625aff058f_44 20150501 := by
  unfold check_51625aff058f_44 reached
  decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2ddfae5d921_55 := reached 20210101
theorem rule_c2ddfae5d921_55 (d : Nat) (h : check_c2ddfae5d921_55 d) (later : Nat) (le : d ≤ later) :
    check_c2ddfae5d921_55 later := reached_later h le
example : ¬ check_c2ddfae5d921_55 20201231 ∧ check_c2ddfae5d921_55 20210101 := by
  unfold check_c2ddfae5d921_55 reached
  decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第三十一条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb9b05a7743c_31 := reached 20040501
theorem rule_eb9b05a7743c_31 (d : Nat) (h : check_eb9b05a7743c_31 d) (later : Nat) (le : d ≤ later) :
    check_eb9b05a7743c_31 later := reached_later h le
example : ¬ check_eb9b05a7743c_31 20040430 ∧ check_eb9b05a7743c_31 20040501 := by
  unfold check_eb9b05a7743c_31 reached
  decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第五十一条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_177735afc76c_51 := reached 20040101
theorem rule_177735afc76c_51 (d : Nat) (h : check_177735afc76c_51 d) (later : Nat) (le : d ≤ later) :
    check_177735afc76c_51 later := reached_later h le
example : ¬ check_177735afc76c_51 20031231 ∧ check_177735afc76c_51 20040101 := by
  unfold check_177735afc76c_51 reached
  decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第三十二条（节选）　本条例自2006年1月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4875b17260ec_32 := reached 20060130
theorem rule_4875b17260ec_32 (d : Nat) (h : check_4875b17260ec_32 d) (later : Nat) (le : d ≤ later) :
    check_4875b17260ec_32 later := reached_later h le
example : ¬ check_4875b17260ec_32 20060129 ∧ check_4875b17260ec_32 20060130 := by
  unfold check_4875b17260ec_32 reached
  decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第四十条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a835eea91058_40 := reached 20180501
theorem rule_a835eea91058_40 (d : Nat) (h : check_a835eea91058_40 d) (later : Nat) (le : d ≤ later) :
    check_a835eea91058_40 later := reached_later h le
example : ¬ check_a835eea91058_40 20180430 ∧ check_a835eea91058_40 20180501 := by
  unfold check_a835eea91058_40 reached
  decide

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66330a78c297_29 (published day : Nat) := reached published day
theorem rule_66330a78c297_29 (published d later : Nat) (h : check_66330a78c297_29 published d) (le : d ≤ later) :
    check_66330a78c297_29 published later := reached_later h le
example : ¬ check_66330a78c297_29 20240229 20240228 := by
  unfold check_66330a78c297_29 reached
  decide
example : check_66330a78c297_29 20240229 20240229 ∧ check_66330a78c297_29 20240229 20240301 := by
  unfold check_66330a78c297_29 reached
  decide

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第四十一条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b700a3725558_41 := reached 20041101
theorem rule_b700a3725558_41 (d : Nat) (h : check_b700a3725558_41 d) (later : Nat) (le : d ≤ later) :
    check_b700a3725558_41 later := reached_later h le
example : ¬ check_b700a3725558_41 20041031 ∧ check_b700a3725558_41 20041101 := by
  unfold check_b700a3725558_41 reached
  decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第四十八条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d90e3285a65_48 := reached 20130701
theorem rule_3d90e3285a65_48 (d : Nat) (h : check_3d90e3285a65_48 d) (later : Nat) (le : d ≤ later) :
    check_3d90e3285a65_48 later := reached_later h le
example : ¬ check_3d90e3285a65_48 20130630 ∧ check_3d90e3285a65_48 20130701 := by
  unfold check_3d90e3285a65_48 reached
  decide

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第三十一条（节选）　本办法自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf479d4cf2c6_31 := reached 20080501
theorem rule_bf479d4cf2c6_31 (d : Nat) (h : check_bf479d4cf2c6_31 d) (later : Nat) (le : d ≤ later) :
    check_bf479d4cf2c6_31 later := reached_later h le
example : ¬ check_bf479d4cf2c6_31 20080430 ∧ check_bf479d4cf2c6_31 20080501 := by
  unfold check_bf479d4cf2c6_31 reached
  decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第六十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_978e1ca95937_62 (published day : Nat) := reached published day
theorem rule_978e1ca95937_62 (published d later : Nat) (h : check_978e1ca95937_62 published d) (le : d ≤ later) :
    check_978e1ca95937_62 published later := reached_later h le
example : ¬ check_978e1ca95937_62 20240229 20240228 := by
  unfold check_978e1ca95937_62 reached
  decide
example : check_978e1ca95937_62 20240229 20240229 ∧ check_978e1ca95937_62 20240229 20240301 := by
  unfold check_978e1ca95937_62 reached
  decide

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十七条（节选）　本办法自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ade98f2ce3fb_37 := reached 20071101
theorem rule_ade98f2ce3fb_37 (d : Nat) (h : check_ade98f2ce3fb_37 d) (later : Nat) (le : d ≤ later) :
    check_ade98f2ce3fb_37 later := reached_later h le
example : ¬ check_ade98f2ce3fb_37 20071031 ∧ check_ade98f2ce3fb_37 20071101 := by
  unfold check_ade98f2ce3fb_37 reached
  decide

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第三十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b305528cc6c1_30 (published day : Nat) := reached published day
theorem rule_b305528cc6c1_30 (published d later : Nat) (h : check_b305528cc6c1_30 published d) (le : d ≤ later) :
    check_b305528cc6c1_30 published later := reached_later h le
example : ¬ check_b305528cc6c1_30 20240229 20240228 := by
  unfold check_b305528cc6c1_30 reached
  decide
example : check_b305528cc6c1_30 20240229 20240229 ∧ check_b305528cc6c1_30 20240229 20240301 := by
  unfold check_b305528cc6c1_30 reached
  decide

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1be7eda5f05_23 (published day : Nat) := reached published day
theorem rule_b1be7eda5f05_23 (published d later : Nat) (h : check_b1be7eda5f05_23 published d) (le : d ≤ later) :
    check_b1be7eda5f05_23 published later := reached_later h le
example : ¬ check_b1be7eda5f05_23 20240229 20240228 := by
  unfold check_b1be7eda5f05_23 reached
  decide
example : check_b1be7eda5f05_23 20240229 20240229 ∧ check_b1be7eda5f05_23 20240229 20240301 := by
  unfold check_b1be7eda5f05_23 reached
  decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十八条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5289593fbb88_28 := reached 20130901
theorem rule_5289593fbb88_28 (d : Nat) (h : check_5289593fbb88_28 d) (later : Nat) (le : d ≤ later) :
    check_5289593fbb88_28 later := reached_later h le
example : ¬ check_5289593fbb88_28 20130831 ∧ check_5289593fbb88_28 20130901 := by
  unfold check_5289593fbb88_28 reached
  decide

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十九条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce1786100d58_29 := reached 20070101
theorem rule_ce1786100d58_29 (d : Nat) (h : check_ce1786100d58_29 d) (later : Nat) (le : d ≤ later) :
    check_ce1786100d58_29 later := reached_later h le
example : ¬ check_ce1786100d58_29 20061231 ∧ check_ce1786100d58_29 20070101 := by
  unfold check_ce1786100d58_29 reached
  decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第五十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79e935a19015_50 := reached 20150101
theorem rule_79e935a19015_50 (d : Nat) (h : check_79e935a19015_50 d) (later : Nat) (le : d ≤ later) :
    check_79e935a19015_50 later := reached_later h le
example : ¬ check_79e935a19015_50 20141231 ∧ check_79e935a19015_50 20150101 := by
  unfold check_79e935a19015_50 reached
  decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第五十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5adcd3d18e69_55 := reached 20140301
theorem rule_5adcd3d18e69_55 (d : Nat) (h : check_5adcd3d18e69_55 d) (later : Nat) (le : d ≤ later) :
    check_5adcd3d18e69_55 later := reached_later h le
example : ¬ check_5adcd3d18e69_55 20140228 ∧ check_5adcd3d18e69_55 20140301 := by
  unfold check_5adcd3d18e69_55 reached
  decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第四十一条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b021c09fea8_41 := reached 20140701
theorem rule_7b021c09fea8_41 (d : Nat) (h : check_7b021c09fea8_41 d) (later : Nat) (le : d ≤ later) :
    check_7b021c09fea8_41 later := reached_later h le
example : ¬ check_7b021c09fea8_41 20140630 ∧ check_7b021c09fea8_41 20140701 := by
  unfold check_7b021c09fea8_41 reached
  decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第四十二条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66864027d765_42 := reached 20130701
theorem rule_66864027d765_42 (d : Nat) (h : check_66864027d765_42 d) (later : Nat) (le : d ≤ later) :
    check_66864027d765_42 later := reached_later h le
example : ¬ check_66864027d765_42 20130630 ∧ check_66864027d765_42 20130701 := by
  unfold check_66864027d765_42 reached
  decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六十六条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9475638fdb3_66 := reached 20170501
theorem rule_a9475638fdb3_66 (d : Nat) (h : check_a9475638fdb3_66 d) (later : Nat) (le : d ≤ later) :
    check_a9475638fdb3_66 later := reached_later h le
example : ¬ check_a9475638fdb3_66 20170430 ∧ check_a9475638fdb3_66 20170501 := by
  unfold check_a9475638fdb3_66 reached
  decide

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第五十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d1e46b165a9_50 := reached 20150101
theorem rule_0d1e46b165a9_50 (d : Nat) (h : check_0d1e46b165a9_50 d) (later : Nat) (le : d ≤ later) :
    check_0d1e46b165a9_50 later := reached_later h le
example : ¬ check_0d1e46b165a9_50 20141231 ∧ check_0d1e46b165a9_50 20150101 := by
  unfold check_0d1e46b165a9_50 reached
  decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四十五条（节选）　本条例自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_785c70d9d9af_45 := reached 20190201
theorem rule_785c70d9d9af_45 (d : Nat) (h : check_785c70d9d9af_45 d) (later : Nat) (le : d ≤ later) :
    check_785c70d9d9af_45 later := reached_later h le
example : ¬ check_785c70d9d9af_45 20190131 ∧ check_785c70d9d9af_45 20190201 := by
  unfold check_785c70d9d9af_45 reached
  decide

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e83094b3ac4_19 := reached 20110101
theorem rule_1e83094b3ac4_19 (d : Nat) (h : check_1e83094b3ac4_19 d) (later : Nat) (le : d ≤ later) :
    check_1e83094b3ac4_19 later := reached_later h le
example : ¬ check_1e83094b3ac4_19 20101231 ∧ check_1e83094b3ac4_19 20110101 := by
  unfold check_1e83094b3ac4_19 reached
  decide

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第四十五条（节选）　本条例自2009年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bca7d91571b_45 := reached 20090701
theorem rule_4bca7d91571b_45 (d : Nat) (h : check_4bca7d91571b_45 d) (later : Nat) (le : d ≤ later) :
    check_4bca7d91571b_45 later := reached_later h le
example : ¬ check_4bca7d91571b_45 20090630 ∧ check_4bca7d91571b_45 20090701 := by
  unfold check_4bca7d91571b_45 reached
  decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed9f88aacf0d_78 (published day : Nat) := reached published day
theorem rule_ed9f88aacf0d_78 (published d later : Nat) (h : check_ed9f88aacf0d_78 published d) (le : d ≤ later) :
    check_ed9f88aacf0d_78 published later := reached_later h le
example : ¬ check_ed9f88aacf0d_78 20240229 20240228 := by
  unfold check_ed9f88aacf0d_78 reached
  decide
example : check_ed9f88aacf0d_78 20240229 20240229 ∧ check_ed9f88aacf0d_78 20240229 20240301 := by
  unfold check_ed9f88aacf0d_78 reached
  decide

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三十五条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13ee6d05dd8e_35 := reached 20121201
theorem rule_13ee6d05dd8e_35 (d : Nat) (h : check_13ee6d05dd8e_35 d) (later : Nat) (le : d ≤ later) :
    check_13ee6d05dd8e_35 later := reached_later h le
example : ¬ check_13ee6d05dd8e_35 20121130 ∧ check_13ee6d05dd8e_35 20121201 := by
  unfold check_13ee6d05dd8e_35 reached
  decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十六条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85861e3d6f3a_56 := reached 20090501
theorem rule_85861e3d6f3a_56 (d : Nat) (h : check_85861e3d6f3a_56 d) (later : Nat) (le : d ≤ later) :
    check_85861e3d6f3a_56 later := reached_later h le
example : ¬ check_85861e3d6f3a_56 20090430 ∧ check_85861e3d6f3a_56 20090501 := by
  unfold check_85861e3d6f3a_56 reached
  decide

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a3ff8ccc4bd_41 (published day : Nat) := reached published day
theorem rule_8a3ff8ccc4bd_41 (published d later : Nat) (h : check_8a3ff8ccc4bd_41 published d) (le : d ≤ later) :
    check_8a3ff8ccc4bd_41 published later := reached_later h le
example : ¬ check_8a3ff8ccc4bd_41 20240229 20240228 := by
  unfold check_8a3ff8ccc4bd_41 reached
  decide
example : check_8a3ff8ccc4bd_41 20240229 20240229 ∧ check_8a3ff8ccc4bd_41 20240229 20240301 := by
  unfold check_8a3ff8ccc4bd_41 reached
  decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第四十七条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dad72953b103_47 := reached 20060501
theorem rule_dad72953b103_47 (d : Nat) (h : check_dad72953b103_47 d) (later : Nat) (le : d ≤ later) :
    check_dad72953b103_47 later := reached_later h le
example : ¬ check_dad72953b103_47 20060430 ∧ check_dad72953b103_47 20060501 := by
  unfold check_dad72953b103_47 reached
  decide

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第十七条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3a1147da111_17 := reached 20110701
theorem rule_e3a1147da111_17 (d : Nat) (h : check_e3a1147da111_17 d) (later : Nat) (le : d ≤ later) :
    check_e3a1147da111_17 later := reached_later h le
example : ¬ check_e3a1147da111_17 20110630 ∧ check_e3a1147da111_17 20110701 := by
  unfold check_e3a1147da111_17 reached
  decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十九条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16545f4b3045_29 := reached 20160501
theorem rule_16545f4b3045_29 (d : Nat) (h : check_16545f4b3045_29 d) (later : Nat) (le : d ≤ later) :
    check_16545f4b3045_29 later := reached_later h le
example : ¬ check_16545f4b3045_29 20160430 ∧ check_16545f4b3045_29 20160501 := by
  unfold check_16545f4b3045_29 reached
  decide

end LocalLaw.Supplement
