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

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_812a4f9f750c_25 (published day : Nat) := reached published day
theorem rule_812a4f9f750c_25 (published d later : Nat) (h : check_812a4f9f750c_25 published d) (le : d ≤ later) :
    check_812a4f9f750c_25 published later := reached_later h le
example : ¬ check_812a4f9f750c_25 20240229 20240228 := by
  unfold check_812a4f9f750c_25 reached
  decide
example : check_812a4f9f750c_25 20240229 20240229 ∧ check_812a4f9f750c_25 20240229 20240301 := by
  unfold check_812a4f9f750c_25 reached
  decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_337714c0de42_37 (published day : Nat) := reached published day
theorem rule_337714c0de42_37 (published d later : Nat) (h : check_337714c0de42_37 published d) (le : d ≤ later) :
    check_337714c0de42_37 published later := reached_later h le
example : ¬ check_337714c0de42_37 20240229 20240228 := by
  unfold check_337714c0de42_37 reached
  decide
example : check_337714c0de42_37 20240229 20240229 ∧ check_337714c0de42_37 20240229 20240301 := by
  unfold check_337714c0de42_37 reached
  decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第五十一条（节选）　本条例自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3d8dc5376ba_51 := reached 20230801
theorem rule_e3d8dc5376ba_51 (d : Nat) (h : check_e3d8dc5376ba_51 d) (later : Nat) (le : d ≤ later) :
    check_e3d8dc5376ba_51 later := reached_later h le
example : ¬ check_e3d8dc5376ba_51 20230731 ∧ check_e3d8dc5376ba_51 20230801 := by
  unfold check_e3d8dc5376ba_51 reached
  decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f7a809d3a08_41 (published day : Nat) := reached published day
theorem rule_3f7a809d3a08_41 (published d later : Nat) (h : check_3f7a809d3a08_41 published d) (le : d ≤ later) :
    check_3f7a809d3a08_41 published later := reached_later h le
example : ¬ check_3f7a809d3a08_41 20240229 20240228 := by
  unfold check_3f7a809d3a08_41 reached
  decide
example : check_3f7a809d3a08_41 20240229 20240229 ∧ check_3f7a809d3a08_41 20240229 20240301 := by
  unfold check_3f7a809d3a08_41 reached
  decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94d34cf9a1e6_38 (published day : Nat) := reached published day
theorem rule_94d34cf9a1e6_38 (published d later : Nat) (h : check_94d34cf9a1e6_38 published d) (le : d ≤ later) :
    check_94d34cf9a1e6_38 published later := reached_later h le
example : ¬ check_94d34cf9a1e6_38 20240229 20240228 := by
  unfold check_94d34cf9a1e6_38 reached
  decide
example : check_94d34cf9a1e6_38 20240229 20240229 ∧ check_94d34cf9a1e6_38 20240229 20240301 := by
  unfold check_94d34cf9a1e6_38 reached
  decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_896b435b3e96_45 (published day : Nat) := reached published day
theorem rule_896b435b3e96_45 (published d later : Nat) (h : check_896b435b3e96_45 published d) (le : d ≤ later) :
    check_896b435b3e96_45 published later := reached_later h le
example : ¬ check_896b435b3e96_45 20240229 20240228 := by
  unfold check_896b435b3e96_45 reached
  decide
example : check_896b435b3e96_45 20240229 20240229 ∧ check_896b435b3e96_45 20240229 20240301 := by
  unfold check_896b435b3e96_45 reached
  decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dd387639822_44 (published day : Nat) := reached published day
theorem rule_9dd387639822_44 (published d later : Nat) (h : check_9dd387639822_44 published d) (le : d ≤ later) :
    check_9dd387639822_44 published later := reached_later h le
example : ¬ check_9dd387639822_44 20240229 20240228 := by
  unfold check_9dd387639822_44 reached
  decide
example : check_9dd387639822_44 20240229 20240229 ∧ check_9dd387639822_44 20240229 20240301 := by
  unfold check_9dd387639822_44 reached
  decide

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十九条（节选）　本规定自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43fe1e81f13c_19 := reached 20070201
theorem rule_43fe1e81f13c_19 (d : Nat) (h : check_43fe1e81f13c_19 d) (later : Nat) (le : d ≤ later) :
    check_43fe1e81f13c_19 later := reached_later h le
example : ¬ check_43fe1e81f13c_19 20070131 ∧ check_43fe1e81f13c_19 20070201 := by
  unfold check_43fe1e81f13c_19 reached
  decide

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f38deb8c9401_45 (published day : Nat) := reached published day
theorem rule_f38deb8c9401_45 (published d later : Nat) (h : check_f38deb8c9401_45 published d) (le : d ≤ later) :
    check_f38deb8c9401_45 published later := reached_later h le
example : ¬ check_f38deb8c9401_45 20240229 20240228 := by
  unfold check_f38deb8c9401_45 reached
  decide
example : check_f38deb8c9401_45 20240229 20240229 ∧ check_f38deb8c9401_45 20240229 20240301 := by
  unfold check_f38deb8c9401_45 reached
  decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第七十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d63fdf5fb53d_72 (published day : Nat) := reached published day
theorem rule_d63fdf5fb53d_72 (published d later : Nat) (h : check_d63fdf5fb53d_72 published d) (le : d ≤ later) :
    check_d63fdf5fb53d_72 published later := reached_later h le
example : ¬ check_d63fdf5fb53d_72 20240229 20240228 := by
  unfold check_d63fdf5fb53d_72 reached
  decide
example : check_d63fdf5fb53d_72 20240229 20240229 ∧ check_d63fdf5fb53d_72 20240229 20240301 := by
  unfold check_d63fdf5fb53d_72 reached
  decide

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第二十二条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8abb7fa66e9d_22 := reached 20050101
theorem rule_8abb7fa66e9d_22 (d : Nat) (h : check_8abb7fa66e9d_22 d) (later : Nat) (le : d ≤ later) :
    check_8abb7fa66e9d_22 later := reached_later h le
example : ¬ check_8abb7fa66e9d_22 20041231 ∧ check_8abb7fa66e9d_22 20050101 := by
  unfold check_8abb7fa66e9d_22 reached
  decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第四十二条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab354f853351_42 := reached 20170801
