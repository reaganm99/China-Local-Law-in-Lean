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

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十九条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db4bbb9103b7_49 := reached 20150301
theorem rule_db4bbb9103b7_49 (d : Nat) (h : check_db4bbb9103b7_49 d) (later : Nat) (le : d ≤ later) :
    check_db4bbb9103b7_49 later := reached_later h le
example : ¬ check_db4bbb9103b7_49 20150228 ∧ check_db4bbb9103b7_49 20150301 := by
  unfold check_db4bbb9103b7_49 reached
  decide

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第五十四条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5516b293877e_54 := reached 20170901
theorem rule_5516b293877e_54 (d : Nat) (h : check_5516b293877e_54 d) (later : Nat) (le : d ≤ later) :
    check_5516b293877e_54 later := reached_later h le
example : ¬ check_5516b293877e_54 20170831 ∧ check_5516b293877e_54 20170901 := by
  unfold check_5516b293877e_54 reached
  decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第六十五条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff0a24b463c4_65 := reached 20110301
theorem rule_ff0a24b463c4_65 (d : Nat) (h : check_ff0a24b463c4_65 d) (later : Nat) (le : d ≤ later) :
    check_ff0a24b463c4_65 later := reached_later h le
example : ¬ check_ff0a24b463c4_65 20110228 ∧ check_ff0a24b463c4_65 20110301 := by
  unfold check_ff0a24b463c4_65 reached
  decide

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第七十七条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e980e999d395_77 := reached 20200501
theorem rule_e980e999d395_77 (d : Nat) (h : check_e980e999d395_77 d) (later : Nat) (le : d ≤ later) :
    check_e980e999d395_77 later := reached_later h le
example : ¬ check_e980e999d395_77 20200430 ∧ check_e980e999d395_77 20200501 := by
  unfold check_e980e999d395_77 reached
  decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第二十四条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_520d7301fdcd_24 := reached 20161101
theorem rule_520d7301fdcd_24 (d : Nat) (h : check_520d7301fdcd_24 d) (later : Nat) (le : d ≤ later) :
    check_520d7301fdcd_24 later := reached_later h le
example : ¬ check_520d7301fdcd_24 20161031 ∧ check_520d7301fdcd_24 20161101 := by
  unfold check_520d7301fdcd_24 reached
  decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第二十四条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23f9fa0dddb8_24 := reached 20020301
theorem rule_23f9fa0dddb8_24 (d : Nat) (h : check_23f9fa0dddb8_24 d) (later : Nat) (le : d ≤ later) :
    check_23f9fa0dddb8_24 later := reached_later h le
example : ¬ check_23f9fa0dddb8_24 20020228 ∧ check_23f9fa0dddb8_24 20020301 := by
  unfold check_23f9fa0dddb8_24 reached
  decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第三十三条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f66958f37e39_33 := reached 20141201
theorem rule_f66958f37e39_33 (d : Nat) (h : check_f66958f37e39_33 d) (later : Nat) (le : d ≤ later) :
    check_f66958f37e39_33 later := reached_later h le
example : ¬ check_f66958f37e39_33 20141130 ∧ check_f66958f37e39_33 20141201 := by
  unfold check_f66958f37e39_33 reached
  decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e89c8cff8cf9_46 := reached 20210301
theorem rule_e89c8cff8cf9_46 (d : Nat) (h : check_e89c8cff8cf9_46 d) (later : Nat) (le : d ≤ later) :
    check_e89c8cff8cf9_46 later := reached_later h le
example : ¬ check_e89c8cff8cf9_46 20210228 ∧ check_e89c8cff8cf9_46 20210301 := by
  unfold check_e89c8cff8cf9_46 reached
  decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第三十三条（节选）　本规定自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3036c6a0651_33 := reached 20120601
theorem rule_b3036c6a0651_33 (d : Nat) (h : check_b3036c6a0651_33 d) (later : Nat) (le : d ≤ later) :
    check_b3036c6a0651_33 later := reached_later h le
example : ¬ check_b3036c6a0651_33 20120531 ∧ check_b3036c6a0651_33 20120601 := by
  unfold check_b3036c6a0651_33 reached
  decide

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第十二条（节选）　本办法自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72a3a43f4e28_12 := reached 20170101
theorem rule_72a3a43f4e28_12 (d : Nat) (h : check_72a3a43f4e28_12 d) (later : Nat) (le : d ≤ later) :
    check_72a3a43f4e28_12 later := reached_later h le
example : ¬ check_72a3a43f4e28_12 20161231 ∧ check_72a3a43f4e28_12 20170101 := by
  unfold check_72a3a43f4e28_12 reached
  decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八十五条（节选）　本条例自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52bf21deac90_85 := reached 20010501
theorem rule_52bf21deac90_85 (d : Nat) (h : check_52bf21deac90_85 d) (later : Nat) (le : d ≤ later) :
    check_52bf21deac90_85 later := reached_later h le
example : ¬ check_52bf21deac90_85 20010430 ∧ check_52bf21deac90_85 20010501 := by
  unfold check_52bf21deac90_85 reached
  decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38997af1f283_47 (published day : Nat) := reached published day
theorem rule_38997af1f283_47 (published d later : Nat) (h : check_38997af1f283_47 published d) (le : d ≤ later) :
    check_38997af1f283_47 published later := reached_later h le
example : ¬ check_38997af1f283_47 20240229 20240228 := by
  unfold check_38997af1f283_47 reached
  decide
example : check_38997af1f283_47 20240229 20240229 ∧ check_38997af1f283_47 20240229 20240301 := by
  unfold check_38997af1f283_47 reached
  decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第七十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84590a6880d3_72 (published day : Nat) := reached published day
theorem rule_84590a6880d3_72 (published d later : Nat) (h : check_84590a6880d3_72 published d) (le : d ≤ later) :
    check_84590a6880d3_72 published later := reached_later h le
example : ¬ check_84590a6880d3_72 20240229 20240228 := by
  unfold check_84590a6880d3_72 reached
  decide
