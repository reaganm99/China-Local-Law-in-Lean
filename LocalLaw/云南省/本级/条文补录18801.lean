import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第二十条（节选）　直接责任人员属国家工作人员的，视其情节由任命机关给予行政处分。
事项与原文指定办理方
-/
def check_8d91c83b2b61_20 : Rule :=
  ⟨"直接责任人员属国家工作人员的，视其情节", "由任命机关给予行政处分", .assignment⟩
theorem rule_8d91c83b2b61_20 (e : Evidence) :
    applyRule check_8d91c83b2b61_20 e = result check_8d91c83b2b61_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d91c83b2b61_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d91c83b2b61_20.response = .yes :=
  triggered_iff check_8d91c83b2b61_20 e
example : tests check_8d91c83b2b61_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第六条（节选）　监督抽查由各级技术监督管理部门统一计划、安排；
事项与原文指定办理方
-/
def check_a038fca6cae9_6 : Rule :=
  ⟨"监督抽查", "由各级技术监督管理部门统一计划、安排", .assignment⟩
theorem rule_a038fca6cae9_6 (e : Evidence) :
    applyRule check_a038fca6cae9_6 e = result check_a038fca6cae9_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a038fca6cae9_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a038fca6cae9_6.response = .yes :=
  triggered_iff check_a038fca6cae9_6 e
example : tests check_a038fca6cae9_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十六条（节选）　提交预备会议表决的有关事项，由省人民代表大会常务委员会提出；
事项与原文指定办理方
-/
def check_b8a7c30951b7_16 : Rule :=
  ⟨"提交预备会议表决的有关事项，", "由省人民代表大会常务委员会提出", .assignment⟩
theorem rule_b8a7c30951b7_16 (e : Evidence) :
    applyRule check_b8a7c30951b7_16 e = result check_b8a7c30951b7_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8a7c30951b7_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8a7c30951b7_16.response = .yes :=
  triggered_iff check_b8a7c30951b7_16 e
example : tests check_b8a7c30951b7_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十一条（节选）　企业工会委员会由会员大会或者会员代表大会差额选举产生，每届任期3年或者5年。
事项与原文指定办理方
-/
def check_7f8c9d6542a0_11 : Rule :=
  ⟨"企业工会委员会", "由会员大会或者会员代表大会差额选举产生，每届任期3年或者5年", .assignment⟩
theorem rule_7f8c9d6542a0_11 (e : Evidence) :
    applyRule check_7f8c9d6542a0_11 e = result check_7f8c9d6542a0_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f8c9d6542a0_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f8c9d6542a0_11.response = .yes :=
  triggered_iff check_7f8c9d6542a0_11 e
example : tests check_7f8c9d6542a0_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第九条（节选）　基本养老保险费由用人单位和从业人员每月按规定的时间向政府指定的征缴部门缴纳。
事项与原文指定办理方
-/
def check_b22d08aeb300_9 : Rule :=
  ⟨"基本养老保险费", "由用人单位和从业人员每月按规定的时间向政府指定的征缴部门缴纳", .assignment⟩
theorem rule_b22d08aeb300_9 (e : Evidence) :
    applyRule check_b22d08aeb300_9 e = result check_b22d08aeb300_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b22d08aeb300_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b22d08aeb300_9.response = .yes :=
  triggered_iff check_b22d08aeb300_9 e
example : tests check_b22d08aeb300_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三条（节选）　县乡两级人大代表由选民直接选举产生。
事项与原文指定办理方
-/
def check_dbd3652ddcc7_3 : Rule :=
  ⟨"县乡两级人大代表", "由选民直接选举产生", .assignment⟩
theorem rule_dbd3652ddcc7_3 (e : Evidence) :
    applyRule check_dbd3652ddcc7_3 e = result check_dbd3652ddcc7_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbd3652ddcc7_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbd3652ddcc7_3.response = .yes :=
  triggered_iff check_dbd3652ddcc7_3 e
example : tests check_dbd3652ddcc7_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十二条（节选）　选民小组设组长、副组长，其人选由选民推选。
事项与原文指定办理方
-/
def check_dbd3652ddcc7_12 : Rule :=
  ⟨"选民小组设组长、副组长，其人选", "由选民推选", .assignment⟩
theorem rule_dbd3652ddcc7_12 (e : Evidence) :
    applyRule check_dbd3652ddcc7_12 e = result check_dbd3652ddcc7_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbd3652ddcc7_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbd3652ddcc7_12.response = .yes :=
  triggered_iff check_dbd3652ddcc7_12 e
example : tests check_dbd3652ddcc7_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十五条（节选）　城市、镇规划区内未纳入建设用地范围的村庄规划由所在地乡、镇人民政府（街道办事处）组织编制，报城市、县人民政府审批。
事项与原文指定办理方
-/
def check_bba0e05a6b9b_15 : Rule :=
  ⟨"城市、镇规划区内未纳入建设用地范围的村庄规划", "由所在地乡、镇人民政府（街道办事处）组织编制，报城市、县人民政府审批", .assignment⟩
