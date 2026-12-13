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

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee55bc2ed5d7_30 (published day : Nat) := reached published day
theorem rule_ee55bc2ed5d7_30 (published d later : Nat) (h : check_ee55bc2ed5d7_30 published d) (le : d ≤ later) :
    check_ee55bc2ed5d7_30 published later := reached_later h le
example : ¬ check_ee55bc2ed5d7_30 20240229 20240228 := by
  unfold check_ee55bc2ed5d7_30 reached
  decide
example : check_ee55bc2ed5d7_30 20240229 20240229 ∧ check_ee55bc2ed5d7_30 20240229 20240301 := by
  unfold check_ee55bc2ed5d7_30 reached
  decide

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64dc60b689b6_28 (published day : Nat) := reached published day
theorem rule_64dc60b689b6_28 (published d later : Nat) (h : check_64dc60b689b6_28 published d) (le : d ≤ later) :
    check_64dc60b689b6_28 published later := reached_later h le
example : ¬ check_64dc60b689b6_28 20240229 20240228 := by
  unfold check_64dc60b689b6_28 reached
  decide
example : check_64dc60b689b6_28 20240229 20240229 ∧ check_64dc60b689b6_28 20240229 20240301 := by
  unfold check_64dc60b689b6_28 reached
  decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5f90def05f0_57 (published day : Nat) := reached published day
theorem rule_f5f90def05f0_57 (published d later : Nat) (h : check_f5f90def05f0_57 published d) (le : d ≤ later) :
    check_f5f90def05f0_57 published later := reached_later h le
example : ¬ check_f5f90def05f0_57 20240229 20240228 := by
  unfold check_f5f90def05f0_57 reached
  decide
example : check_f5f90def05f0_57 20240229 20240229 ∧ check_f5f90def05f0_57 20240229 20240301 := by
  unfold check_f5f90def05f0_57 reached
  decide

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三十七条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_905357760079_37 := reached 19960101
theorem rule_905357760079_37 (d : Nat) (h : check_905357760079_37 d) (later : Nat) (le : d ≤ later) :
    check_905357760079_37 later := reached_later h le
example : ¬ check_905357760079_37 19951231 ∧ check_905357760079_37 19960101 := by
  unfold check_905357760079_37 reached
  decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第三十一条（节选）　本条例自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47b0e6591889_31 := reached 20060801
theorem rule_47b0e6591889_31 (d : Nat) (h : check_47b0e6591889_31 d) (later : Nat) (le : d ≤ later) :
    check_47b0e6591889_31 later := reached_later h le
example : ¬ check_47b0e6591889_31 20060731 ∧ check_47b0e6591889_31 20060801 := by
  unfold check_47b0e6591889_31 reached
  decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第七十三条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8504fb5c92d5_73 := reached 20131001
theorem rule_8504fb5c92d5_73 (d : Nat) (h : check_8504fb5c92d5_73 d) (later : Nat) (le : d ≤ later) :
    check_8504fb5c92d5_73 later := reached_later h le
example : ¬ check_8504fb5c92d5_73 20130930 ∧ check_8504fb5c92d5_73 20131001 := by
  unfold check_8504fb5c92d5_73 reached
  decide

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十七条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23b58d4111ba_27 := reached 19980101
theorem rule_23b58d4111ba_27 (d : Nat) (h : check_23b58d4111ba_27 d) (later : Nat) (le : d ≤ later) :
    check_23b58d4111ba_27 later := reached_later h le
example : ¬ check_23b58d4111ba_27 19971231 ∧ check_23b58d4111ba_27 19980101 := by
  unfold check_23b58d4111ba_27 reached
  decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e18200e5f990_69 (published day : Nat) := reached published day
theorem rule_e18200e5f990_69 (published d later : Nat) (h : check_e18200e5f990_69 published d) (le : d ≤ later) :
    check_e18200e5f990_69 published later := reached_later h le
example : ¬ check_e18200e5f990_69 20240229 20240228 := by
  unfold check_e18200e5f990_69 reached
  decide
example : check_e18200e5f990_69 20240229 20240229 ∧ check_e18200e5f990_69 20240229 20240301 := by
  unfold check_e18200e5f990_69 reached
  decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第六十四条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e87e7ba3a0c_64 := reached 20200901