example : check_84590a6880d3_72 20240229 20240229 ∧ check_84590a6880d3_72 20240229 20240301 := by
  unfold check_84590a6880d3_72 reached
  decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第四十七条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6de1381e0511_47 := reached 20160601
theorem rule_6de1381e0511_47 (d : Nat) (h : check_6de1381e0511_47 d) (later : Nat) (le : d ≤ later) :
    check_6de1381e0511_47 later := reached_later h le
example : ¬ check_6de1381e0511_47 20160531 ∧ check_6de1381e0511_47 20160601 := by
  unfold check_6de1381e0511_47 reached
  decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五十六条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1607f82761db_56 := reached 20110801
theorem rule_1607f82761db_56 (d : Nat) (h : check_1607f82761db_56 d) (later : Nat) (le : d ≤ later) :
    check_1607f82761db_56 later := reached_later h le
example : ¬ check_1607f82761db_56 20110731 ∧ check_1607f82761db_56 20110801 := by
  unfold check_1607f82761db_56 reached
  decide

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十六条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5e0560f81e7_46 := reached 20101201
theorem rule_a5e0560f81e7_46 (d : Nat) (h : check_a5e0560f81e7_46 d) (later : Nat) (le : d ≤ later) :
    check_a5e0560f81e7_46 later := reached_later h le
example : ¬ check_a5e0560f81e7_46 20101130 ∧ check_a5e0560f81e7_46 20101201 := by
  unfold check_a5e0560f81e7_46 reached
  decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十五条（节选）　本条例自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9e68fa0a43b_35 := reached 20080201
theorem rule_b9e68fa0a43b_35 (d : Nat) (h : check_b9e68fa0a43b_35 d) (later : Nat) (le : d ≤ later) :
    check_b9e68fa0a43b_35 later := reached_later h le
example : ¬ check_b9e68fa0a43b_35 20080131 ∧ check_b9e68fa0a43b_35 20080201 := by
  unfold check_b9e68fa0a43b_35 reached
  decide

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十八条（节选）　本条例自2006年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26ab622a738a_28 := reached 20060201
theorem rule_26ab622a738a_28 (d : Nat) (h : check_26ab622a738a_28 d) (later : Nat) (le : d ≤ later) :
    check_26ab622a738a_28 later := reached_later h le
example : ¬ check_26ab622a738a_28 20060131 ∧ check_26ab622a738a_28 20060201 := by
  unfold check_26ab622a738a_28 reached
  decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第六十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fccf89162cd6_61 := reached 20230301
theorem rule_fccf89162cd6_61 (d : Nat) (h : check_fccf89162cd6_61 d) (later : Nat) (le : d ≤ later) :
    check_fccf89162cd6_61 later := reached_later h le
example : ¬ check_fccf89162cd6_61 20230228 ∧ check_fccf89162cd6_61 20230301 := by
  unfold check_fccf89162cd6_61 reached
  decide

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十七条（节选）　本条例自2013年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c07c8100ec8d_37 := reached 20130801
theorem rule_c07c8100ec8d_37 (d : Nat) (h : check_c07c8100ec8d_37 d) (later : Nat) (le : d ≤ later) :
    check_c07c8100ec8d_37 later := reached_later h le
example : ¬ check_c07c8100ec8d_37 20130731 ∧ check_c07c8100ec8d_37 20130801 := by
  unfold check_c07c8100ec8d_37 reached
  decide

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第四十二条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc111b2819ed_42 := reached 20091001
theorem rule_fc111b2819ed_42 (d : Nat) (h : check_fc111b2819ed_42 d) (later : Nat) (le : d ≤ later) :
    check_fc111b2819ed_42 later := reached_later h le
example : ¬ check_fc111b2819ed_42 20090930 ∧ check_fc111b2819ed_42 20091001 := by
  unfold check_fc111b2819ed_42 reached
  decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十九条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48e33b1633c8_39 := reached 20160301
theorem rule_48e33b1633c8_39 (d : Nat) (h : check_48e33b1633c8_39 d) (later : Nat) (le : d ≤ later) :
    check_48e33b1633c8_39 later := reached_later h le
example : ¬ check_48e33b1633c8_39 20160229 ∧ check_48e33b1633c8_39 20160301 := by
  unfold check_48e33b1633c8_39 reached
  decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第四十二条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f89ec83c9176_42 := reached 20150801
theorem rule_f89ec83c9176_42 (d : Nat) (h : check_f89ec83c9176_42 d) (later : Nat) (le : d ≤ later) :
    check_f89ec83c9176_42 later := reached_later h le
example : ¬ check_f89ec83c9176_42 20150731 ∧ check_f89ec83c9176_42 20150801 := by
  unfold check_f89ec83c9176_42 reached
  decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第三十七条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b7b746f2e6a_37 := reached 20071001
theorem rule_8b7b746f2e6a_37 (d : Nat) (h : check_8b7b746f2e6a_37 d) (later : Nat) (le : d ≤ later) :
    check_8b7b746f2e6a_37 later := reached_later h le
example : ¬ check_8b7b746f2e6a_37 20070930 ∧ check_8b7b746f2e6a_37 20071001 := by
  unfold check_8b7b746f2e6a_37 reached
  decide

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第三十二条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aefc36a52986_32 := reached 20061201
theorem rule_aefc36a52986_32 (d : Nat) (h : check_aefc36a52986_32 d) (later : Nat) (le : d ≤ later) :
    check_aefc36a52986_32 later := reached_later h le
example : ¬ check_aefc36a52986_32 20061130 ∧ check_aefc36a52986_32 20061201 := by
  unfold check_aefc36a52986_32 reached
  decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第六十六条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c543ab12af9d_66 := reached 20251001
theorem rule_c543ab12af9d_66 (d : Nat) (h : check_c543ab12af9d_66 d) (later : Nat) (le : d ≤ later) :
    check_c543ab12af9d_66 later := reached_later h le
example : ¬ check_c543ab12af9d_66 20250930 ∧ check_c543ab12af9d_66 20251001 := by
  unfold check_c543ab12af9d_66 reached
  decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十八条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1ef06c1e5ea_48 := reached 20151201
