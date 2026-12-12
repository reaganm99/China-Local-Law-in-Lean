import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十三条（节选）　提请常务委员会审议的任免案、撤职案，应当附有拟任免、撤职人员的基本情况和任免、撤职理由等书面材料。
附件内容核对
-/
def check_3160e2171dd0_23 : Rule := ⟨"提请常务委员会审议的任免案、撤职案，", .attach, none, "附有", "拟任免、撤职人员的基本情况和任免、撤职理由等书面材料", []⟩
theorem rule_3160e2171dd0_23 (e : Evidence) :
    review check_3160e2171dd0_23 e = .unmet ↔ deficient check_3160e2171dd0_23 e :=
  gap_iff check_3160e2171dd0_23 e
example : tests check_3160e2171dd0_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十七条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_3160e2171dd0_37 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_3160e2171dd0_37 (e : Evidence) :
    review check_3160e2171dd0_37 e = .unmet ↔ deficient check_3160e2171dd0_37 e :=
  gap_iff check_3160e2171dd0_37 e
example : tests check_3160e2171dd0_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_b8a7c30951b7_60 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_b8a7c30951b7_60 (e : Evidence) :
    review check_b8a7c30951b7_60 e = .unmet ↔ deficient check_b8a7c30951b7_60 e :=
  gap_iff check_b8a7c30951b7_60 e
example : tests check_b8a7c30951b7_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十四条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_b8a7c30951b7_64 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_b8a7c30951b7_64 (e : Evidence) :
    review check_b8a7c30951b7_64 e = .unmet ↔ deficient check_b8a7c30951b7_64 e :=
  gap_iff check_b8a7c30951b7_64 e
example : tests check_b8a7c30951b7_64 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十五条（节选）　工资专项集体合同文本应当包括协商主体、合同内容、合同期限、变更条件、违约责任等事项。
明确事项核对
-/
def check_0cffaca70271_25 : Rule := ⟨"工资专项集体合同文本", .specify, none, "包括", "协商主体、合同内容、合同期限、变更条件、违约责任等事项", []⟩
theorem rule_0cffaca70271_25 (e : Evidence) :
    review check_0cffaca70271_25 e = .unmet ↔ deficient check_0cffaca70271_25 e :=
  gap_iff check_0cffaca70271_25 e
example : tests check_0cffaca70271_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十二条（节选）　人力资源和社会保障行政部门对用人单位参加基本养老保险情况进行劳动和社会保障执法年审，用人单位在办理工商年检时应当提交人力资源和社会保障行政部门年审合格资料。
文书及材料核对
-/
def check_b22d08aeb300_22 : Rule := ⟨"人力资源和社会保障行政部门对用人单位参加基本养老保险情况进行劳动和社会保障执法年审，用人单位在办理工商年检时", .submit, none, "提交", "人力资源和社会保障行政部门年审合格资料", []⟩
theorem rule_b22d08aeb300_22 (e : Evidence) :
    review check_b22d08aeb300_22 e = .unmet ↔ deficient check_b22d08aeb300_22 e :=
  gap_iff check_b22d08aeb300_22 e
example : tests check_b22d08aeb300_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十三条（节选）　委托转供电应当签订协议。
签署事项核对
-/
def check_84dfb87b5f1a_13 : Rule := ⟨"委托转供电", .sign, none, "签订", "协议", []⟩
theorem rule_84dfb87b5f1a_13 (e : Evidence) :
    review check_84dfb87b5f1a_13 e = .unmet ↔ deficient check_84dfb87b5f1a_13 e :=
  gap_iff check_84dfb87b5f1a_13 e
example : tests check_84dfb87b5f1a_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十三条（节选）　科技人员到民族自治地方进行科技经营承包，双方应当签订经济技术合同，
签署事项核对
-/
def check_7a5747c9611a_33 : Rule := ⟨"科技人员到民族自治地方进行科技经营承包，双方", .sign, none, "签订", "经济技术合同", []⟩
theorem rule_7a5747c9611a_33 (e : Evidence) :
    review check_7a5747c9611a_33 e = .unmet ↔ deficient check_7a5747c9611a_33 e :=
  gap_iff check_7a5747c9611a_33 e
example : tests check_7a5747c9611a_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三十条（节选）　扶贫开发行政主管部门在履行监督管理职责时，被检查单位、个人应当说明情况，
说明与告知内容核对
-/
def check_ec6f9c60497f_30 : Rule := ⟨"扶贫开发行政主管部门在履行监督管理职责时，被检查单位、个人", .explain, none, "说明", "情况", []⟩
theorem rule_ec6f9c60497f_30 (e : Evidence) :
    review check_ec6f9c60497f_30 e = .unmet ↔ deficient check_ec6f9c60497f_30 e :=
  gap_iff check_ec6f9c60497f_30 e
