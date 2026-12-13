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

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f41fe4b5c920_14 (published day : Nat) := reached published day
theorem rule_f41fe4b5c920_14 (published d later : Nat) (h : check_f41fe4b5c920_14 published d) (le : d ≤ later) :
    check_f41fe4b5c920_14 published later := reached_later h le
example : ¬ check_f41fe4b5c920_14 20240229 20240228 := by
  unfold check_f41fe4b5c920_14 reached
  decide
example : check_f41fe4b5c920_14 20240229 20240229 ∧ check_f41fe4b5c920_14 20240229 20240301 := by
  unfold check_f41fe4b5c920_14 reached
  decide

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第二十五条（节选）　本规则自2021年6月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03b132b1d4ce_25 := reached 20210610
theorem rule_03b132b1d4ce_25 (d : Nat) (h : check_03b132b1d4ce_25 d) (later : Nat) (le : d ≤ later) :
    check_03b132b1d4ce_25 later := reached_later h le
example : ¬ check_03b132b1d4ce_25 20210609 ∧ check_03b132b1d4ce_25 20210610 := by
  unfold check_03b132b1d4ce_25 reached
  decide

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十九条（节选）　本办法自2021年6月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c0ccca11d67_19 := reached 20210610
theorem rule_6c0ccca11d67_19 (d : Nat) (h : check_6c0ccca11d67_19 d) (later : Nat) (le : d ≤ later) :
    check_6c0ccca11d67_19 later := reached_later h le
example : ¬ check_6c0ccca11d67_19 20210609 ∧ check_6c0ccca11d67_19 20210610 := by
  unfold check_6c0ccca11d67_19 reached
  decide

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第十四条（节选）　本规定自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_217877640919_14 := reached 19980301
theorem rule_217877640919_14 (d : Nat) (h : check_217877640919_14 d) (later : Nat) (le : d ≤ later) :
    check_217877640919_14 later := reached_later h le
example : ¬ check_217877640919_14 19980228 ∧ check_217877640919_14 19980301 := by
  unfold check_217877640919_14 reached
  decide

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第十三条（节选）　本规定自2015年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb2b2b2597cb_13 := reached 20150201
theorem rule_cb2b2b2597cb_13 (d : Nat) (h : check_cb2b2b2597cb_13 d) (later : Nat) (le : d ≤ later) :
    check_cb2b2b2597cb_13 later := reached_later h le
example : ¬ check_cb2b2b2597cb_13 20150131 ∧ check_cb2b2b2597cb_13 20150201 := by
  unfold check_cb2b2b2597cb_13 reached
  decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第四十五条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9526c430861e_45 := reached 20191101
theorem rule_9526c430861e_45 (d : Nat) (h : check_9526c430861e_45 d) (later : Nat) (le : d ≤ later) :
    check_9526c430861e_45 later := reached_later h le
example : ¬ check_9526c430861e_45 20191031 ∧ check_9526c430861e_45 20191101 := by
  unfold check_9526c430861e_45 reached
  decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fb05441b184_66 (published day : Nat) := reached published day
theorem rule_4fb05441b184_66 (published d later : Nat) (h : check_4fb05441b184_66 published d) (le : d ≤ later) :
    check_4fb05441b184_66 published later := reached_later h le
example : ¬ check_4fb05441b184_66 20240229 20240228 := by
  unfold check_4fb05441b184_66 reached
  decide
example : check_4fb05441b184_66 20240229 20240229 ∧ check_4fb05441b184_66 20240229 20240301 := by
  unfold check_4fb05441b184_66 reached
  decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第四十一条（节选）　本规定自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55f0e797b17b_41 := reached 20160501
theorem rule_55f0e797b17b_41 (d : Nat) (h : check_55f0e797b17b_41 d) (later : Nat) (le : d ≤ later) :
    check_55f0e797b17b_41 later := reached_later h le
example : ¬ check_55f0e797b17b_41 20160430 ∧ check_55f0e797b17b_41 20160501 := by
  unfold check_55f0e797b17b_41 reached
  decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第三十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34e5a026d9a4_34 := reached 20220901
theorem rule_34e5a026d9a4_34 (d : Nat) (h : check_34e5a026d9a4_34 d) (later : Nat) (le : d ≤ later) :
    check_34e5a026d9a4_34 later := reached_later h le
example : ¬ check_34e5a026d9a4_34 20220831 ∧ check_34e5a026d9a4_34 20220901 := by
  unfold check_34e5a026d9a4_34 reached
  decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第五十五条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c38efe96492_55 := reached 20130501
theorem rule_4c38efe96492_55 (d : Nat) (h : check_4c38efe96492_55 d) (later : Nat) (le : d ≤ later) :
    check_4c38efe96492_55 later := reached_later h le
example : ¬ check_4c38efe96492_55 20130430 ∧ check_4c38efe96492_55 20130501 := by
  unfold check_4c38efe96492_55 reached
  decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第五十七条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59caad0b5898_57 := reached 20080101