theorem rule_d1ef06c1e5ea_48 (d : Nat) (h : check_d1ef06c1e5ea_48 d) (later : Nat) (le : d ≤ later) :
    check_d1ef06c1e5ea_48 later := reached_later h le
example : ¬ check_d1ef06c1e5ea_48 20151130 ∧ check_d1ef06c1e5ea_48 20151201 := by
  unfold check_d1ef06c1e5ea_48 reached
  decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十九条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1ff492bedb4_39 := reached 20070601
theorem rule_d1ff492bedb4_39 (d : Nat) (h : check_d1ff492bedb4_39 d) (later : Nat) (le : d ≤ later) :
    check_d1ff492bedb4_39 later := reached_later h le
example : ¬ check_d1ff492bedb4_39 20070531 ∧ check_d1ff492bedb4_39 20070601 := by
  unfold check_d1ff492bedb4_39 reached
  decide

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第三十四条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93db01053232_34 := reached 20101001
theorem rule_93db01053232_34 (d : Nat) (h : check_93db01053232_34 d) (later : Nat) (le : d ≤ later) :
    check_93db01053232_34 later := reached_later h le
example : ¬ check_93db01053232_34 20100930 ∧ check_93db01053232_34 20101001 := by
  unfold check_93db01053232_34 reached
  decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第六十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f82e110aae9_62 := reached 20121001
theorem rule_5f82e110aae9_62 (d : Nat) (h : check_5f82e110aae9_62 d) (later : Nat) (le : d ≤ later) :
    check_5f82e110aae9_62 later := reached_later h le
example : ¬ check_5f82e110aae9_62 20120930 ∧ check_5f82e110aae9_62 20121001 := by
  unfold check_5f82e110aae9_62 reached
  decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第五十一条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26c40f5c1c83_51 := reached 20100201
theorem rule_26c40f5c1c83_51 (d : Nat) (h : check_26c40f5c1c83_51 d) (later : Nat) (le : d ≤ later) :
    check_26c40f5c1c83_51 later := reached_later h le
example : ¬ check_26c40f5c1c83_51 20100131 ∧ check_26c40f5c1c83_51 20100201 := by
  unfold check_26c40f5c1c83_51 reached
  decide

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf2ee9bb75b2_30 (published day : Nat) := reached published day
theorem rule_bf2ee9bb75b2_30 (published d later : Nat) (h : check_bf2ee9bb75b2_30 published d) (le : d ≤ later) :
    check_bf2ee9bb75b2_30 published later := reached_later h le
example : ¬ check_bf2ee9bb75b2_30 20240229 20240228 := by
  unfold check_bf2ee9bb75b2_30 reached
  decide
example : check_bf2ee9bb75b2_30 20240229 20240229 ∧ check_bf2ee9bb75b2_30 20240229 20240301 := by
  unfold check_bf2ee9bb75b2_30 reached
  decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第三十一条（节选）　本条例自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9f8042eab38_31 := reached 20070201
theorem rule_b9f8042eab38_31 (d : Nat) (h : check_b9f8042eab38_31 d) (later : Nat) (le : d ≤ later) :
    check_b9f8042eab38_31 later := reached_later h le
example : ¬ check_b9f8042eab38_31 20070131 ∧ check_b9f8042eab38_31 20070201 := by
  unfold check_b9f8042eab38_31 reached
  decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第二十五条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09dc49391441_25 := reached 20041201
theorem rule_09dc49391441_25 (d : Nat) (h : check_09dc49391441_25 d) (later : Nat) (le : d ≤ later) :
    check_09dc49391441_25 later := reached_later h le
example : ¬ check_09dc49391441_25 20041130 ∧ check_09dc49391441_25 20041201 := by
  unfold check_09dc49391441_25 reached
  decide

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第四十二条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4b29cf23f13_42 := reached 20161201
theorem rule_e4b29cf23f13_42 (d : Nat) (h : check_e4b29cf23f13_42 d) (later : Nat) (le : d ≤ later) :
    check_e4b29cf23f13_42 later := reached_later h le
example : ¬ check_e4b29cf23f13_42 20161130 ∧ check_e4b29cf23f13_42 20161201 := by
  unfold check_e4b29cf23f13_42 reached
  decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十七条（节选）　本细则自2011年5月3日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1baae04b3e56_57 := reached 20110503
theorem rule_1baae04b3e56_57 (d : Nat) (h : check_1baae04b3e56_57 d) (later : Nat) (le : d ≤ later) :
    check_1baae04b3e56_57 later := reached_later h le
example : ¬ check_1baae04b3e56_57 20110502 ∧ check_1baae04b3e56_57 20110503 := by
  unfold check_1baae04b3e56_57 reached
  decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第六十一条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d9affa2c75a_61 := reached 20191101
theorem rule_8d9affa2c75a_61 (d : Nat) (h : check_8d9affa2c75a_61 d) (later : Nat) (le : d ≤ later) :
    check_8d9affa2c75a_61 later := reached_later h le
example : ¬ check_8d9affa2c75a_61 20191031 ∧ check_8d9affa2c75a_61 20191101 := by
  unfold check_8d9affa2c75a_61 reached
  decide

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第十三条（节选）　本办法自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3099b1ff433_13 := reached 20011201
theorem rule_c3099b1ff433_13 (d : Nat) (h : check_c3099b1ff433_13 d) (later : Nat) (le : d ≤ later) :
    check_c3099b1ff433_13 later := reached_later h le
example : ¬ check_c3099b1ff433_13 20011130 ∧ check_c3099b1ff433_13 20011201 := by
  unfold check_c3099b1ff433_13 reached
  decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五十四条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d0701d9bc1f_54 := reached 20091201
theorem rule_6d0701d9bc1f_54 (d : Nat) (h : check_6d0701d9bc1f_54 d) (later : Nat) (le : d ≤ later) :
    check_6d0701d9bc1f_54 later := reached_later h le