theorem rule_ab354f853351_42 (d : Nat) (h : check_ab354f853351_42 d) (later : Nat) (le : d ≤ later) :
    check_ab354f853351_42 later := reached_later h le
example : ¬ check_ab354f853351_42 20170731 ∧ check_ab354f853351_42 20170801 := by
  unfold check_ab354f853351_42 reached
  decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第五十三条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1924b68527be_53 := reached 20101201
theorem rule_1924b68527be_53 (d : Nat) (h : check_1924b68527be_53 d) (later : Nat) (le : d ≤ later) :
    check_1924b68527be_53 later := reached_later h le
example : ¬ check_1924b68527be_53 20101130 ∧ check_1924b68527be_53 20101201 := by
  unfold check_1924b68527be_53 reached
  decide

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第十条（节选）　本办法自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e500dd9fbc16_10 := reached 20081101
theorem rule_e500dd9fbc16_10 (d : Nat) (h : check_e500dd9fbc16_10 d) (later : Nat) (le : d ≤ later) :
    check_e500dd9fbc16_10 later := reached_later h le
example : ¬ check_e500dd9fbc16_10 20081031 ∧ check_e500dd9fbc16_10 20081101 := by
  unfold check_e500dd9fbc16_10 reached
  decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_250f28f7f8c9_49 := reached 20180101
theorem rule_250f28f7f8c9_49 (d : Nat) (h : check_250f28f7f8c9_49 d) (later : Nat) (le : d ≤ later) :
    check_250f28f7f8c9_49 later := reached_later h le
example : ¬ check_250f28f7f8c9_49 20171231 ∧ check_250f28f7f8c9_49 20180101 := by
  unfold check_250f28f7f8c9_49 reached
  decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七十四条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a7bb120f123_74 := reached 20120101
theorem rule_7a7bb120f123_74 (d : Nat) (h : check_7a7bb120f123_74 d) (later : Nat) (le : d ≤ later) :
    check_7a7bb120f123_74 later := reached_later h le
example : ¬ check_7a7bb120f123_74 20111231 ∧ check_7a7bb120f123_74 20120101 := by
  unfold check_7a7bb120f123_74 reached
  decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第六十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67bb7440d11e_62 := reached 20190101
theorem rule_67bb7440d11e_62 (d : Nat) (h : check_67bb7440d11e_62 d) (later : Nat) (le : d ≤ later) :
    check_67bb7440d11e_62 later := reached_later h le
example : ¬ check_67bb7440d11e_62 20181231 ∧ check_67bb7440d11e_62 20190101 := by
  unfold check_67bb7440d11e_62 reached
  decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第二十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d11e8bc92dbf_27 (published day : Nat) := reached published day
theorem rule_d11e8bc92dbf_27 (published d later : Nat) (h : check_d11e8bc92dbf_27 published d) (le : d ≤ later) :
    check_d11e8bc92dbf_27 published later := reached_later h le
example : ¬ check_d11e8bc92dbf_27 20240229 20240228 := by
  unfold check_d11e8bc92dbf_27 reached
  decide
example : check_d11e8bc92dbf_27 20240229 20240229 ∧ check_d11e8bc92dbf_27 20240229 20240301 := by
  unfold check_d11e8bc92dbf_27 reached
  decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第六十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5659c0141131_62 := reached 20070101
theorem rule_5659c0141131_62 (d : Nat) (h : check_5659c0141131_62 d) (later : Nat) (le : d ≤ later) :
    check_5659c0141131_62 later := reached_later h le
example : ¬ check_5659c0141131_62 20061231 ∧ check_5659c0141131_62 20070101 := by
  unfold check_5659c0141131_62 reached
  decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14a4fb4679e8_41 (published day : Nat) := reached published day
theorem rule_14a4fb4679e8_41 (published d later : Nat) (h : check_14a4fb4679e8_41 published d) (le : d ≤ later) :
    check_14a4fb4679e8_41 published later := reached_later h le
example : ¬ check_14a4fb4679e8_41 20240229 20240228 := by
  unfold check_14a4fb4679e8_41 reached
  decide
example : check_14a4fb4679e8_41 20240229 20240229 ∧ check_14a4fb4679e8_41 20240229 20240301 := by
  unfold check_14a4fb4679e8_41 reached
  decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第三十八条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bc483dbde76_38 := reached 20160101
theorem rule_2bc483dbde76_38 (d : Nat) (h : check_2bc483dbde76_38 d) (later : Nat) (le : d ≤ later) :
    check_2bc483dbde76_38 later := reached_later h le
example : ¬ check_2bc483dbde76_38 20151231 ∧ check_2bc483dbde76_38 20160101 := by
  unfold check_2bc483dbde76_38 reached
  decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十五条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a225ee1f527c_45 := reached 20050301
theorem rule_a225ee1f527c_45 (d : Nat) (h : check_a225ee1f527c_45 d) (later : Nat) (le : d ≤ later) :
    check_a225ee1f527c_45 later := reached_later h le
example : ¬ check_a225ee1f527c_45 20050228 ∧ check_a225ee1f527c_45 20050301 := by
  unfold check_a225ee1f527c_45 reached
  decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_533c0384460f_45 (published day : Nat) := reached published day
theorem rule_533c0384460f_45 (published d later : Nat) (h : check_533c0384460f_45 published d) (le : d ≤ later) :
    check_533c0384460f_45 published later := reached_later h le
example : ¬ check_533c0384460f_45 20240229 20240228 := by
  unfold check_533c0384460f_45 reached
  decide
example : check_533c0384460f_45 20240229 20240229 ∧ check_533c0384460f_45 20240229 20240301 := by
  unfold check_533c0384460f_45 reached
  decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第五十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60469e0e59da_52 (published day : Nat) := reached published day
theorem rule_60469e0e59da_52 (published d later : Nat) (h : check_60469e0e59da_52 published d) (le : d ≤ later) :
    check_60469e0e59da_52 published later := reached_later h le
example : ¬ check_60469e0e59da_52 20240229 20240228 := by
  unfold check_60469e0e59da_52 reached
  decide