theorem rule_59caad0b5898_57 (d : Nat) (h : check_59caad0b5898_57 d) (later : Nat) (le : d ≤ later) :
    check_59caad0b5898_57 later := reached_later h le
example : ¬ check_59caad0b5898_57 20071231 ∧ check_59caad0b5898_57 20080101 := by
  unfold check_59caad0b5898_57 reached
  decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c566d4a0ec6d_48 (published day : Nat) := reached published day
theorem rule_c566d4a0ec6d_48 (published d later : Nat) (h : check_c566d4a0ec6d_48 published d) (le : d ≤ later) :
    check_c566d4a0ec6d_48 published later := reached_later h le
example : ¬ check_c566d4a0ec6d_48 20240229 20240228 := by
  unfold check_c566d4a0ec6d_48 reached
  decide
example : check_c566d4a0ec6d_48 20240229 20240229 ∧ check_c566d4a0ec6d_48 20240229 20240301 := by
  unfold check_c566d4a0ec6d_48 reached
  decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第三十七条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50a753d7c8bd_37 := reached 20060301
theorem rule_50a753d7c8bd_37 (d : Nat) (h : check_50a753d7c8bd_37 d) (later : Nat) (le : d ≤ later) :
    check_50a753d7c8bd_37 later := reached_later h le
example : ¬ check_50a753d7c8bd_37 20060228 ∧ check_50a753d7c8bd_37 20060301 := by
  unfold check_50a753d7c8bd_37 reached
  decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十九条（节选）　本条例自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5316fb27c78_59 := reached 20130901
theorem rule_b5316fb27c78_59 (d : Nat) (h : check_b5316fb27c78_59 d) (later : Nat) (le : d ≤ later) :
    check_b5316fb27c78_59 later := reached_later h le
example : ¬ check_b5316fb27c78_59 20130831 ∧ check_b5316fb27c78_59 20130901 := by
  unfold check_b5316fb27c78_59 reached
  decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第三十三条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc659efdb77f_33 := reached 20110601
theorem rule_bc659efdb77f_33 (d : Nat) (h : check_bc659efdb77f_33 d) (later : Nat) (le : d ≤ later) :
    check_bc659efdb77f_33 later := reached_later h le
example : ¬ check_bc659efdb77f_33 20110531 ∧ check_bc659efdb77f_33 20110601 := by
  unfold check_bc659efdb77f_33 reached
  decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第三十五条（节选）　本条例自2024年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac4ce39fa7fc_35 := reached 20240201
theorem rule_ac4ce39fa7fc_35 (d : Nat) (h : check_ac4ce39fa7fc_35 d) (later : Nat) (le : d ≤ later) :
    check_ac4ce39fa7fc_35 later := reached_later h le
example : ¬ check_ac4ce39fa7fc_35 20240131 ∧ check_ac4ce39fa7fc_35 20240201 := by
  unfold check_ac4ce39fa7fc_35 reached
  decide

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十八条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2be91c522d3_28 := reached 20020101
theorem rule_e2be91c522d3_28 (d : Nat) (h : check_e2be91c522d3_28 d) (later : Nat) (le : d ≤ later) :
    check_e2be91c522d3_28 later := reached_later h le
example : ¬ check_e2be91c522d3_28 20011231 ∧ check_e2be91c522d3_28 20020101 := by
  unfold check_e2be91c522d3_28 reached
  decide

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第二十四条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8486c41c8afe_24 := reached 20031101
theorem rule_8486c41c8afe_24 (d : Nat) (h : check_8486c41c8afe_24 d) (later : Nat) (le : d ≤ later) :
    check_8486c41c8afe_24 later := reached_later h le
example : ¬ check_8486c41c8afe_24 20031031 ∧ check_8486c41c8afe_24 20031101 := by
  unfold check_8486c41c8afe_24 reached
  decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二十七条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5263dfcf94ea_27 := reached 20021201
theorem rule_5263dfcf94ea_27 (d : Nat) (h : check_5263dfcf94ea_27 d) (later : Nat) (le : d ≤ later) :
    check_5263dfcf94ea_27 later := reached_later h le
example : ¬ check_5263dfcf94ea_27 20021130 ∧ check_5263dfcf94ea_27 20021201 := by
  unfold check_5263dfcf94ea_27 reached
  decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第四十三条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcff33f0bec0_43 := reached 20110601
theorem rule_fcff33f0bec0_43 (d : Nat) (h : check_fcff33f0bec0_43 d) (later : Nat) (le : d ≤ later) :
    check_fcff33f0bec0_43 later := reached_later h le
example : ¬ check_fcff33f0bec0_43 20110531 ∧ check_fcff33f0bec0_43 20110601 := by
  unfold check_fcff33f0bec0_43 reached
  decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第三十一条（节选）　本条例自2013年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8a3b682fcd5_31 := reached 20130201
theorem rule_b8a3b682fcd5_31 (d : Nat) (h : check_b8a3b682fcd5_31 d) (later : Nat) (le : d ≤ later) :
    check_b8a3b682fcd5_31 later := reached_later h le