example : ¬ check_6d0701d9bc1f_54 20091130 ∧ check_6d0701d9bc1f_54 20091201 := by
  unfold check_6d0701d9bc1f_54 reached
  decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第四十四条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_062169a98956_44 := reached 20250301
theorem rule_062169a98956_44 (d : Nat) (h : check_062169a98956_44 d) (later : Nat) (le : d ≤ later) :
    check_062169a98956_44 later := reached_later h le
example : ¬ check_062169a98956_44 20250228 ∧ check_062169a98956_44 20250301 := by
  unfold check_062169a98956_44 reached
  decide

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第二十四条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9334f90994ee_24 := reached 20040301
theorem rule_9334f90994ee_24 (d : Nat) (h : check_9334f90994ee_24 d) (later : Nat) (le : d ≤ later) :
    check_9334f90994ee_24 later := reached_later h le
example : ¬ check_9334f90994ee_24 20040229 ∧ check_9334f90994ee_24 20040301 := by
  unfold check_9334f90994ee_24 reached
  decide

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五十四条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4631bcea6ac5_54 (published day : Nat) := reached published day
theorem rule_4631bcea6ac5_54 (published d later : Nat) (h : check_4631bcea6ac5_54 published d) (le : d ≤ later) :
    check_4631bcea6ac5_54 published later := reached_later h le
example : ¬ check_4631bcea6ac5_54 20240229 20240228 := by
  unfold check_4631bcea6ac5_54 reached
  decide
example : check_4631bcea6ac5_54 20240229 20240229 ∧ check_4631bcea6ac5_54 20240229 20240301 := by
  unfold check_4631bcea6ac5_54 reached
  decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第六十四条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b306c911ce54_64 := reached 20161001
theorem rule_b306c911ce54_64 (d : Nat) (h : check_b306c911ce54_64 d) (later : Nat) (le : d ≤ later) :
    check_b306c911ce54_64 later := reached_later h le
example : ¬ check_b306c911ce54_64 20160930 ∧ check_b306c911ce54_64 20161001 := by
  unfold check_b306c911ce54_64 reached
  decide

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十九条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c3a3bae48f9_29 := reached 20010801
theorem rule_0c3a3bae48f9_29 (d : Nat) (h : check_0c3a3bae48f9_29 d) (later : Nat) (le : d ≤ later) :
    check_0c3a3bae48f9_29 later := reached_later h le
example : ¬ check_0c3a3bae48f9_29 20010731 ∧ check_0c3a3bae48f9_29 20010801 := by
  unfold check_0c3a3bae48f9_29 reached
  decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9b96ddbc9d3_21 (published day : Nat) := reached published day
theorem rule_f9b96ddbc9d3_21 (published d later : Nat) (h : check_f9b96ddbc9d3_21 published d) (le : d ≤ later) :
    check_f9b96ddbc9d3_21 published later := reached_later h le
example : ¬ check_f9b96ddbc9d3_21 20240229 20240228 := by
  unfold check_f9b96ddbc9d3_21 reached
  decide
example : check_f9b96ddbc9d3_21 20240229 20240229 ∧ check_f9b96ddbc9d3_21 20240229 20240301 := by
  unfold check_f9b96ddbc9d3_21 reached
  decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六十四条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8182a9dcd187_64 := reached 20111001
theorem rule_8182a9dcd187_64 (d : Nat) (h : check_8182a9dcd187_64 d) (later : Nat) (le : d ≤ later) :
    check_8182a9dcd187_64 later := reached_later h le
example : ¬ check_8182a9dcd187_64 20110930 ∧ check_8182a9dcd187_64 20111001 := by
  unfold check_8182a9dcd187_64 reached
  decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十六条（节选）　本条例自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cd7a1ce2d4c_46 := reached 20060801
theorem rule_9cd7a1ce2d4c_46 (d : Nat) (h : check_9cd7a1ce2d4c_46 d) (later : Nat) (le : d ≤ later) :
    check_9cd7a1ce2d4c_46 later := reached_later h le
example : ¬ check_9cd7a1ce2d4c_46 20060731 ∧ check_9cd7a1ce2d4c_46 20060801 := by
  unfold check_9cd7a1ce2d4c_46 reached
  decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第五十七条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d89cff50cae_57 := reached 20150801
theorem rule_8d89cff50cae_57 (d : Nat) (h : check_8d89cff50cae_57 d) (later : Nat) (le : d ≤ later) :
    check_8d89cff50cae_57 later := reached_later h le
example : ¬ check_8d89cff50cae_57 20150731 ∧ check_8d89cff50cae_57 20150801 := by
  unfold check_8d89cff50cae_57 reached
  decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第九十四条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5be3f7717b57_94 := reached 20190601
theorem rule_5be3f7717b57_94 (d : Nat) (h : check_5be3f7717b57_94 d) (later : Nat) (le : d ≤ later) :
    check_5be3f7717b57_94 later := reached_later h le
example : ¬ check_5be3f7717b57_94 20190531 ∧ check_5be3f7717b57_94 20190601 := by
  unfold check_5be3f7717b57_94 reached
  decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第四十六条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4ed74d30762_46 := reached 20181201
theorem rule_a4ed74d30762_46 (d : Nat) (h : check_a4ed74d30762_46 d) (later : Nat) (le : d ≤ later) :
    check_a4ed74d30762_46 later := reached_later h le
example : ¬ check_a4ed74d30762_46 20181130 ∧ check_a4ed74d30762_46 20181201 := by
  unfold check_a4ed74d30762_46 reached
  decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第七十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aada10e7d458_71 := reached 20230301
theorem rule_aada10e7d458_71 (d : Nat) (h : check_aada10e7d458_71 d) (later : Nat) (le : d ≤ later) :
    check_aada10e7d458_71 later := reached_later h le
example : ¬ check_aada10e7d458_71 20230228 ∧ check_aada10e7d458_71 20230301 := by
  unfold check_aada10e7d458_71 reached
  decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十六条（节选）　本办法自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb8144c73feb_36 := reached 20030101