example : check_60469e0e59da_52 20240229 20240229 ∧ check_60469e0e59da_52 20240229 20240301 := by
  unfold check_60469e0e59da_52 reached
  decide

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0499cfb75e65_47 (published day : Nat) := reached published day
theorem rule_0499cfb75e65_47 (published d later : Nat) (h : check_0499cfb75e65_47 published d) (le : d ≤ later) :
    check_0499cfb75e65_47 published later := reached_later h le
example : ¬ check_0499cfb75e65_47 20240229 20240228 := by
  unfold check_0499cfb75e65_47 reached
  decide
example : check_0499cfb75e65_47 20240229 20240229 ∧ check_0499cfb75e65_47 20240229 20240301 := by
  unfold check_0499cfb75e65_47 reached
  decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4837add5bd72_40 (published day : Nat) := reached published day
theorem rule_4837add5bd72_40 (published d later : Nat) (h : check_4837add5bd72_40 published d) (le : d ≤ later) :
    check_4837add5bd72_40 published later := reached_later h le
example : ¬ check_4837add5bd72_40 20240229 20240228 := by
  unfold check_4837add5bd72_40 reached
  decide
example : check_4837add5bd72_40 20240229 20240229 ∧ check_4837add5bd72_40 20240229 20240301 := by
  unfold check_4837add5bd72_40 reached
  decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十七条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b3e29d2d188_47 := reached 20190701
theorem rule_9b3e29d2d188_47 (d : Nat) (h : check_9b3e29d2d188_47 d) (later : Nat) (le : d ≤ later) :
    check_9b3e29d2d188_47 later := reached_later h le
example : ¬ check_9b3e29d2d188_47 20190630 ∧ check_9b3e29d2d188_47 20190701 := by
  unfold check_9b3e29d2d188_47 reached
  decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第三十三条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83574a9fca6b_33 := reached 20040101
theorem rule_83574a9fca6b_33 (d : Nat) (h : check_83574a9fca6b_33 d) (later : Nat) (le : d ≤ later) :
    check_83574a9fca6b_33 later := reached_later h le
example : ¬ check_83574a9fca6b_33 20031231 ∧ check_83574a9fca6b_33 20040101 := by
  unfold check_83574a9fca6b_33 reached
  decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五十四条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d8c3a79e706_54 := reached 20080101
theorem rule_3d8c3a79e706_54 (d : Nat) (h : check_3d8c3a79e706_54 d) (later : Nat) (le : d ≤ later) :
    check_3d8c3a79e706_54 later := reached_later h le
example : ¬ check_3d8c3a79e706_54 20071231 ∧ check_3d8c3a79e706_54 20080101 := by
  unfold check_3d8c3a79e706_54 reached
  decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第三十条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43d2f3050348_30 := reached 20080101
theorem rule_43d2f3050348_30 (d : Nat) (h : check_43d2f3050348_30 d) (later : Nat) (le : d ≤ later) :
    check_43d2f3050348_30 later := reached_later h le
example : ¬ check_43d2f3050348_30 20071231 ∧ check_43d2f3050348_30 20080101 := by
  unfold check_43d2f3050348_30 reached
  decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb0b626188a9_53 (published day : Nat) := reached published day
theorem rule_cb0b626188a9_53 (published d later : Nat) (h : check_cb0b626188a9_53 published d) (le : d ≤ later) :
    check_cb0b626188a9_53 published later := reached_later h le
example : ¬ check_cb0b626188a9_53 20240229 20240228 := by
  unfold check_cb0b626188a9_53 reached
  decide
example : check_cb0b626188a9_53 20240229 20240229 ∧ check_cb0b626188a9_53 20240229 20240301 := by
  unfold check_cb0b626188a9_53 reached
  decide

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f34db8474072_16 (published day : Nat) := reached published day
theorem rule_f34db8474072_16 (published d later : Nat) (h : check_f34db8474072_16 published d) (le : d ≤ later) :
    check_f34db8474072_16 published later := reached_later h le
example : ¬ check_f34db8474072_16 20240229 20240228 := by
  unfold check_f34db8474072_16 reached
  decide
example : check_f34db8474072_16 20240229 20240229 ∧ check_f34db8474072_16 20240229 20240301 := by
  unfold check_f34db8474072_16 reached
  decide

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第三十条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df63dd0f45c9_30 := reached 20051101
theorem rule_df63dd0f45c9_30 (d : Nat) (h : check_df63dd0f45c9_30 d) (later : Nat) (le : d ≤ later) :
    check_df63dd0f45c9_30 later := reached_later h le
example : ¬ check_df63dd0f45c9_30 20051031 ∧ check_df63dd0f45c9_30 20051101 := by
  unfold check_df63dd0f45c9_30 reached
  decide

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f912aa76fab2_34 (published day : Nat) := reached published day
theorem rule_f912aa76fab2_34 (published d later : Nat) (h : check_f912aa76fab2_34 published d) (le : d ≤ later) :
    check_f912aa76fab2_34 published later := reached_later h le
example : ¬ check_f912aa76fab2_34 20240229 20240228 := by
  unfold check_f912aa76fab2_34 reached
  decide
example : check_f912aa76fab2_34 20240229 20240229 ∧ check_f912aa76fab2_34 20240229 20240301 := by
  unfold check_f912aa76fab2_34 reached
  decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd18224d19e5_88 (published day : Nat) := reached published day
theorem rule_cd18224d19e5_88 (published d later : Nat) (h : check_cd18224d19e5_88 published d) (le : d ≤ later) :
    check_cd18224d19e5_88 published later := reached_later h le
example : ¬ check_cd18224d19e5_88 20240229 20240228 := by
  unfold check_cd18224d19e5_88 reached
  decide
example : check_cd18224d19e5_88 20240229 20240229 ∧ check_cd18224d19e5_88 20240229 20240301 := by
  unfold check_cd18224d19e5_88 reached
  decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第四十四条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e23d8a78fae_44 := reached 20060701
theorem rule_3e23d8a78fae_44 (d : Nat) (h : check_3e23d8a78fae_44 d) (later : Nat) (le : d ≤ later) :
    check_3e23d8a78fae_44 later := reached_later h le
example : ¬ check_3e23d8a78fae_44 20060630 ∧ check_3e23d8a78fae_44 20060701 := by
  unfold check_3e23d8a78fae_44 reached
  decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第五十条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d8205710ad5_50 := reached 20090601