example : tests check_ec6f9c60497f_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十三条（节选）　罢免代表的要求应当写明罢免理由。
明示记载内容核对
-/
def check_dbd3652ddcc7_53 : Rule := ⟨"罢免代表的要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_dbd3652ddcc7_53 (e : Evidence) :
    review check_dbd3652ddcc7_53 e = .unmet ↔ deficient check_dbd3652ddcc7_53 e :=
  gap_iff check_dbd3652ddcc7_53 e
example : tests check_dbd3652ddcc7_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第二十七条（节选）　以出让方式提供国有建设用地的，还应当提供国有建设用地使用权出让合同。
文书及材料核对
-/
def check_bba0e05a6b9b_27 : Rule := ⟨"以出让方式提供国有建设用地的，还", .submit, none, "提供", "国有建设用地使用权出让合同", []⟩
theorem rule_bba0e05a6b9b_27 (e : Evidence) :
    review check_bba0e05a6b9b_27 e = .unmet ↔ deficient check_bba0e05a6b9b_27 e :=
  gap_iff check_bba0e05a6b9b_27 e
example : tests check_bba0e05a6b9b_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十六条（节选）　不能当场答复的，应当说明原因，
说明与告知内容核对
-/
def check_3bc990566fe4_46 : Rule := ⟨"不能当场答复的，", .explain, none, "说明", "原因", []⟩
theorem rule_3bc990566fe4_46 (e : Evidence) :
    review check_3bc990566fe4_46 e = .unmet ↔ deficient check_3bc990566fe4_46 e :=
  gap_iff check_3bc990566fe4_46 e
example : tests check_3bc990566fe4_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十二条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_3bc990566fe4_52 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_3bc990566fe4_52 (e : Evidence) :
    review check_3bc990566fe4_52 e = .unmet ↔ deficient check_3bc990566fe4_52 e :=
  gap_iff check_3bc990566fe4_52 e
example : tests check_3bc990566fe4_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十三条（节选）　两个以上单位联合投标的，应当签订合作承包合同，
签署事项核对
-/
def check_573adf6dec53_13 : Rule := ⟨"两个以上单位联合投标的，", .sign, none, "签订", "合作承包合同", []⟩
theorem rule_573adf6dec53_13 (e : Evidence) :
    review check_573adf6dec53_13 e = .unmet ↔ deficient check_573adf6dec53_13 e :=
  gap_iff check_573adf6dec53_13 e
example : tests check_573adf6dec53_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十条（节选）　旅行社与旅游者订立合同时，应当明确服务项目、标准、价格、违约责任等事项。
明确事项核对
-/
def check_2b4b74dd4243_30 : Rule := ⟨"旅行社与旅游者订立合同时，", .specify, none, "明确", "服务项目、标准、价格、违约责任等事项", []⟩
theorem rule_2b4b74dd4243_30 (e : Evidence) :
    review check_2b4b74dd4243_30 e = .unmet ↔ deficient check_2b4b74dd4243_30 e :=
  gap_iff check_2b4b74dd4243_30 e
example : tests check_2b4b74dd4243_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十四条（节选）　国家机关根据工作需要设置议事协调机构时，应当明确承担其办事职能的具体工作部门，
明确事项核对
-/
def check_9e3bf129cc3b_14 : Rule := ⟨"国家机关根据工作需要设置议事协调机构时，", .specify, none, "明确", "承担其办事职能的具体工作部门", []⟩
theorem rule_9e3bf129cc3b_14 (e : Evidence) :
    review check_9e3bf129cc3b_14 e = .unmet ↔ deficient check_9e3bf129cc3b_14 e :=
  gap_iff check_9e3bf129cc3b_14 e
example : tests check_9e3bf129cc3b_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十七条（节选）　林地使用权流转应当签订书面合同。
签署事项核对
-/
def check_728fa0ad8392_27 : Rule := ⟨"林地使用权流转", .sign, none, "签订", "书面合同", []⟩
theorem rule_728fa0ad8392_27 (e : Evidence) :
    review check_728fa0ad8392_27 e = .unmet ↔ deficient check_728fa0ad8392_27 e :=
  gap_iff check_728fa0ad8392_27 e