example : ¬ check_b8a3b682fcd5_31 20130131 ∧ check_b8a3b682fcd5_31 20130201 := by
  unfold check_b8a3b682fcd5_31 reached
  decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十八条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55bb1cc815a9_68 := reached 20050701
theorem rule_55bb1cc815a9_68 (d : Nat) (h : check_55bb1cc815a9_68 d) (later : Nat) (le : d ≤ later) :
    check_55bb1cc815a9_68 later := reached_later h le
example : ¬ check_55bb1cc815a9_68 20050630 ∧ check_55bb1cc815a9_68 20050701 := by
  unfold check_55bb1cc815a9_68 reached
  decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb0aee8de5a2_36 := reached 20190101
theorem rule_bb0aee8de5a2_36 (d : Nat) (h : check_bb0aee8de5a2_36 d) (later : Nat) (le : d ≤ later) :
    check_bb0aee8de5a2_36 later := reached_later h le
example : ¬ check_bb0aee8de5a2_36 20181231 ∧ check_bb0aee8de5a2_36 20190101 := by
  unfold check_bb0aee8de5a2_36 reached
  decide

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十八条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d381e2ed950a_28 := reached 20061201
theorem rule_d381e2ed950a_28 (d : Nat) (h : check_d381e2ed950a_28 d) (later : Nat) (le : d ≤ later) :
    check_d381e2ed950a_28 later := reached_later h le
example : ¬ check_d381e2ed950a_28 20061130 ∧ check_d381e2ed950a_28 20061201 := by
  unfold check_d381e2ed950a_28 reached
  decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六十八条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a700e25ed78_68 := reached 20110601
theorem rule_5a700e25ed78_68 (d : Nat) (h : check_5a700e25ed78_68 d) (later : Nat) (le : d ≤ later) :
    check_5a700e25ed78_68 later := reached_later h le
example : ¬ check_5a700e25ed78_68 20110531 ∧ check_5a700e25ed78_68 20110601 := by
  unfold check_5a700e25ed78_68 reached
  decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十六条（节选）　本条例自2024年11月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c8ff840c3c6_36 := reached 20241120
theorem rule_5c8ff840c3c6_36 (d : Nat) (h : check_5c8ff840c3c6_36 d) (later : Nat) (le : d ≤ later) :
    check_5c8ff840c3c6_36 later := reached_later h le
example : ¬ check_5c8ff840c3c6_36 20241119 ∧ check_5c8ff840c3c6_36 20241120 := by
  unfold check_5c8ff840c3c6_36 reached
  decide

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第二十七条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3be8499e9693_27 := reached 20120901
theorem rule_3be8499e9693_27 (d : Nat) (h : check_3be8499e9693_27 d) (later : Nat) (le : d ≤ later) :
    check_3be8499e9693_27 later := reached_later h le
example : ¬ check_3be8499e9693_27 20120831 ∧ check_3be8499e9693_27 20120901 := by
  unfold check_3be8499e9693_27 reached
  decide

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第三十五条（节选）　本条例自2011年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4dbf274a3075_35 := reached 20111001
theorem rule_4dbf274a3075_35 (d : Nat) (h : check_4dbf274a3075_35 d) (later : Nat) (le : d ≤ later) :
    check_4dbf274a3075_35 later := reached_later h le
example : ¬ check_4dbf274a3075_35 20110930 ∧ check_4dbf274a3075_35 20111001 := by
  unfold check_4dbf274a3075_35 reached
  decide

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十六条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5b16929f94c_26 := reached 20220701
theorem rule_e5b16929f94c_26 (d : Nat) (h : check_e5b16929f94c_26 d) (later : Nat) (le : d ≤ later) :
    check_e5b16929f94c_26 later := reached_later h le
example : ¬ check_e5b16929f94c_26 20220630 ∧ check_e5b16929f94c_26 20220701 := by
  unfold check_e5b16929f94c_26 reached
  decide

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第二十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffcc97c95ed1_21 := reached 20210101
theorem rule_ffcc97c95ed1_21 (d : Nat) (h : check_ffcc97c95ed1_21 d) (later : Nat) (le : d ≤ later) :
    check_ffcc97c95ed1_21 later := reached_later h le
example : ¬ check_ffcc97c95ed1_21 20201231 ∧ check_ffcc97c95ed1_21 20210101 := by
  unfold check_ffcc97c95ed1_21 reached
  decide

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第二十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3838dfe8653_23 := reached 20210101
theorem rule_b3838dfe8653_23 (d : Nat) (h : check_b3838dfe8653_23 d) (later : Nat) (le : d ≤ later) :
    check_b3838dfe8653_23 later := reached_later h le
example : ¬ check_b3838dfe8653_23 20201231 ∧ check_b3838dfe8653_23 20210101 := by
  unfold check_b3838dfe8653_23 reached
  decide

end LocalLaw.Supplement