theorem rule_bba0e05a6b9b_15 (e : Evidence) :
    applyRule check_bba0e05a6b9b_15 e = result check_bba0e05a6b9b_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bba0e05a6b9b_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bba0e05a6b9b_15.response = .yes :=
  triggered_iff check_bba0e05a6b9b_15 e
example : tests check_bba0e05a6b9b_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第六十三条（节选）　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_2f23ad7f1a9c_63 : Rule :=
  ⟨"本条例规定的行政处罚，", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_2f23ad7f1a9c_63 (e : Evidence) :
    applyRule check_2f23ad7f1a9c_63 e = result check_2f23ad7f1a9c_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f23ad7f1a9c_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f23ad7f1a9c_63.response = .yes :=
  triggered_iff check_2f23ad7f1a9c_63 e
example : tests check_2f23ad7f1a9c_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十条（节选）　本省户籍且在户籍地居住的适龄儿童、少年，由县级教育行政部门委托乡（镇）人民政府或者街道办事处发放义务教育入学通知书；
事项与原文指定办理方
-/
def check_e8176409a317_10 : Rule :=
  ⟨"本省户籍且在户籍地居住的适龄儿童、少年，", "由县级教育行政部门委托乡（镇）人民政府或者街道办事处发放义务教育入学通知书", .assignment⟩
theorem rule_e8176409a317_10 (e : Evidence) :
    applyRule check_e8176409a317_10 e = result check_e8176409a317_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8176409a317_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8176409a317_10.response = .yes :=
  triggered_iff check_e8176409a317_10 e
example : tests check_e8176409a317_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十二条（节选）　未纳入社会统筹的部分，由同级财政负担。
事项与原文指定办理方
-/
def check_422f3b11db0d_32 : Rule :=
  ⟨"未纳入社会统筹的部分，", "由同级财政负担", .assignment⟩
theorem rule_422f3b11db0d_32 (e : Evidence) :
    applyRule check_422f3b11db0d_32 e = result check_422f3b11db0d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_422f3b11db0d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_422f3b11db0d_32.response = .yes :=
  triggered_iff check_422f3b11db0d_32 e
example : tests check_422f3b11db0d_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第七条（节选）　每年的征兵任务由上一级人民政府和兵役机关根据各地应征公民的数量、素质和群众的生产、生活情况确定。
事项与原文指定办理方
-/
def check_4cf538d97d2c_7 : Rule :=
  ⟨"每年的征兵任务", "由上一级人民政府和兵役机关根据各地应征公民的数量、素质和群众的生产、生活情况确定", .assignment⟩
theorem rule_4cf538d97d2c_7 (e : Evidence) :
    applyRule check_4cf538d97d2c_7 e = result check_4cf538d97d2c_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf538d97d2c_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf538d97d2c_7.response = .yes :=
  triggered_iff check_4cf538d97d2c_7 e
example : tests check_4cf538d97d2c_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十九条（节选）　体格检查工作由县级人民政府征兵办公室统一组织，在同级卫生行政部门指定的医院或者设立的体检站进行。
事项与原文指定办理方
-/
def check_4cf538d97d2c_19 : Rule :=
  ⟨"体格检查工作", "由县级人民政府征兵办公室统一组织，在同级卫生行政部门指定的医院或者设立的体检站进行", .assignment⟩
theorem rule_4cf538d97d2c_19 (e : Evidence) :
    applyRule check_4cf538d97d2c_19 e = result check_4cf538d97d2c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf538d97d2c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf538d97d2c_19.response = .yes :=
  triggered_iff check_4cf538d97d2c_19 e
example : tests check_4cf538d97d2c_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十七条（节选）　微功率（短距离）无线电发射设备目录及其相关规定，由无线电管理机构每年向社会公布。
事项与原文指定办理方
-/
def check_aeea00442006_37 : Rule :=
  ⟨"微功率（短距离）无线电发射设备目录及其相关规定，", "由无线电管理机构每年向社会公布", .assignment⟩
theorem rule_aeea00442006_37 (e : Evidence) :
    applyRule check_aeea00442006_37 e = result check_aeea00442006_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aeea00442006_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aeea00442006_37.response = .yes :=
  triggered_iff check_aeea00442006_37 e
example : tests check_aeea00442006_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十九条（节选）　城市建成区内犬只饲养的具体规定，由区人民政府另行制定。
事项与原文指定办理方
-/
def check_9374027db797_39 : Rule :=
  ⟨"城市建成区内犬只饲养的具体规定，", "由区人民政府另行制定", .assignment⟩
theorem rule_9374027db797_39 (e : Evidence) :
    applyRule check_9374027db797_39 e = result check_9374027db797_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9374027db797_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9374027db797_39.response = .yes :=
  triggered_iff check_9374027db797_39 e
example : tests check_9374027db797_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十八条（节选）　从事林木良种种子生产经营以及实行选育生产经营相结合的种子生产经营许可证由生产经营者所在地县级人民政府林业主管部门审核，省人民政府林业主管部门核发；
事项与原文指定办理方
-/
def check_b940776861cd_18 : Rule :=
  ⟨"从事林木良种种子生产经营以及实行选育生产经营相结合的种子生产经营许可证", "由生产经营者所在地县级人民政府林业主管部门审核，省人民政府林业主管部门核发", .assignment⟩