theorem rule_eb8144c73feb_36 (d : Nat) (h : check_eb8144c73feb_36 d) (later : Nat) (le : d ≤ later) :
    check_eb8144c73feb_36 later := reached_later h le
example : ¬ check_eb8144c73feb_36 20021231 ∧ check_eb8144c73feb_36 20030101 := by
  unfold check_eb8144c73feb_36 reached
  decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三十五条（节选）　本办法自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdfd2162f3a1_35 := reached 20060601
theorem rule_fdfd2162f3a1_35 (d : Nat) (h : check_fdfd2162f3a1_35 d) (later : Nat) (le : d ≤ later) :
    check_fdfd2162f3a1_35 later := reached_later h le
example : ¬ check_fdfd2162f3a1_35 20060531 ∧ check_fdfd2162f3a1_35 20060601 := by
  unfold check_fdfd2162f3a1_35 reached
  decide

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第二十五条（节选）　本办法自2003年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2205d435db5_25 := reached 20030601
theorem rule_b2205d435db5_25 (d : Nat) (h : check_b2205d435db5_25 d) (later : Nat) (le : d ≤ later) :
    check_b2205d435db5_25 later := reached_later h le
example : ¬ check_b2205d435db5_25 20030531 ∧ check_b2205d435db5_25 20030601 := by
  unfold check_b2205d435db5_25 reached
  decide

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十八条（节选）　本办法自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c92c55ac398_28 := reached 20010101
theorem rule_3c92c55ac398_28 (d : Nat) (h : check_3c92c55ac398_28 d) (later : Nat) (le : d ≤ later) :
    check_3c92c55ac398_28 later := reached_later h le
example : ¬ check_3c92c55ac398_28 20001231 ∧ check_3c92c55ac398_28 20010101 := by
  unfold check_3c92c55ac398_28 reached
  decide

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十九条（节选）　本办法自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a62a4bae143c_19 := reached 20080201
theorem rule_a62a4bae143c_19 (d : Nat) (h : check_a62a4bae143c_19 d) (later : Nat) (le : d ≤ later) :
    check_a62a4bae143c_19 later := reached_later h le
example : ¬ check_a62a4bae143c_19 20080131 ∧ check_a62a4bae143c_19 20080201 := by
  unfold check_a62a4bae143c_19 reached
  decide

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十九条（节选）　本办法自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fad502b8d07c_29 := reached 20080201
theorem rule_fad502b8d07c_29 (d : Nat) (h : check_fad502b8d07c_29 d) (later : Nat) (le : d ≤ later) :
    check_fad502b8d07c_29 later := reached_later h le
example : ¬ check_fad502b8d07c_29 20080131 ∧ check_fad502b8d07c_29 20080201 := by
  unfold check_fad502b8d07c_29 reached
  decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五十五条（节选）　本办法自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7398f4c8ec8c_55 := reached 20080901
theorem rule_7398f4c8ec8c_55 (d : Nat) (h : check_7398f4c8ec8c_55 d) (later : Nat) (le : d ≤ later) :
    check_7398f4c8ec8c_55 later := reached_later h le
example : ¬ check_7398f4c8ec8c_55 20080831 ∧ check_7398f4c8ec8c_55 20080901 := by
  unfold check_7398f4c8ec8c_55 reached
  decide

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第二十条（节选）　本办法自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bedfb3cb109e_20 := reached 20040901
theorem rule_bedfb3cb109e_20 (d : Nat) (h : check_bedfb3cb109e_20 d) (later : Nat) (le : d ≤ later) :
    check_bedfb3cb109e_20 later := reached_later h le
example : ¬ check_bedfb3cb109e_20 20040831 ∧ check_bedfb3cb109e_20 20040901 := by
  unfold check_bedfb3cb109e_20 reached
  decide

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fce6ce59e44_24 (published day : Nat) := reached published day
theorem rule_8fce6ce59e44_24 (published d later : Nat) (h : check_8fce6ce59e44_24 published d) (le : d ≤ later) :
    check_8fce6ce59e44_24 published later := reached_later h le
example : ¬ check_8fce6ce59e44_24 20240229 20240228 := by
  unfold check_8fce6ce59e44_24 reached
  decide
example : check_8fce6ce59e44_24 20240229 20240229 ∧ check_8fce6ce59e44_24 20240229 20240301 := by
  unfold check_8fce6ce59e44_24 reached
  decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fda55aeaff0f_44 (published day : Nat) := reached published day
theorem rule_fda55aeaff0f_44 (published d later : Nat) (h : check_fda55aeaff0f_44 published d) (le : d ≤ later) :
    check_fda55aeaff0f_44 published later := reached_later h le
example : ¬ check_fda55aeaff0f_44 20240229 20240228 := by
  unfold check_fda55aeaff0f_44 reached
  decide
example : check_fda55aeaff0f_44 20240229 20240229 ∧ check_fda55aeaff0f_44 20240229 20240301 := by
  unfold check_fda55aeaff0f_44 reached
  decide

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_926344260f0c_27 (published day : Nat) := reached published day
theorem rule_926344260f0c_27 (published d later : Nat) (h : check_926344260f0c_27 published d) (le : d ≤ later) :
    check_926344260f0c_27 published later := reached_later h le
example : ¬ check_926344260f0c_27 20240229 20240228 := by
  unfold check_926344260f0c_27 reached
  decide
example : check_926344260f0c_27 20240229 20240229 ∧ check_926344260f0c_27 20240229 20240301 := by
  unfold check_926344260f0c_27 reached
  decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51376753f2ce_39 (published day : Nat) := reached published day
theorem rule_51376753f2ce_39 (published d later : Nat) (h : check_51376753f2ce_39 published d) (le : d ≤ later) :
    check_51376753f2ce_39 published later := reached_later h le
example : ¬ check_51376753f2ce_39 20240229 20240228 := by
  unfold check_51376753f2ce_39 reached
  decide