theorem rule_2d8205710ad5_50 (d : Nat) (h : check_2d8205710ad5_50 d) (later : Nat) (le : d ≤ later) :
    check_2d8205710ad5_50 later := reached_later h le
example : ¬ check_2d8205710ad5_50 20090531 ∧ check_2d8205710ad5_50 20090601 := by
  unfold check_2d8205710ad5_50 reached
  decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第七十五条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65f2c8c814b3_75 := reached 20120301
theorem rule_65f2c8c814b3_75 (d : Nat) (h : check_65f2c8c814b3_75 d) (later : Nat) (le : d ≤ later) :
    check_65f2c8c814b3_75 later := reached_later h le
example : ¬ check_65f2c8c814b3_75 20120229 ∧ check_65f2c8c814b3_75 20120301 := by
  unfold check_65f2c8c814b3_75 reached
  decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十九条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e8b5130c80e_39 := reached 20040601
theorem rule_1e8b5130c80e_39 (d : Nat) (h : check_1e8b5130c80e_39 d) (later : Nat) (le : d ≤ later) :
    check_1e8b5130c80e_39 later := reached_later h le
example : ¬ check_1e8b5130c80e_39 20040531 ∧ check_1e8b5130c80e_39 20040601 := by
  unfold check_1e8b5130c80e_39 reached
  decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七十四条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f7b9d5e80c3_74 := reached 20100301
theorem rule_4f7b9d5e80c3_74 (d : Nat) (h : check_4f7b9d5e80c3_74 d) (later : Nat) (le : d ≤ later) :
    check_4f7b9d5e80c3_74 later := reached_later h le
example : ¬ check_4f7b9d5e80c3_74 20100228 ∧ check_4f7b9d5e80c3_74 20100301 := by
  unfold check_4f7b9d5e80c3_74 reached
  decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第七十九条（节选）　本条例自2009年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc175734a1ee_79 := reached 20090401
theorem rule_fc175734a1ee_79 (d : Nat) (h : check_fc175734a1ee_79 d) (later : Nat) (le : d ≤ later) :
    check_fc175734a1ee_79 later := reached_later h le
example : ¬ check_fc175734a1ee_79 20090331 ∧ check_fc175734a1ee_79 20090401 := by
  unfold check_fc175734a1ee_79 reached
  decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c433f1e91c9_35 (published day : Nat) := reached published day
theorem rule_3c433f1e91c9_35 (published d later : Nat) (h : check_3c433f1e91c9_35 published d) (le : d ≤ later) :
    check_3c433f1e91c9_35 published later := reached_later h le
example : ¬ check_3c433f1e91c9_35 20240229 20240228 := by
  unfold check_3c433f1e91c9_35 reached
  decide
example : check_3c433f1e91c9_35 20240229 20240229 ∧ check_3c433f1e91c9_35 20240229 20240301 := by
  unfold check_3c433f1e91c9_35 reached
  decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第五十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38d11e89674b_51 := reached 20120501
theorem rule_38d11e89674b_51 (d : Nat) (h : check_38d11e89674b_51 d) (later : Nat) (le : d ≤ later) :
    check_38d11e89674b_51 later := reached_later h le
example : ¬ check_38d11e89674b_51 20120430 ∧ check_38d11e89674b_51 20120501 := by
  unfold check_38d11e89674b_51 reached
  decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第六十一条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa9cb7ce2361_61 := reached 20141201
theorem rule_fa9cb7ce2361_61 (d : Nat) (h : check_fa9cb7ce2361_61 d) (later : Nat) (le : d ≤ later) :
    check_fa9cb7ce2361_61 later := reached_later h le
example : ¬ check_fa9cb7ce2361_61 20141130 ∧ check_fa9cb7ce2361_61 20141201 := by
  unfold check_fa9cb7ce2361_61 reached
  decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60fdad97aa85_44 (published day : Nat) := reached published day
theorem rule_60fdad97aa85_44 (published d later : Nat) (h : check_60fdad97aa85_44 published d) (le : d ≤ later) :
    check_60fdad97aa85_44 published later := reached_later h le
example : ¬ check_60fdad97aa85_44 20240229 20240228 := by
  unfold check_60fdad97aa85_44 reached
  decide
example : check_60fdad97aa85_44 20240229 20240229 ∧ check_60fdad97aa85_44 20240229 20240301 := by
  unfold check_60fdad97aa85_44 reached
  decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ff4c66268bc_59 (published day : Nat) := reached published day
theorem rule_1ff4c66268bc_59 (published d later : Nat) (h : check_1ff4c66268bc_59 published d) (le : d ≤ later) :
    check_1ff4c66268bc_59 published later := reached_later h le
example : ¬ check_1ff4c66268bc_59 20240229 20240228 := by
  unfold check_1ff4c66268bc_59 reached
  decide
example : check_1ff4c66268bc_59 20240229 20240229 ∧ check_1ff4c66268bc_59 20240229 20240301 := by
  unfold check_1ff4c66268bc_59 reached
  decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d713a09afa9a_29 (published day : Nat) := reached published day
theorem rule_d713a09afa9a_29 (published d later : Nat) (h : check_d713a09afa9a_29 published d) (le : d ≤ later) :
    check_d713a09afa9a_29 published later := reached_later h le
example : ¬ check_d713a09afa9a_29 20240229 20240228 := by
  unfold check_d713a09afa9a_29 reached
  decide
example : check_d713a09afa9a_29 20240229 20240229 ∧ check_d713a09afa9a_29 20240229 20240301 := by
  unfold check_d713a09afa9a_29 reached
  decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第七十条（节选）　本实施办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c311be551e7_70 := reached 20080101
theorem rule_8c311be551e7_70 (d : Nat) (h : check_8c311be551e7_70 d) (later : Nat) (le : d ≤ later) :
    check_8c311be551e7_70 later := reached_later h le
example : ¬ check_8c311be551e7_70 20071231 ∧ check_8c311be551e7_70 20080101 := by
  unfold check_8c311be551e7_70 reached
  decide

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c539404dc9a_34 (published day : Nat) := reached published day
theorem rule_7c539404dc9a_34 (published d later : Nat) (h : check_7c539404dc9a_34 published d) (le : d ≤ later) :
    check_7c539404dc9a_34 published later := reached_later h le