theorem rule_b940776861cd_18 (e : Evidence) :
    applyRule check_b940776861cd_18 e = result check_b940776861cd_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b940776861cd_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b940776861cd_18.response = .yes :=
  triggered_iff check_b940776861cd_18 e
example : tests check_b940776861cd_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十三条（节选）　无名、无主遗体的处理费用，由发现地的县级人民政府民政部门从社会救济费中支出。
事项与原文指定办理方
-/
def check_4491ad461c80_13 : Rule :=
  ⟨"无名、无主遗体的处理费用，", "由发现地的县级人民政府民政部门从社会救济费中支出", .assignment⟩
theorem rule_4491ad461c80_13 (e : Evidence) :
    applyRule check_4491ad461c80_13 e = result check_4491ad461c80_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4491ad461c80_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4491ad461c80_13.response = .yes :=
  triggered_iff check_4491ad461c80_13 e
example : tests check_4491ad461c80_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第九条（节选）　婚前医学检查的具体办法，由省人民政府按照国家有关规定制定并组织实施。
事项与原文指定办理方
-/
def check_edad8907ec2f_9 : Rule :=
  ⟨"婚前医学检查的具体办法，", "由省人民政府按照国家有关规定制定并组织实施", .assignment⟩
theorem rule_edad8907ec2f_9 (e : Evidence) :
    applyRule check_edad8907ec2f_9 e = result check_edad8907ec2f_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edad8907ec2f_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edad8907ec2f_9.response = .yes :=
  triggered_iff check_edad8907ec2f_9 e
example : tests check_edad8907ec2f_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十七条（节选）　水产苗种生产许可证由生产所在地的县级以上人民政府渔业行政主管部门核发；
事项与原文指定办理方
-/
def check_2d2efe5c1d31_17 : Rule :=
  ⟨"水产苗种生产许可证", "由生产所在地的县级以上人民政府渔业行政主管部门核发", .assignment⟩
theorem rule_2d2efe5c1d31_17 (e : Evidence) :
    applyRule check_2d2efe5c1d31_17 e = result check_2d2efe5c1d31_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d2efe5c1d31_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d2efe5c1d31_17.response = .yes :=
  triggered_iff check_2d2efe5c1d31_17 e
example : tests check_2d2efe5c1d31_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十二条（节选）　社会保险费征收计划，由社会保险经办机构会同地方税务机关，依据批准的社会保险基金收支预算制定，并抄送财政部门。
事项与原文指定办理方
-/
def check_86cf78450574_12 : Rule :=
  ⟨"社会保险费征收计划，", "由社会保险经办机构会同地方税务机关，依据批准的社会保险基金收支预算制定，并抄送财政部门", .assignment⟩
theorem rule_86cf78450574_12 (e : Evidence) :
    applyRule check_86cf78450574_12 e = result check_86cf78450574_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86cf78450574_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86cf78450574_12.response = .yes :=
  triggered_iff check_86cf78450574_12 e
example : tests check_86cf78450574_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第三十二条（节选）　本条例的解释，属于条例本身需要进一步明确界限的问题，由省人民代表大会常务委员会负责；
事项与原文指定办理方
-/
def check_7782c8f83ee5_32 : Rule :=
  ⟨"本条例的解释，属于条例本身需要进一步明确界限的问题，", "由省人民代表大会常务委员会负责", .assignment⟩
theorem rule_7782c8f83ee5_32 (e : Evidence) :
    applyRule check_7782c8f83ee5_32 e = result check_7782c8f83ee5_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7782c8f83ee5_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7782c8f83ee5_32.response = .yes :=
  triggered_iff check_7782c8f83ee5_32 e
example : tests check_7782c8f83ee5_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三十三条（节选）　县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，根据情节轻重，由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育或者行政处分。
事项与原文指定办理方
-/
def check_70e25de10976_33 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，根据情节轻重，", "由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育或者行政处分", .assignment⟩
theorem rule_70e25de10976_33 (e : Evidence) :
    applyRule check_70e25de10976_33 e = result check_70e25de10976_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70e25de10976_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70e25de10976_33.response = .yes :=
  triggered_iff check_70e25de10976_33 e
example : tests check_70e25de10976_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四十五条（节选）　医疗保险定点药店的设置，由所在地人力资源社会保障部门会同同级药品监督管理部门确定。
事项与原文指定办理方
-/
def check_517a249f2352_45 : Rule :=
  ⟨"医疗保险定点药店的设置，", "由所在地人力资源社会保障部门会同同级药品监督管理部门确定", .assignment⟩
theorem rule_517a249f2352_45 (e : Evidence) :
    applyRule check_517a249f2352_45 e = result check_517a249f2352_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_517a249f2352_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_517a249f2352_45.response = .yes :=
  triggered_iff check_517a249f2352_45 e
example : tests check_517a249f2352_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