theorem rule_2e87e7ba3a0c_64 (d : Nat) (h : check_2e87e7ba3a0c_64 d) (later : Nat) (le : d ≤ later) :
    check_2e87e7ba3a0c_64 later := reached_later h le
example : ¬ check_2e87e7ba3a0c_64 20200831 ∧ check_2e87e7ba3a0c_64 20200901 := by
  unfold check_2e87e7ba3a0c_64 reached
  decide

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第二十四条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3481f729050_24 := reached 20160701
theorem rule_c3481f729050_24 (d : Nat) (h : check_c3481f729050_24 d) (later : Nat) (le : d ≤ later) :
    check_c3481f729050_24 later := reached_later h le
example : ¬ check_c3481f729050_24 20160630 ∧ check_c3481f729050_24 20160701 := by
  unfold check_c3481f729050_24 reached
  decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c7313950453_38 (published day : Nat) := reached published day
theorem rule_0c7313950453_38 (published d later : Nat) (h : check_0c7313950453_38 published d) (le : d ≤ later) :
    check_0c7313950453_38 published later := reached_later h le
example : ¬ check_0c7313950453_38 20240229 20240228 := by
  unfold check_0c7313950453_38 reached
  decide
example : check_0c7313950453_38 20240229 20240229 ∧ check_0c7313950453_38 20240229 20240301 := by
  unfold check_0c7313950453_38 reached
  decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第五十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b4bde82e44b_51 := reached 20100101
theorem rule_2b4bde82e44b_51 (d : Nat) (h : check_2b4bde82e44b_51 d) (later : Nat) (le : d ≤ later) :
    check_2b4bde82e44b_51 later := reached_later h le
example : ¬ check_2b4bde82e44b_51 20091231 ∧ check_2b4bde82e44b_51 20100101 := by
  unfold check_2b4bde82e44b_51 reached
  decide

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第三十四条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0939d49d0a2d_34 := reached 20140501
theorem rule_0939d49d0a2d_34 (d : Nat) (h : check_0939d49d0a2d_34 d) (later : Nat) (le : d ≤ later) :
    check_0939d49d0a2d_34 later := reached_later h le
example : ¬ check_0939d49d0a2d_34 20140430 ∧ check_0939d49d0a2d_34 20140501 := by
  unfold check_0939d49d0a2d_34 reached
  decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十七条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ecadfda04d0_67 := reached 20121201
theorem rule_0ecadfda04d0_67 (d : Nat) (h : check_0ecadfda04d0_67 d) (later : Nat) (le : d ≤ later) :
    check_0ecadfda04d0_67 later := reached_later h le
example : ¬ check_0ecadfda04d0_67 20121130 ∧ check_0ecadfda04d0_67 20121201 := by
  unfold check_0ecadfda04d0_67 reached
  decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十六条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb81c31c59b4_56 := reached 20061201
theorem rule_eb81c31c59b4_56 (d : Nat) (h : check_eb81c31c59b4_56 d) (later : Nat) (le : d ≤ later) :
    check_eb81c31c59b4_56 later := reached_later h le
example : ¬ check_eb81c31c59b4_56 20061130 ∧ check_eb81c31c59b4_56 20061201 := by
  unfold check_eb81c31c59b4_56 reached
  decide

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_043e2d3e4340_21 (published day : Nat) := reached published day
theorem rule_043e2d3e4340_21 (published d later : Nat) (h : check_043e2d3e4340_21 published d) (le : d ≤ later) :
    check_043e2d3e4340_21 published later := reached_later h le
example : ¬ check_043e2d3e4340_21 20240229 20240228 := by
  unfold check_043e2d3e4340_21 reached
  decide
example : check_043e2d3e4340_21 20240229 20240229 ∧ check_043e2d3e4340_21 20240229 20240301 := by
  unfold check_043e2d3e4340_21 reached
  decide

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
原文节选
第二十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a8e3840936e_24 := reached 20150101
theorem rule_1a8e3840936e_24 (d : Nat) (h : check_1a8e3840936e_24 d) (later : Nat) (le : d ≤ later) :
    check_1a8e3840936e_24 later := reached_later h le