example : check_51376753f2ce_39 20240229 20240229 ∧ check_51376753f2ce_39 20240229 20240301 := by
  unfold check_51376753f2ce_39 reached
  decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第三十一条（节选）　本办法自2006年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_803b2cd5f430_31 := reached 20060201
theorem rule_803b2cd5f430_31 (d : Nat) (h : check_803b2cd5f430_31 d) (later : Nat) (le : d ≤ later) :
    check_803b2cd5f430_31 later := reached_later h le
example : ¬ check_803b2cd5f430_31 20060131 ∧ check_803b2cd5f430_31 20060201 := by
  unfold check_803b2cd5f430_31 reached
  decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第五十三条（节选）　本办法自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e363feb4d1f9_53 := reached 20091001
theorem rule_e363feb4d1f9_53 (d : Nat) (h : check_e363feb4d1f9_53 d) (later : Nat) (le : d ≤ later) :
    check_e363feb4d1f9_53 later := reached_later h le
example : ¬ check_e363feb4d1f9_53 20090930 ∧ check_e363feb4d1f9_53 20091001 := by
  unfold check_e363feb4d1f9_53 reached
  decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十八条（节选）　本办法自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d83a689ed2cf_48 := reached 20140901
theorem rule_d83a689ed2cf_48 (d : Nat) (h : check_d83a689ed2cf_48 d) (later : Nat) (le : d ≤ later) :
    check_d83a689ed2cf_48 later := reached_later h le
example : ¬ check_d83a689ed2cf_48 20140831 ∧ check_d83a689ed2cf_48 20140901 := by
  unfold check_d83a689ed2cf_48 reached
  decide

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第五十二条（节选）　本办法自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b335d74bc9ca_52 := reached 20121001
theorem rule_b335d74bc9ca_52 (d : Nat) (h : check_b335d74bc9ca_52 d) (later : Nat) (le : d ≤ later) :
    check_b335d74bc9ca_52 later := reached_later h le
example : ¬ check_b335d74bc9ca_52 20120930 ∧ check_b335d74bc9ca_52 20121001 := by
  unfold check_b335d74bc9ca_52 reached
  decide

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第三十二条（节选）　本规定自1989年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8a9cbb76102_32 := reached 19890101
theorem rule_b8a9cbb76102_32 (d : Nat) (h : check_b8a9cbb76102_32 d) (later : Nat) (le : d ≤ later) :
    check_b8a9cbb76102_32 later := reached_later h le
example : ¬ check_b8a9cbb76102_32 19881231 ∧ check_b8a9cbb76102_32 19890101 := by
  unfold check_b8a9cbb76102_32 reached
  decide

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb57d4479c58_25 (published day : Nat) := reached published day
theorem rule_cb57d4479c58_25 (published d later : Nat) (h : check_cb57d4479c58_25 published d) (le : d ≤ later) :
    check_cb57d4479c58_25 published later := reached_later h le
example : ¬ check_cb57d4479c58_25 20240229 20240228 := by
  unfold check_cb57d4479c58_25 reached
  decide
example : check_cb57d4479c58_25 20240229 20240229 ∧ check_cb57d4479c58_25 20240229 20240301 := by
  unfold check_cb57d4479c58_25 reached
  decide

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二十九条（节选）　本办法自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_278d154d3bcf_29 := reached 20160201
theorem rule_278d154d3bcf_29 (d : Nat) (h : check_278d154d3bcf_29 d) (later : Nat) (le : d ≤ later) :
    check_278d154d3bcf_29 later := reached_later h le
example : ¬ check_278d154d3bcf_29 20160131 ∧ check_278d154d3bcf_29 20160201 := by
  unfold check_278d154d3bcf_29 reached
  decide

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第四十三条（节选）　本办法自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_516d8b90dda1_43 := reached 20061001
theorem rule_516d8b90dda1_43 (d : Nat) (h : check_516d8b90dda1_43 d) (later : Nat) (le : d ≤ later) :
    check_516d8b90dda1_43 later := reached_later h le
example : ¬ check_516d8b90dda1_43 20060930 ∧ check_516d8b90dda1_43 20061001 := by
  unfold check_516d8b90dda1_43 reached
  decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第三十一条（节选）　本办法自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cb718d21210_31 := reached 20020701
theorem rule_0cb718d21210_31 (d : Nat) (h : check_0cb718d21210_31 d) (later : Nat) (le : d ≤ later) :
    check_0cb718d21210_31 later := reached_later h le
example : ¬ check_0cb718d21210_31 20020630 ∧ check_0cb718d21210_31 20020701 := by
  unfold check_0cb718d21210_31 reached
  decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_464f23542bda_25 (published day : Nat) := reached published day
theorem rule_464f23542bda_25 (published d later : Nat) (h : check_464f23542bda_25 published d) (le : d ≤ later) :
    check_464f23542bda_25 published later := reached_later h le
example : ¬ check_464f23542bda_25 20240229 20240228 := by
  unfold check_464f23542bda_25 reached
  decide
example : check_464f23542bda_25 20240229 20240229 ∧ check_464f23542bda_25 20240229 20240301 := by
  unfold check_464f23542bda_25 reached
  decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b9e4bea41df_37 (published day : Nat) := reached published day
theorem rule_1b9e4bea41df_37 (published d later : Nat) (h : check_1b9e4bea41df_37 published d) (le : d ≤ later) :
    check_1b9e4bea41df_37 published later := reached_later h le
example : ¬ check_1b9e4bea41df_37 20240229 20240228 := by
  unfold check_1b9e4bea41df_37 reached
  decide
example : check_1b9e4bea41df_37 20240229 20240229 ∧ check_1b9e4bea41df_37 20240229 20240301 := by
  unfold check_1b9e4bea41df_37 reached
  decide

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十九条（节选）　本办法自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae7d3f2562ee_49 := reached 20171201
theorem rule_ae7d3f2562ee_49 (d : Nat) (h : check_ae7d3f2562ee_49 d) (later : Nat) (le : d ≤ later) :
    check_ae7d3f2562ee_49 later := reached_later h le