example : ¬ check_7c539404dc9a_34 20240229 20240228 := by
  unfold check_7c539404dc9a_34 reached
  decide
example : check_7c539404dc9a_34 20240229 20240229 ∧ check_7c539404dc9a_34 20240229 20240301 := by
  unfold check_7c539404dc9a_34 reached
  decide

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第四十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f642563e0525_44 (published day : Nat) := reached published day
theorem rule_f642563e0525_44 (published d later : Nat) (h : check_f642563e0525_44 published d) (le : d ≤ later) :
    check_f642563e0525_44 published later := reached_later h le
example : ¬ check_f642563e0525_44 20240229 20240228 := by
  unfold check_f642563e0525_44 reached
  decide
example : check_f642563e0525_44 20240229 20240229 ∧ check_f642563e0525_44 20240229 20240301 := by
  unfold check_f642563e0525_44 reached
  decide

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第三十二条（节选）　本办法自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76896c41a232_32 := reached 20020901
theorem rule_76896c41a232_32 (d : Nat) (h : check_76896c41a232_32 d) (later : Nat) (le : d ≤ later) :
    check_76896c41a232_32 later := reached_later h le
example : ¬ check_76896c41a232_32 20020831 ∧ check_76896c41a232_32 20020901 := by
  unfold check_76896c41a232_32 reached
  decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b03233960e6_36 (published day : Nat) := reached published day
theorem rule_0b03233960e6_36 (published d later : Nat) (h : check_0b03233960e6_36 published d) (le : d ≤ later) :
    check_0b03233960e6_36 published later := reached_later h le
example : ¬ check_0b03233960e6_36 20240229 20240228 := by
  unfold check_0b03233960e6_36 reached
  decide
example : check_0b03233960e6_36 20240229 20240229 ∧ check_0b03233960e6_36 20240229 20240301 := by
  unfold check_0b03233960e6_36 reached
  decide

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第三十四条（节选）　本办法自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_beb67fa0e75a_34 := reached 20261201
theorem rule_beb67fa0e75a_34 (d : Nat) (h : check_beb67fa0e75a_34 d) (later : Nat) (le : d ≤ later) :
    check_beb67fa0e75a_34 later := reached_later h le
example : ¬ check_beb67fa0e75a_34 20261130 ∧ check_beb67fa0e75a_34 20261201 := by
  unfold check_beb67fa0e75a_34 reached
  decide

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第三十一条（节选）　本办法自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a412bed22c86_31 := reached 20171001
theorem rule_a412bed22c86_31 (d : Nat) (h : check_a412bed22c86_31 d) (later : Nat) (le : d ≤ later) :
    check_a412bed22c86_31 later := reached_later h le
example : ¬ check_a412bed22c86_31 20170930 ∧ check_a412bed22c86_31 20171001 := by
  unfold check_a412bed22c86_31 reached
  decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第四十三条（节选）　本办法自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_417957edae3a_43 := reached 20070501
theorem rule_417957edae3a_43 (d : Nat) (h : check_417957edae3a_43 d) (later : Nat) (le : d ≤ later) :
    check_417957edae3a_43 later := reached_later h le
example : ¬ check_417957edae3a_43 20070430 ∧ check_417957edae3a_43 20070501 := by
  unfold check_417957edae3a_43 reached
  decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6661b50fcd3a_55 (published day : Nat) := reached published day
theorem rule_6661b50fcd3a_55 (published d later : Nat) (h : check_6661b50fcd3a_55 published d) (le : d ≤ later) :
    check_6661b50fcd3a_55 published later := reached_later h le
example : ¬ check_6661b50fcd3a_55 20240229 20240228 := by
  unfold check_6661b50fcd3a_55 reached
  decide
example : check_6661b50fcd3a_55 20240229 20240229 ∧ check_6661b50fcd3a_55 20240229 20240301 := by
  unfold check_6661b50fcd3a_55 reached
  decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第九十三条（节选）　本办法自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf489207f45e_93 := reached 20100401
theorem rule_cf489207f45e_93 (d : Nat) (h : check_cf489207f45e_93 d) (later : Nat) (le : d ≤ later) :
    check_cf489207f45e_93 later := reached_later h le
example : ¬ check_cf489207f45e_93 20100331 ∧ check_cf489207f45e_93 20100401 := by
  unfold check_cf489207f45e_93 reached
  decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第三十条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a25dc7ad2b1_30 (published day : Nat) := reached published day
theorem rule_2a25dc7ad2b1_30 (published d later : Nat) (h : check_2a25dc7ad2b1_30 published d) (le : d ≤ later) :
    check_2a25dc7ad2b1_30 published later := reached_later h le
example : ¬ check_2a25dc7ad2b1_30 20240229 20240228 := by
  unfold check_2a25dc7ad2b1_30 reached
  decide
example : check_2a25dc7ad2b1_30 20240229 20240229 ∧ check_2a25dc7ad2b1_30 20240229 20240301 := by
  unfold check_2a25dc7ad2b1_30 reached
  decide

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二十六条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fad89b6f5e2_26 := reached 19990101
theorem rule_6fad89b6f5e2_26 (d : Nat) (h : check_6fad89b6f5e2_26 d) (later : Nat) (le : d ≤ later) :
    check_6fad89b6f5e2_26 later := reached_later h le
example : ¬ check_6fad89b6f5e2_26 19981231 ∧ check_6fad89b6f5e2_26 19990101 := by
  unfold check_6fad89b6f5e2_26 reached
  decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第六十一条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e90f7417c287_61 := reached 20091001
theorem rule_e90f7417c287_61 (d : Nat) (h : check_e90f7417c287_61 d) (later : Nat) (le : d ≤ later) :
    check_e90f7417c287_61 later := reached_later h le
example : ¬ check_e90f7417c287_61 20090930 ∧ check_e90f7417c287_61 20091001 := by
  unfold check_e90f7417c287_61 reached
  decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五十五条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35b941641280_55 := reached 20130301
theorem rule_35b941641280_55 (d : Nat) (h : check_35b941641280_55 d) (later : Nat) (le : d ≤ later) :
    check_35b941641280_55 later := reached_later h le
