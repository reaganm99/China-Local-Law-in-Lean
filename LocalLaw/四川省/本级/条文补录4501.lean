import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十三条（节选）　县级以上地方各级人民政府自然资源主管部门会同有关部门制定国土空间专项规划编制目录清单，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_151546df6503_13 : Rule := ⟨"县级以上地方各级人民政府自然资源主管部门会同有关部门制定国土空间专项规划编制目录清单，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_151546df6503_13 (e : Evidence) : review check_151546df6503_13 e = .met ↔ inOrder check_151546df6503_13 e :=
  ordered_iff check_151546df6503_13 e
example : tests check_151546df6503_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十七条（节选）　民族自治州、自治县人民代表大会，可根据本实施办法，结合本地实际，制定变通办法，报省人大常委会批准后施行。
报批后单项程序核对
-/
def check_76e25cb8a3bc_47 : Rule := ⟨"民族自治州、自治县人民代表大会，可根据本实施办法，结合本地实际，制定变通办法，", "报", "省人大常委会", .approval, .commence, none⟩
theorem rule_76e25cb8a3bc_47 (e : Evidence) : review check_76e25cb8a3bc_47 e = .met ↔ inOrder check_76e25cb8a3bc_47 e :=
  ordered_iff check_76e25cb8a3bc_47 e
example : tests check_76e25cb8a3bc_47 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十三条（节选）　跨市、州的水量分配方案和旱情紧急情况下的水量调度预案，由省水行政主管部门商有关市、州人民政府制订，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_86573cdf3649_23 : Rule := ⟨"跨市、州的水量分配方案和旱情紧急情况下的水量调度预案，由省水行政主管部门商有关市、州人民政府制订，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_86573cdf3649_23 (e : Evidence) : review check_86573cdf3649_23 e = .met ↔ inOrder check_86573cdf3649_23 e :=
  ordered_iff check_86573cdf3649_23 e
example : tests check_86573cdf3649_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第八条（节选）　县级以上渔业行政主管部门应根据发展需要和水域规划编制养殖发展规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_9fa4ccb2e777_8 : Rule := ⟨"县级以上渔业行政主管部门应根据发展需要和水域规划编制养殖发展规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_9fa4ccb2e777_8 (e : Evidence) : review check_9fa4ccb2e777_8 e = .met ↔ inOrder check_9fa4ccb2e777_8 e :=
  ordered_iff check_9fa4ccb2e777_8 e
example : tests check_9fa4ccb2e777_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十条（节选）　县级以上地方人民政府住房城乡建设主管部门对既有建筑的建设年代、围护结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析，组织编制既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_085d916a94dc_20 : Rule := ⟨"县级以上地方人民政府住房城乡建设主管部门对既有建筑的建设年代、围护结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析，组织编制既有建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_085d916a94dc_20 (e : Evidence) : review check_085d916a94dc_20 e = .met ↔ inOrder check_085d916a94dc_20 e :=
  ordered_iff check_085d916a94dc_20 e
example : tests check_085d916a94dc_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十二条（节选）　防洪保护区、洪泛区、蓄滞洪区的范围由省水行政主管部门商有关市（州）人民政府划定，报省人民政府批准后予以公告。
报批后单项程序核对
-/
def check_45377f78dd0a_12 : Rule := ⟨"防洪保护区、洪泛区、蓄滞洪区的范围由省水行政主管部门商有关市（州）人民政府划定，", "报", "省人民政府", .approval, .announce, none⟩
theorem rule_45377f78dd0a_12 (e : Evidence) : review check_45377f78dd0a_12 e = .met ↔ inOrder check_45377f78dd0a_12 e :=
  ordered_iff check_45377f78dd0a_12 e
example : tests check_45377f78dd0a_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十五条（节选）　地方定价目录由省物价部门按照中央定价目录规定的定价权限和具体适用范围制定，经省人民政府审核同意，报国务院价格主管部门审定后公布。
报批后单项程序核对
-/
def check_b18bf3acba7a_15 : Rule := ⟨"地方定价目录由省物价部门按照中央定价目录规定的定价权限和具体适用范围制定，经省人民政府审核同意，", "报", "国务院价格主管部门", .decision, .publish, none⟩
theorem rule_b18bf3acba7a_15 (e : Evidence) : review check_b18bf3acba7a_15 e = .met ↔ inOrder check_b18bf3acba7a_15 e :=
  ordered_iff check_b18bf3acba7a_15 e
example : tests check_b18bf3acba7a_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第八条（节选）　全省农村机电提灌发展总体规划由省人民政府农业机械主管部门会同计划等有关部门编制，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_b6471b7a2ca4_8 : Rule := ⟨"全省农村机电提灌发展总体规划由省人民政府农业机械主管部门会同计划等有关部门编制，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_b6471b7a2ca4_8 (e : Evidence) : review check_b6471b7a2ca4_8 e = .met ↔ inOrder check_b6471b7a2ca4_8 e :=
  ordered_iff check_b6471b7a2ca4_8 e
example : tests check_b6471b7a2ca4_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十一条（节选）　扩权强县试点县由县人民政府组织移民管理机构等有关部门编制后期扶持项目年度计划，报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_eec87d4dc73c_41 : Rule := ⟨"扩权强县试点县由县人民政府组织移民管理机构等有关部门编制后期扶持项目年度计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_eec87d4dc73c_41 (e : Evidence) : review check_eec87d4dc73c_41 e = .met ↔ inOrder check_eec87d4dc73c_41 e :=
  ordered_iff check_eec87d4dc73c_41 e