example : ¬ check_ae7d3f2562ee_49 20171130 ∧ check_ae7d3f2562ee_49 20171201 := by
  unfold check_ae7d3f2562ee_49 reached
  decide

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十六条（节选）　本办法自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1126cabf11c_36 := reached 20071201
theorem rule_f1126cabf11c_36 (d : Nat) (h : check_f1126cabf11c_36 d) (later : Nat) (le : d ≤ later) :
    check_f1126cabf11c_36 later := reached_later h le
example : ¬ check_f1126cabf11c_36 20071130 ∧ check_f1126cabf11c_36 20071201 := by
  unfold check_f1126cabf11c_36 reached
  decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第五十条（节选）　本办法自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60eb3371f326_50 := reached 20110601
theorem rule_60eb3371f326_50 (d : Nat) (h : check_60eb3371f326_50 d) (later : Nat) (le : d ≤ later) :
    check_60eb3371f326_50 later := reached_later h le
example : ¬ check_60eb3371f326_50 20110531 ∧ check_60eb3371f326_50 20110601 := by
  unfold check_60eb3371f326_50 reached
  decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第八十二条（节选）　本办法自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c95c89e21102_82 := reached 20081001
theorem rule_c95c89e21102_82 (d : Nat) (h : check_c95c89e21102_82 d) (later : Nat) (le : d ≤ later) :
    check_c95c89e21102_82 later := reached_later h le
example : ¬ check_c95c89e21102_82 20080930 ∧ check_c95c89e21102_82 20081001 := by
  unfold check_c95c89e21102_82 reached
  decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5ce9bba9c43_26 (published day : Nat) := reached published day
theorem rule_f5ce9bba9c43_26 (published d later : Nat) (h : check_f5ce9bba9c43_26 published d) (le : d ≤ later) :
    check_f5ce9bba9c43_26 published later := reached_later h le
example : ¬ check_f5ce9bba9c43_26 20240229 20240228 := by
  unfold check_f5ce9bba9c43_26 reached
  decide
example : check_f5ce9bba9c43_26 20240229 20240229 ∧ check_f5ce9bba9c43_26 20240229 20240301 := by
  unfold check_f5ce9bba9c43_26 reached
  decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第六十一条（节选）　本条例自2010年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_436973e351c5_61 := reached 20100801
theorem rule_436973e351c5_61 (d : Nat) (h : check_436973e351c5_61 d) (later : Nat) (le : d ≤ later) :
    check_436973e351c5_61 later := reached_later h le
example : ¬ check_436973e351c5_61 20100731 ∧ check_436973e351c5_61 20100801 := by
  unfold check_436973e351c5_61 reached
  decide

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第五十三条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f657c3caf6d_53 := reached 20240701
theorem rule_1f657c3caf6d_53 (d : Nat) (h : check_1f657c3caf6d_53 d) (later : Nat) (le : d ≤ later) :
    check_1f657c3caf6d_53 later := reached_later h le
example : ¬ check_1f657c3caf6d_53 20240630 ∧ check_1f657c3caf6d_53 20240701 := by
  unfold check_1f657c3caf6d_53 reached
  decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第六十条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f4ef5f0be3e_60 := reached 20101001
theorem rule_6f4ef5f0be3e_60 (d : Nat) (h : check_6f4ef5f0be3e_60 d) (later : Nat) (le : d ≤ later) :
    check_6f4ef5f0be3e_60 later := reached_later h le
example : ¬ check_6f4ef5f0be3e_60 20100930 ∧ check_6f4ef5f0be3e_60 20101001 := by
  unfold check_6f4ef5f0be3e_60 reached
  decide

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第四十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bc1d3a5fdd7_47 := reached 20200301
theorem rule_6bc1d3a5fdd7_47 (d : Nat) (h : check_6bc1d3a5fdd7_47 d) (later : Nat) (le : d ≤ later) :
    check_6bc1d3a5fdd7_47 later := reached_later h le
example : ¬ check_6bc1d3a5fdd7_47 20200229 ∧ check_6bc1d3a5fdd7_47 20200301 := by
  unfold check_6bc1d3a5fdd7_47 reached
  decide

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第四十二条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ea001829bc1_42 := reached 20160201
theorem rule_2ea001829bc1_42 (d : Nat) (h : check_2ea001829bc1_42 d) (later : Nat) (le : d ≤ later) :
    check_2ea001829bc1_42 later := reached_later h le
example : ¬ check_2ea001829bc1_42 20160131 ∧ check_2ea001829bc1_42 20160201 := by
  unfold check_2ea001829bc1_42 reached
  decide

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十九条（节选）　本条例自2014年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1adf542f1ca6_19 := reached 20140401
theorem rule_1adf542f1ca6_19 (d : Nat) (h : check_1adf542f1ca6_19 d) (later : Nat) (le : d ≤ later) :
    check_1adf542f1ca6_19 later := reached_later h le
example : ¬ check_1adf542f1ca6_19 20140331 ∧ check_1adf542f1ca6_19 20140401 := by
  unfold check_1adf542f1ca6_19 reached
  decide

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_862d13e5b518_47 (published day : Nat) := reached published day
theorem rule_862d13e5b518_47 (published d later : Nat) (h : check_862d13e5b518_47 published d) (le : d ≤ later) :
    check_862d13e5b518_47 published later := reached_later h le
example : ¬ check_862d13e5b518_47 20240229 20240228 := by
  unfold check_862d13e5b518_47 reached
  decide
example : check_862d13e5b518_47 20240229 20240229 ∧ check_862d13e5b518_47 20240229 20240301 := by
  unfold check_862d13e5b518_47 reached
  decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第六十条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1ee77ccddae_60 := reached 20150601
theorem rule_f1ee77ccddae_60 (d : Nat) (h : check_f1ee77ccddae_60 d) (later : Nat) (le : d ≤ later) :
    check_f1ee77ccddae_60 later := reached_later h le