example : ¬ check_35b941641280_55 20130228 ∧ check_35b941641280_55 20130301 := by
  unfold check_35b941641280_55 reached
  decide

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十九条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00447b73b3b8_39 := reached 20150901
theorem rule_00447b73b3b8_39 (d : Nat) (h : check_00447b73b3b8_39 d) (later : Nat) (le : d ≤ later) :
    check_00447b73b3b8_39 later := reached_later h le
example : ¬ check_00447b73b3b8_39 20150831 ∧ check_00447b73b3b8_39 20150901 := by
  unfold check_00447b73b3b8_39 reached
  decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6af593f55ae3_31 (published day : Nat) := reached published day
theorem rule_6af593f55ae3_31 (published d later : Nat) (h : check_6af593f55ae3_31 published d) (le : d ≤ later) :
    check_6af593f55ae3_31 published later := reached_later h le
example : ¬ check_6af593f55ae3_31 20240229 20240228 := by
  unfold check_6af593f55ae3_31 reached
  decide
example : check_6af593f55ae3_31 20240229 20240229 ∧ check_6af593f55ae3_31 20240229 20240301 := by
  unfold check_6af593f55ae3_31 reached
  decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第四十三条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa89eb196cb2_43 := reached 20180901
theorem rule_aa89eb196cb2_43 (d : Nat) (h : check_aa89eb196cb2_43 d) (later : Nat) (le : d ≤ later) :
    check_aa89eb196cb2_43 later := reached_later h le
example : ¬ check_aa89eb196cb2_43 20180831 ∧ check_aa89eb196cb2_43 20180901 := by
  unfold check_aa89eb196cb2_43 reached
  decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十八条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_510bd08061f5_38 := reached 20020101
theorem rule_510bd08061f5_38 (d : Nat) (h : check_510bd08061f5_38 d) (later : Nat) (le : d ≤ later) :
    check_510bd08061f5_38 later := reached_later h le
example : ¬ check_510bd08061f5_38 20011231 ∧ check_510bd08061f5_38 20020101 := by
  unfold check_510bd08061f5_38 reached
  decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79b0a8d5c013_37 (published day : Nat) := reached published day
theorem rule_79b0a8d5c013_37 (published d later : Nat) (h : check_79b0a8d5c013_37 published d) (le : d ≤ later) :
    check_79b0a8d5c013_37 published later := reached_later h le
example : ¬ check_79b0a8d5c013_37 20240229 20240228 := by
  unfold check_79b0a8d5c013_37 reached
  decide
example : check_79b0a8d5c013_37 20240229 20240229 ∧ check_79b0a8d5c013_37 20240229 20240301 := by
  unfold check_79b0a8d5c013_37 reached
  decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第八十四条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_919056f00d1e_84 := reached 20151201
theorem rule_919056f00d1e_84 (d : Nat) (h : check_919056f00d1e_84 d) (later : Nat) (le : d ≤ later) :
    check_919056f00d1e_84 later := reached_later h le
example : ¬ check_919056f00d1e_84 20151130 ∧ check_919056f00d1e_84 20151201 := by
  unfold check_919056f00d1e_84 reached
  decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第四十七条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7d5f7ad694b_47 := reached 20140701
theorem rule_f7d5f7ad694b_47 (d : Nat) (h : check_f7d5f7ad694b_47 d) (later : Nat) (le : d ≤ later) :
    check_f7d5f7ad694b_47 later := reached_later h le
example : ¬ check_f7d5f7ad694b_47 20140630 ∧ check_f7d5f7ad694b_47 20140701 := by
  unfold check_f7d5f7ad694b_47 reached
  decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第四十三条（节选）　本条例自2026年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b606c4ec4455_43 := reached 20260601
theorem rule_b606c4ec4455_43 (d : Nat) (h : check_b606c4ec4455_43 d) (later : Nat) (le : d ≤ later) :
    check_b606c4ec4455_43 later := reached_later h le
example : ¬ check_b606c4ec4455_43 20260531 ∧ check_b606c4ec4455_43 20260601 := by
  unfold check_b606c4ec4455_43 reached
  decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十八条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d42be48565b9_38 := reached 20221001
theorem rule_d42be48565b9_38 (d : Nat) (h : check_d42be48565b9_38 d) (later : Nat) (le : d ≤ later) :
    check_d42be48565b9_38 later := reached_later h le
example : ¬ check_d42be48565b9_38 20220930 ∧ check_d42be48565b9_38 20221001 := by
  unfold check_d42be48565b9_38 reached
  decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第五十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7844bf58a150_52 (published day : Nat) := reached published day
theorem rule_7844bf58a150_52 (published d later : Nat) (h : check_7844bf58a150_52 published d) (le : d ≤ later) :
    check_7844bf58a150_52 published later := reached_later h le
example : ¬ check_7844bf58a150_52 20240229 20240228 := by
  unfold check_7844bf58a150_52 reached
  decide
example : check_7844bf58a150_52 20240229 20240229 ∧ check_7844bf58a150_52 20240229 20240301 := by
  unfold check_7844bf58a150_52 reached
  decide

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十九条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19385eb33238_49 := reached 19971001
theorem rule_19385eb33238_49 (d : Nat) (h : check_19385eb33238_49 d) (later : Nat) (le : d ≤ later) :
    check_19385eb33238_49 later := reached_later h le
example : ¬ check_19385eb33238_49 19970930 ∧ check_19385eb33238_49 19971001 := by
  unfold check_19385eb33238_49 reached
  decide

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bed2be018281_39 (published day : Nat) := reached published day
theorem rule_bed2be018281_39 (published d later : Nat) (h : check_bed2be018281_39 published d) (le : d ≤ later) :
    check_bed2be018281_39 published later := reached_later h le
example : ¬ check_bed2be018281_39 20240229 20240228 := by
  unfold check_bed2be018281_39 reached
  decide
example : check_bed2be018281_39 20240229 20240229 ∧ check_bed2be018281_39 20240229 20240301 := by
  unfold check_bed2be018281_39 reached
  decide

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第六十三条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d30df981da4e_63 := reached 20251001
theorem rule_d30df981da4e_63 (d : Nat) (h : check_d30df981da4e_63 d) (later : Nat) (le : d ≤ later) :
    check_d30df981da4e_63 later := reached_later h le