example : tests check_eec87d4dc73c_41 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第八条（节选）　县级以上人民政府应制定本行政区域内的天然林保护规划，确定保护范围和保护目标，报上一级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_0b15e21c1158_8 : Rule := ⟨"县级以上人民政府应制定本行政区域内的天然林保护规划，确定保护范围和保护目标，", "报", "上一级人民政府", .approval, .organize, none⟩
theorem rule_0b15e21c1158_8 (e : Evidence) : review check_0b15e21c1158_8 e = .met ↔ inOrder check_0b15e21c1158_8 e :=
  ordered_iff check_0b15e21c1158_8 e
example : tests check_0b15e21c1158_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第八条（节选）　县级以上地方人民政府水行政主管部门会同发展改革、国土资源、住房城乡建设、城乡规划、环境保护、卫生等部门编制村镇供水规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_1bf635de57c3_8 : Rule := ⟨"县级以上地方人民政府水行政主管部门会同发展改革、国土资源、住房城乡建设、城乡规划、环境保护、卫生等部门编制村镇供水规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_1bf635de57c3_8 (e : Evidence) : review check_1bf635de57c3_8 e = .met ↔ inOrder check_1bf635de57c3_8 e :=
  ordered_iff check_1bf635de57c3_8 e
example : tests check_1bf635de57c3_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第十五条（节选）　县级以上地方人民政府测绘地理信息主管部门会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本级人民政府的国民经济和社会发展规划，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_1e26ca2df728_15 : Rule := ⟨"县级以上地方人民政府测绘地理信息主管部门会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本级人民政府的国民经济和社会发展规划，组织编制本行政区域的基础测绘规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_1e26ca2df728_15 (e : Evidence) : review check_1e26ca2df728_15 e = .met ↔ inOrder check_1e26ca2df728_15 e :=
  ordered_iff check_1e26ca2df728_15 e
example : tests check_1e26ca2df728_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十二条（节选）　乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和测绘地理信息主管部门拟订，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_1e26ca2df728_22 : Rule := ⟨"乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和测绘地理信息主管部门拟订，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_1e26ca2df728_22 (e : Evidence) : review check_1e26ca2df728_22 e = .met ↔ inOrder check_1e26ca2df728_22 e :=
  ordered_iff check_1e26ca2df728_22 e
example : tests check_1e26ca2df728_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十五条（节选）　重点污染物名录由省人民政府环境保护主管部门根据国家要求和本省实际情况拟订，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_e344322d1fe5_45 : Rule := ⟨"重点污染物名录由省人民政府环境保护主管部门根据国家要求和本省实际情况拟订，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_e344322d1fe5_45 (e : Evidence) : review check_e344322d1fe5_45 e = .met ↔ inOrder check_e344322d1fe5_45 e :=
  ordered_iff check_e344322d1fe5_45 e
example : tests check_e344322d1fe5_45 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十条（节选）　地方各级人民政府应本着生态优先、突出重点、因地制宜、因害设防、合理配置的原则，制定本地区的绿化规划，报上一级人民政府批准后实施。
报批后单项程序核对
-/
def check_1da57659e7a6_10 : Rule := ⟨"地方各级人民政府应本着生态优先、突出重点、因地制宜、因害设防、合理配置的原则，制定本地区的绿化规划，", "报", "上一级人民政府", .approval, .implement, none⟩
theorem rule_1da57659e7a6_10 (e : Evidence) : review check_1da57659e7a6_10 e = .met ↔ inOrder check_1da57659e7a6_10 e :=
  ordered_iff check_1da57659e7a6_10 e
example : tests check_1da57659e7a6_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第九条（节选）　县级以上地方人民政府防震减灾工作主管部门或者机构会同同级有关部门，根据上一级防震减灾规划和本行政区域的实际情况，组织编制本行政区域的防震减灾规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_e6dde9287e30_9 : Rule := ⟨"县级以上地方人民政府防震减灾工作主管部门或者机构会同同级有关部门，根据上一级防震减灾规划和本行政区域的实际情况，组织编制本行政区域的防震减灾规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_e6dde9287e30_9 (e : Evidence) : review check_e6dde9287e30_9 e = .met ↔ inOrder check_e6dde9287e30_9 e :=
  ordered_iff check_e6dde9287e30_9 e
example : tests check_e6dde9287e30_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第二十一条（节选）　民族自治州、自治县的人民代表大会常务委员会，可根据本条例的原则和当地实际情况，制定本自治州、自治县预防控制狂犬病的办法，报省人民代表大会常务委员会批准后实施。
报批后单项程序核对
-/
def check_875c5f4972a4_21 : Rule := ⟨"民族自治州、自治县的人民代表大会常务委员会，可根据本条例的原则和当地实际情况，制定本自治州、自治县预防控制狂犬病的办法，", "报", "省人民代表大会常务委员会", .approval, .implement, none⟩
theorem rule_875c5f4972a4_21 (e : Evidence) : review check_875c5f4972a4_21 e = .met ↔ inOrder check_875c5f4972a4_21 e :=
  ordered_iff check_875c5f4972a4_21 e
example : tests check_875c5f4972a4_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十条（节选）　管委会组织编制示范区城市控制性详细规划、分区规划，经成都市城乡规划主管部门审查，报经成都市人民政府批准后实施。
报批后单项程序核对
-/
def check_98d30541d00d_10 : Rule := ⟨"管委会组织编制示范区城市控制性详细规划、分区规划，经成都市城乡规划主管部门审查，", "报经", "成都市人民政府", .approval, .implement, none⟩
theorem rule_98d30541d00d_10 (e : Evidence) : review check_98d30541d00d_10 e = .met ↔ inOrder check_98d30541d00d_10 e :=
  ordered_iff check_98d30541d00d_10 e
example : tests check_98d30541d00d_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