example : ¬ check_f1ee77ccddae_60 20150531 ∧ check_f1ee77ccddae_60 20150601 := by
  unfold check_f1ee77ccddae_60 reached
  decide

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f689939c800a_31 (published day : Nat) := reached published day
theorem rule_f689939c800a_31 (published d later : Nat) (h : check_f689939c800a_31 published d) (le : d ≤ later) :
    check_f689939c800a_31 published later := reached_later h le
example : ¬ check_f689939c800a_31 20240229 20240228 := by
  unfold check_f689939c800a_31 reached
  decide
example : check_f689939c800a_31 20240229 20240229 ∧ check_f689939c800a_31 20240229 20240301 := by
  unfold check_f689939c800a_31 reached
  decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十六条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2a8a2e390c8_36 := reached 20141201
theorem rule_e2a8a2e390c8_36 (d : Nat) (h : check_e2a8a2e390c8_36 d) (later : Nat) (le : d ≤ later) :
    check_e2a8a2e390c8_36 later := reached_later h le
example : ¬ check_e2a8a2e390c8_36 20141130 ∧ check_e2a8a2e390c8_36 20141201 := by
  unfold check_e2a8a2e390c8_36 reached
  decide

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第二十二条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92b41408f060_22 := reached 20021101
theorem rule_92b41408f060_22 (d : Nat) (h : check_92b41408f060_22 d) (later : Nat) (le : d ≤ later) :
    check_92b41408f060_22 later := reached_later h le
example : ¬ check_92b41408f060_22 20021031 ∧ check_92b41408f060_22 20021101 := by
  unfold check_92b41408f060_22 reached
  decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第三十五条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a42eeb04ecb_35 := reached 20031101
theorem rule_0a42eeb04ecb_35 (d : Nat) (h : check_0a42eeb04ecb_35 d) (later : Nat) (le : d ≤ later) :
    check_0a42eeb04ecb_35 later := reached_later h le
example : ¬ check_0a42eeb04ecb_35 20031031 ∧ check_0a42eeb04ecb_35 20031101 := by
  unfold check_0a42eeb04ecb_35 reached
  decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十八条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb0208c26ead_38 := reached 20090601
theorem rule_eb0208c26ead_38 (d : Nat) (h : check_eb0208c26ead_38 d) (later : Nat) (le : d ≤ later) :
    check_eb0208c26ead_38 later := reached_later h le
example : ¬ check_eb0208c26ead_38 20090531 ∧ check_eb0208c26ead_38 20090601 := by
  unfold check_eb0208c26ead_38 reached
  decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第三十二条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4fdb04e05a8_32 := reached 20110301
theorem rule_d4fdb04e05a8_32 (d : Nat) (h : check_d4fdb04e05a8_32 d) (later : Nat) (le : d ≤ later) :
    check_d4fdb04e05a8_32 later := reached_later h le
example : ¬ check_d4fdb04e05a8_32 20110228 ∧ check_d4fdb04e05a8_32 20110301 := by
  unfold check_d4fdb04e05a8_32 reached
  decide

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十九条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d472559ef07_39 := reached 20120201
theorem rule_8d472559ef07_39 (d : Nat) (h : check_8d472559ef07_39 d) (later : Nat) (le : d ≤ later) :
    check_8d472559ef07_39 later := reached_later h le
example : ¬ check_8d472559ef07_39 20120131 ∧ check_8d472559ef07_39 20120201 := by
  unfold check_8d472559ef07_39 reached
  decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十九条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fea2cc63fca_39 := reached 20240301
theorem rule_8fea2cc63fca_39 (d : Nat) (h : check_8fea2cc63fca_39 d) (later : Nat) (le : d ≤ later) :
    check_8fea2cc63fca_39 later := reached_later h le
example : ¬ check_8fea2cc63fca_39 20240229 ∧ check_8fea2cc63fca_39 20240301 := by
  unfold check_8fea2cc63fca_39 reached
  decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第八十条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11584eabb1f8_80 := reached 20140701
theorem rule_11584eabb1f8_80 (d : Nat) (h : check_11584eabb1f8_80 d) (later : Nat) (le : d ≤ later) :
    check_11584eabb1f8_80 later := reached_later h le
example : ¬ check_11584eabb1f8_80 20140630 ∧ check_11584eabb1f8_80 20140701 := by
  unfold check_11584eabb1f8_80 reached
  decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第七十五条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c678db679fa1_75 := reached 20201201
theorem rule_c678db679fa1_75 (d : Nat) (h : check_c678db679fa1_75 d) (later : Nat) (le : d ≤ later) :
    check_c678db679fa1_75 later := reached_later h le
example : ¬ check_c678db679fa1_75 20201130 ∧ check_c678db679fa1_75 20201201 := by
  unfold check_c678db679fa1_75 reached
  decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第四十七条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4eae8bf072a2_47 := reached 20181201
theorem rule_4eae8bf072a2_47 (d : Nat) (h : check_4eae8bf072a2_47 d) (later : Nat) (le : d ≤ later) :
    check_4eae8bf072a2_47 later := reached_later h le
example : ¬ check_4eae8bf072a2_47 20181130 ∧ check_4eae8bf072a2_47 20181201 := by
  unfold check_4eae8bf072a2_47 reached
  decide

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二十四条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aee6523730c0_24 := reached 20071201
theorem rule_aee6523730c0_24 (d : Nat) (h : check_aee6523730c0_24 d) (later : Nat) (le : d ≤ later) :
    check_aee6523730c0_24 later := reached_later h le
example : ¬ check_aee6523730c0_24 20071130 ∧ check_aee6523730c0_24 20071201 := by
  unfold check_aee6523730c0_24 reached
  decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第四十二条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09bf010a5a0e_42 := reached 20111001
theorem rule_09bf010a5a0e_42 (d : Nat) (h : check_09bf010a5a0e_42 d) (later : Nat) (le : d ≤ later) :
    check_09bf010a5a0e_42 later := reached_later h le
example : ¬ check_09bf010a5a0e_42 20110930 ∧ check_09bf010a5a0e_42 20111001 := by
  unfold check_09bf010a5a0e_42 reached
  decide

end LocalLaw.Supplement