example : ¬ check_d30df981da4e_63 20250930 ∧ check_d30df981da4e_63 20251001 := by
  unfold check_d30df981da4e_63 reached
  decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第四十二条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab302f4a14e9_42 := reached 20120501
theorem rule_ab302f4a14e9_42 (d : Nat) (h : check_ab302f4a14e9_42 d) (later : Nat) (le : d ≤ later) :
    check_ab302f4a14e9_42 later := reached_later h le
example : ¬ check_ab302f4a14e9_42 20120430 ∧ check_ab302f4a14e9_42 20120501 := by
  unfold check_ab302f4a14e9_42 reached
  decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第五十三条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ef15016643f_53 := reached 20201001
theorem rule_5ef15016643f_53 (d : Nat) (h : check_5ef15016643f_53 d) (later : Nat) (le : d ≤ later) :
    check_5ef15016643f_53 later := reached_later h le
example : ¬ check_5ef15016643f_53 20200930 ∧ check_5ef15016643f_53 20201001 := by
  unfold check_5ef15016643f_53 reached
  decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第五十一条（节选）　本条例自1986年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_686679d1da66_51 := reached 19861001
theorem rule_686679d1da66_51 (d : Nat) (h : check_686679d1da66_51 d) (later : Nat) (le : d ≤ later) :
    check_686679d1da66_51 later := reached_later h le
example : ¬ check_686679d1da66_51 19860930 ∧ check_686679d1da66_51 19861001 := by
  unfold check_686679d1da66_51 reached
  decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第五十九条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_016e878c4211_59 := reached 20170401
theorem rule_016e878c4211_59 (d : Nat) (h : check_016e878c4211_59 d) (later : Nat) (le : d ≤ later) :
    check_016e878c4211_59 later := reached_later h le
example : ¬ check_016e878c4211_59 20170331 ∧ check_016e878c4211_59 20170401 := by
  unfold check_016e878c4211_59 reached
  decide

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef929c25537b_43 (published day : Nat) := reached published day
theorem rule_ef929c25537b_43 (published d later : Nat) (h : check_ef929c25537b_43 published d) (le : d ≤ later) :
    check_ef929c25537b_43 published later := reached_later h le
example : ¬ check_ef929c25537b_43 20240229 20240228 := by
  unfold check_ef929c25537b_43 reached
  decide
example : check_ef929c25537b_43 20240229 20240229 ∧ check_ef929c25537b_43 20240229 20240301 := by
  unfold check_ef929c25537b_43 reached
  decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第四十条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c31abd5f85ef_40 := reached 20100901
theorem rule_c31abd5f85ef_40 (d : Nat) (h : check_c31abd5f85ef_40 d) (later : Nat) (le : d ≤ later) :
    check_c31abd5f85ef_40 later := reached_later h le
example : ¬ check_c31abd5f85ef_40 20100831 ∧ check_c31abd5f85ef_40 20100901 := by
  unfold check_c31abd5f85ef_40 reached
  decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第五十条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91b31d7a41ce_50 := reached 20150901
theorem rule_91b31d7a41ce_50 (d : Nat) (h : check_91b31d7a41ce_50 d) (later : Nat) (le : d ≤ later) :
    check_91b31d7a41ce_50 later := reached_later h le
example : ¬ check_91b31d7a41ce_50 20150831 ∧ check_91b31d7a41ce_50 20150901 := by
  unfold check_91b31d7a41ce_50 reached
  decide

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第三十六条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f629c603d43_36 := reached 20050101
theorem rule_9f629c603d43_36 (d : Nat) (h : check_9f629c603d43_36 d) (later : Nat) (le : d ≤ later) :
    check_9f629c603d43_36 later := reached_later h le
example : ¬ check_9f629c603d43_36 20041231 ∧ check_9f629c603d43_36 20050101 := by
  unfold check_9f629c603d43_36 reached
  decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_090c60e210c8_65 := reached 20140301
theorem rule_090c60e210c8_65 (d : Nat) (h : check_090c60e210c8_65 d) (later : Nat) (le : d ≤ later) :
    check_090c60e210c8_65 later := reached_later h le
example : ¬ check_090c60e210c8_65 20140228 ∧ check_090c60e210c8_65 20140301 := by
  unfold check_090c60e210c8_65 reached
  decide

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第三十二条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdf66984b7a3_32 := reached 20151001
theorem rule_fdf66984b7a3_32 (d : Nat) (h : check_fdf66984b7a3_32 d) (later : Nat) (le : d ≤ later) :
    check_fdf66984b7a3_32 later := reached_later h le
example : ¬ check_fdf66984b7a3_32 20150930 ∧ check_fdf66984b7a3_32 20151001 := by
  unfold check_fdf66984b7a3_32 reached
  decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十六条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a85a2dc4d327_36 := reached 20081101
theorem rule_a85a2dc4d327_36 (d : Nat) (h : check_a85a2dc4d327_36 d) (later : Nat) (le : d ≤ later) :
    check_a85a2dc4d327_36 later := reached_later h le
example : ¬ check_a85a2dc4d327_36 20081031 ∧ check_a85a2dc4d327_36 20081101 := by
  unfold check_a85a2dc4d327_36 reached
  decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第四十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b768892dad70_44 := reached 20140101
theorem rule_b768892dad70_44 (d : Nat) (h : check_b768892dad70_44 d) (later : Nat) (le : d ≤ later) :
    check_b768892dad70_44 later := reached_later h le
example : ¬ check_b768892dad70_44 20131231 ∧ check_b768892dad70_44 20140101 := by
  unfold check_b768892dad70_44 reached
  decide

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a0e18412545_41 (published day : Nat) := reached published day
theorem rule_9a0e18412545_41 (published d later : Nat) (h : check_9a0e18412545_41 published d) (le : d ≤ later) :
    check_9a0e18412545_41 published later := reached_later h le
example : ¬ check_9a0e18412545_41 20240229 20240228 := by
  unfold check_9a0e18412545_41 reached
  decide
example : check_9a0e18412545_41 20240229 20240229 ∧ check_9a0e18412545_41 20240229 20240301 := by
  unfold check_9a0e18412545_41 reached
  decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第五十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b04da6b8ebff_51 := reached 20200101
theorem rule_b04da6b8ebff_51 (d : Nat) (h : check_b04da6b8ebff_51 d) (later : Nat) (le : d ≤ later) :
    check_b04da6b8ebff_51 later := reached_later h le