example : tests check_728fa0ad8392_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十五条（节选）　依法划定为自留山的宜林荒山，应当签订绿化造林合同，
签署事项核对
-/
def check_92400f06f3dc_15 : Rule := ⟨"依法划定为自留山的宜林荒山，", .sign, none, "签订", "绿化造林合同", []⟩
theorem rule_92400f06f3dc_15 (e : Evidence) :
    review check_92400f06f3dc_15 e = .unmet ↔ deficient check_92400f06f3dc_15 e :=
  gap_iff check_92400f06f3dc_15 e
example : tests check_92400f06f3dc_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十一条（节选）　乡级以上人民政府和有关部门、学校、医院、社区、工矿企业、建筑工地等应当明确人员负责气象灾害预警信息接收传递工作，
明确事项核对
-/
def check_f9edccf1ee61_31 : Rule := ⟨"乡级以上人民政府和有关部门、学校、医院、社区、工矿企业、建筑工地等", .specify, none, "明确", "人员负责气象灾害预警信息接收传递工作", []⟩
theorem rule_f9edccf1ee61_31 (e : Evidence) :
    review check_f9edccf1ee61_31 e = .unmet ↔ deficient check_f9edccf1ee61_31 e :=
  gap_iff check_f9edccf1ee61_31 e
example : tests check_f9edccf1ee61_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十一条（节选）　需调户的，地方税务机关应当提交申请书及缴费凭据复印件，
文书及材料核对
-/
def check_86cf78450574_21 : Rule := ⟨"需调户的，地方税务机关", .submit, none, "提交", "申请书及缴费凭据复印件", []⟩
theorem rule_86cf78450574_21 (e : Evidence) :
    review check_86cf78450574_21 e = .unmet ↔ deficient check_86cf78450574_21 e :=
  gap_iff check_86cf78450574_21 e
example : tests check_86cf78450574_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十九条（节选）　以承包、合资、合作等形式造林营林的当事人应当签订书面合同。
签署事项核对
-/
def check_7b28f62dd237_19 : Rule := ⟨"以承包、合资、合作等形式造林营林的当事人", .sign, none, "签订", "书面合同", []⟩
theorem rule_7b28f62dd237_19 (e : Evidence) :
    review check_7b28f62dd237_19 e = .unmet ↔ deficient check_7b28f62dd237_19 e :=
  gap_iff check_7b28f62dd237_19 e
example : tests check_7b28f62dd237_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十一条（节选）　行业协会的组织机构应当包括会员（会员代表）大会、理事会和监事会（监事），
明确事项核对
-/
def check_a92ef30ec1ab_21 : Rule := ⟨"行业协会的组织机构", .specify, none, "包括", "会员（会员代表）大会、理事会和监事会（监事）", []⟩
theorem rule_a92ef30ec1ab_21 (e : Evidence) :
    review check_a92ef30ec1ab_21 e = .unmet ↔ deficient check_a92ef30ec1ab_21 e :=
  gap_iff check_a92ef30ec1ab_21 e
example : tests check_a92ef30ec1ab_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十七条（节选）　高速公路应当标明车道的行驶速度，
明示记载内容核对
-/
def check_3448b42a8954_37 : Rule := ⟨"高速公路", .record, none, "标明", "车道的行驶速度", []⟩
theorem rule_3448b42a8954_37 (e : Evidence) :
    review check_3448b42a8954_37 e = .unmet ↔ deficient check_3448b42a8954_37 e :=
  gap_iff check_3448b42a8954_37 e
example : tests check_3448b42a8954_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第十六条（节选）　本级预算草案初步方案应当包括一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算收支安排情况，
明确事项核对
-/
def check_e7cdf2e70fbc_16 : Rule := ⟨"本级预算草案初步方案", .specify, none, "包括", "一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算收支安排情况", []⟩
theorem rule_e7cdf2e70fbc_16 (e : Evidence) :
    review check_e7cdf2e70fbc_16 e = .unmet ↔ deficient check_e7cdf2e70fbc_16 e :=
  gap_iff check_e7cdf2e70fbc_16 e
example : tests check_e7cdf2e70fbc_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十四条（节选）　预算调整方案的报告应当说明预算调整的原因、数额、资金来源、资金用途、政策依据和绩效目标。
说明与告知内容核对
-/
def check_e7cdf2e70fbc_34 : Rule := ⟨"预算调整方案的报告", .explain, none, "说明", "预算调整的原因、数额、资金来源、资金用途、政策依据和绩效目标", []⟩
theorem rule_e7cdf2e70fbc_34 (e : Evidence) :
    review check_e7cdf2e70fbc_34 e = .unmet ↔ deficient check_e7cdf2e70fbc_34 e :=
  gap_iff check_e7cdf2e70fbc_34 e
example : tests check_e7cdf2e70fbc_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