example : ¬ check_1a8e3840936e_24 20141231 ∧ check_1a8e3840936e_24 20150101 := by
  unfold check_1a8e3840936e_24 reached
  decide

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2db5647f2741_27 (published day : Nat) := reached published day
theorem rule_2db5647f2741_27 (published d later : Nat) (h : check_2db5647f2741_27 published d) (le : d ≤ later) :
    check_2db5647f2741_27 published later := reached_later h le
example : ¬ check_2db5647f2741_27 20240229 20240228 := by
  unfold check_2db5647f2741_27 reached
  decide
example : check_2db5647f2741_27 20240229 20240229 ∧ check_2db5647f2741_27 20240229 20240301 := by
  unfold check_2db5647f2741_27 reached
  decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第四十条（节选）　本条例自2005年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc61d3ffe012_40 := reached 20050401
theorem rule_bc61d3ffe012_40 (d : Nat) (h : check_bc61d3ffe012_40 d) (later : Nat) (le : d ≤ later) :
    check_bc61d3ffe012_40 later := reached_later h le
example : ¬ check_bc61d3ffe012_40 20050331 ∧ check_bc61d3ffe012_40 20050401 := by
  unfold check_bc61d3ffe012_40 reached
  decide

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第十七条（节选）　本规定自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6625d9a90b9b_17 := reached 20041001
theorem rule_6625d9a90b9b_17 (d : Nat) (h : check_6625d9a90b9b_17 d) (later : Nat) (le : d ≤ later) :
    check_6625d9a90b9b_17 later := reached_later h le
example : ¬ check_6625d9a90b9b_17 20040930 ∧ check_6625d9a90b9b_17 20041001 := by
  unfold check_6625d9a90b9b_17 reached
  decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第九十一条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb7a7c354e0f_91 := reached 20090101
theorem rule_eb7a7c354e0f_91 (d : Nat) (h : check_eb7a7c354e0f_91 d) (later : Nat) (le : d ≤ later) :
    check_eb7a7c354e0f_91 later := reached_later h le
example : ¬ check_eb7a7c354e0f_91 20081231 ∧ check_eb7a7c354e0f_91 20090101 := by
  unfold check_eb7a7c354e0f_91 reached
  decide

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f03ad9ae78d_23 (published day : Nat) := reached published day
theorem rule_5f03ad9ae78d_23 (published d later : Nat) (h : check_5f03ad9ae78d_23 published d) (le : d ≤ later) :
    check_5f03ad9ae78d_23 published later := reached_later h le
example : ¬ check_5f03ad9ae78d_23 20240229 20240228 := by
  unfold check_5f03ad9ae78d_23 reached
  decide
example : check_5f03ad9ae78d_23 20240229 20240229 ∧ check_5f03ad9ae78d_23 20240229 20240301 := by
  unfold check_5f03ad9ae78d_23 reached
  decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第五十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86bf61c1e355_53 := reached 20100101
theorem rule_86bf61c1e355_53 (d : Nat) (h : check_86bf61c1e355_53 d) (later : Nat) (le : d ≤ later) :
    check_86bf61c1e355_53 later := reached_later h le
example : ¬ check_86bf61c1e355_53 20091231 ∧ check_86bf61c1e355_53 20100101 := by
  unfold check_86bf61c1e355_53 reached
  decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第三十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd1d8ebdf679_30 := reached 20160701
theorem rule_dd1d8ebdf679_30 (d : Nat) (h : check_dd1d8ebdf679_30 d) (later : Nat) (le : d ≤ later) :
    check_dd1d8ebdf679_30 later := reached_later h le
example : ¬ check_dd1d8ebdf679_30 20160630 ∧ check_dd1d8ebdf679_30 20160701 := by
  unfold check_dd1d8ebdf679_30 reached
  decide

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第十七条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d67817f844a9_17 := reached 20090701
theorem rule_d67817f844a9_17 (d : Nat) (h : check_d67817f844a9_17 d) (later : Nat) (le : d ≤ later) :
    check_d67817f844a9_17 later := reached_later h le
example : ¬ check_d67817f844a9_17 20090630 ∧ check_d67817f844a9_17 20090701 := by
  unfold check_d67817f844a9_17 reached
  decide

end LocalLaw.Supplement