example : ¬ check_b04da6b8ebff_51 20191231 ∧ check_b04da6b8ebff_51 20200101 := by
  unfold check_b04da6b8ebff_51 reached
  decide

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8531d98ee642_15 (published day : Nat) := reached published day
theorem rule_8531d98ee642_15 (published d later : Nat) (h : check_8531d98ee642_15 published d) (le : d ≤ later) :
    check_8531d98ee642_15 published later := reached_later h le
example : ¬ check_8531d98ee642_15 20240229 20240228 := by
  unfold check_8531d98ee642_15 reached
  decide
example : check_8531d98ee642_15 20240229 20240229 ∧ check_8531d98ee642_15 20240229 20240301 := by
  unfold check_8531d98ee642_15 reached
  decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第五十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d08c8f9923f_50 := reached 20190101
theorem rule_6d08c8f9923f_50 (d : Nat) (h : check_6d08c8f9923f_50 d) (later : Nat) (le : d ≤ later) :
    check_6d08c8f9923f_50 later := reached_later h le
example : ¬ check_6d08c8f9923f_50 20181231 ∧ check_6d08c8f9923f_50 20190101 := by
  unfold check_6d08c8f9923f_50 reached
  decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第七十二条（节选）　本条例自2020年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9cd50e8c94a_72 := reached 20200315
theorem rule_e9cd50e8c94a_72 (d : Nat) (h : check_e9cd50e8c94a_72 d) (later : Nat) (le : d ≤ later) :
    check_e9cd50e8c94a_72 later := reached_later h le
example : ¬ check_e9cd50e8c94a_72 20200314 ∧ check_e9cd50e8c94a_72 20200315 := by
  unfold check_e9cd50e8c94a_72 reached
  decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第二十二条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_218f4dce1bfa_22 := reached 20051101
theorem rule_218f4dce1bfa_22 (d : Nat) (h : check_218f4dce1bfa_22 d) (later : Nat) (le : d ≤ later) :
    check_218f4dce1bfa_22 later := reached_later h le
example : ¬ check_218f4dce1bfa_22 20051031 ∧ check_218f4dce1bfa_22 20051101 := by
  unfold check_218f4dce1bfa_22 reached
  decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第五十三条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd30c5ab4628_53 := reached 20051201
theorem rule_cd30c5ab4628_53 (d : Nat) (h : check_cd30c5ab4628_53 d) (later : Nat) (le : d ≤ later) :
    check_cd30c5ab4628_53 later := reached_later h le
example : ¬ check_cd30c5ab4628_53 20051130 ∧ check_cd30c5ab4628_53 20051201 := by
  unfold check_cd30c5ab4628_53 reached
  decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第三十七条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9211ee88d043_37 := reached 20040301
theorem rule_9211ee88d043_37 (d : Nat) (h : check_9211ee88d043_37 d) (later : Nat) (le : d ≤ later) :
    check_9211ee88d043_37 later := reached_later h le
example : ¬ check_9211ee88d043_37 20040229 ∧ check_9211ee88d043_37 20040301 := by
  unfold check_9211ee88d043_37 reached
  decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百二十五条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98bb4f2a7df6_125 := reached 20210801
theorem rule_98bb4f2a7df6_125 (d : Nat) (h : check_98bb4f2a7df6_125 d) (later : Nat) (le : d ≤ later) :
    check_98bb4f2a7df6_125 later := reached_later h le
example : ¬ check_98bb4f2a7df6_125 20210731 ∧ check_98bb4f2a7df6_125 20210801 := by
  unfold check_98bb4f2a7df6_125 reached
  decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第八十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8d0998cc9fc_86 := reached 20210101
theorem rule_e8d0998cc9fc_86 (d : Nat) (h : check_e8d0998cc9fc_86 d) (later : Nat) (le : d ≤ later) :
    check_e8d0998cc9fc_86 later := reached_later h le
example : ¬ check_e8d0998cc9fc_86 20201231 ∧ check_e8d0998cc9fc_86 20210101 := by
  unfold check_e8d0998cc9fc_86 reached
  decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第四十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b95ea75c776f_42 := reached 20161001
theorem rule_b95ea75c776f_42 (d : Nat) (h : check_b95ea75c776f_42 d) (later : Nat) (le : d ≤ later) :
    check_b95ea75c776f_42 later := reached_later h le
example : ¬ check_b95ea75c776f_42 20160930 ∧ check_b95ea75c776f_42 20161001 := by
  unfold check_b95ea75c776f_42 reached
  decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十七条（节选）　本条例自2025年11月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d70b7ebaa6e2_47 := reached 20251101
theorem rule_d70b7ebaa6e2_47 (d : Nat) (h : check_d70b7ebaa6e2_47 d) (later : Nat) (le : d ≤ later) :
    check_d70b7ebaa6e2_47 later := reached_later h le
example : ¬ check_d70b7ebaa6e2_47 20251031 ∧ check_d70b7ebaa6e2_47 20251101 := by
  unfold check_d70b7ebaa6e2_47 reached
  decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_958672ca2485_31 (published day : Nat) := reached published day
theorem rule_958672ca2485_31 (published d later : Nat) (h : check_958672ca2485_31 published d) (le : d ≤ later) :
    check_958672ca2485_31 published later := reached_later h le
example : ¬ check_958672ca2485_31 20240229 20240228 := by
  unfold check_958672ca2485_31 reached
  decide
example : check_958672ca2485_31 20240229 20240229 ∧ check_958672ca2485_31 20240229 20240301 := by
  unfold check_958672ca2485_31 reached
  decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14d6367da2ce_57 (published day : Nat) := reached published day
theorem rule_14d6367da2ce_57 (published d later : Nat) (h : check_14d6367da2ce_57 published d) (le : d ≤ later) :
    check_14d6367da2ce_57 published later := reached_later h le
example : ¬ check_14d6367da2ce_57 20240229 20240228 := by
  unfold check_14d6367da2ce_57 reached
  decide
example : check_14d6367da2ce_57 20240229 20240229 ∧ check_14d6367da2ce_57 20240229 20240301 := by
  unfold check_14d6367da2ce_57 reached
  decide

end LocalLaw.Supplement
