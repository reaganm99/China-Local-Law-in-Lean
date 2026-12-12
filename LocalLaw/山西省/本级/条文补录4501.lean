import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第八条（节选）　人工影响天气专项规划和年度工作计划报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_996a88de39fe_8 : Rule := ⟨"人工影响天气专项规划和年度工作计划", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_996a88de39fe_8 (e : Evidence) : review check_996a88de39fe_8 e = .met ↔ inOrder check_996a88de39fe_8 e :=
  ordered_iff check_996a88de39fe_8 e
example : tests check_996a88de39fe_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第九条（节选）　雁门关农牧交错带内设区的市人民政府根据国土空间规划和省人民政府相关政策措施，编制本行政区域农牧交错带发展专项规划，报省人民政府批准后组织实施。
报批后单项程序核对
-/
def check_a060a236c9e1_9 : Rule := ⟨"雁门关农牧交错带内设区的市人民政府根据国土空间规划和省人民政府相关政策措施，编制本行政区域农牧交错带发展专项规划，", "报", "省人民政府", .approval, .organize, none⟩
theorem rule_a060a236c9e1_9 (e : Evidence) : review check_a060a236c9e1_9 e = .met ↔ inOrder check_a060a236c9e1_9 e :=
  ordered_iff check_a060a236c9e1_9 e
example : tests check_a060a236c9e1_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十六条（节选）　公路管理机构按照公路等级、里程、路况、交通量、养护定额及养护规范组织编制公路养护计划，并报有管辖权的交通运输主管部门和投资主管部门批准后实施，
报批后单项程序核对
-/
def check_42190a381f1e_16 : Rule := ⟨"公路管理机构按照公路等级、里程、路况、交通量、养护定额及养护规范组织编制公路养护计划，并", "报", "有管辖权的交通运输主管部门和投资主管部门", .approval, .implement, none⟩
theorem rule_42190a381f1e_16 (e : Evidence) : review check_42190a381f1e_16 e = .met ↔ inOrder check_42190a381f1e_16 e :=
  ordered_iff check_42190a381f1e_16 e
example : tests check_42190a381f1e_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十五条（节选）　具体办法由省主管农业机械化工作的部门会同省交通主管部门制定，报省人民政府批准后施行。
报批后单项程序核对
-/
def check_b56e1dea9421_25 : Rule := ⟨"具体办法由省主管农业机械化工作的部门会同省交通主管部门制定，", "报", "省人民政府", .approval, .commence, none⟩
theorem rule_b56e1dea9421_25 (e : Evidence) : review check_b56e1dea9421_25 e = .met ↔ inOrder check_b56e1dea9421_25 e :=
  ordered_iff check_b56e1dea9421_25 e
example : tests check_b56e1dea9421_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十三条（节选）　县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源等部门提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_9d0126ff3feb_13 : Rule := ⟨"县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源等部门提出划定特定农产品禁止生产区域的建议，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_9d0126ff3feb_13 (e : Evidence) : review check_9d0126ff3feb_13 e = .met ↔ inOrder check_9d0126ff3feb_13 e :=
  ordered_iff check_9d0126ff3feb_13 e
example : tests check_9d0126ff3feb_13 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十一条（节选）　省人民政府发展改革主管部门会同有关部门制定禁止、限制名录，报省人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_87fdbc05e6f0_31 : Rule := ⟨"省人民政府发展改革主管部门会同有关部门制定禁止、限制名录，", "报", "省人民政府", .approval, .publicNotice, none⟩
theorem rule_87fdbc05e6f0_31 (e : Evidence) : review check_87fdbc05e6f0_31 e = .met ↔ inOrder check_87fdbc05e6f0_31 e :=
  ordered_iff check_87fdbc05e6f0_31 e
example : tests check_87fdbc05e6f0_31 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第八条（节选）　县人民政府负责组织编制平遥古城保护规划，报省人民政府批准后实施，
报批后单项程序核对
-/
def check_5b7b12dccc7e_8 : Rule := ⟨"县人民政府负责组织编制平遥古城保护规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_5b7b12dccc7e_8 (e : Evidence) : review check_5b7b12dccc7e_8 e = .met ↔ inOrder check_5b7b12dccc7e_8 e :=
  ordered_iff check_5b7b12dccc7e_8 e
example : tests check_5b7b12dccc7e_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府建设主管部门应当会同房地产管理、机关事务管理等主管部门，对本行政区域内既有民用建筑的建设年代、结构形式、用能系统、能耗指标、寿命周期等进行调查统计和分析，制定既有民用建筑节能改造计划，明确节能改造的目标、范围和要求，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_fe8bf1208709_27 : Rule := ⟨"设区的市、县（市、区）人民政府建设主管部门应当会同房地产管理、机关事务管理等主管部门，对本行政区域内既有民用建筑的建设年代、结构形式、用能系统、能耗指标、寿命周期等进行调查统计和分析，制定既有民用建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_fe8bf1208709_27 (e : Evidence) : review check_fe8bf1208709_27 e = .met ↔ inOrder check_fe8bf1208709_27 e :=
  ordered_iff check_fe8bf1208709_27 e
example : tests check_fe8bf1208709_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十二条（节选）　水工程的防洪、调度、供水、配水、排水计划，由水工程管理单位编制，按工程隶属关系，报主管部门批准后实施。
报批后单项程序核对
-/
def check_3de1d05ccfc0_12 : Rule := ⟨"水工程的防洪、调度、供水、配水、排水计划，由水工程管理单位编制，按工程隶属关系，", "报", "主管部门", .approval, .implement, none⟩
theorem rule_3de1d05ccfc0_12 (e : Evidence) : review check_3de1d05ccfc0_12 e = .met ↔ inOrder check_3de1d05ccfc0_12 e :=
  ordered_iff check_3de1d05ccfc0_12 e
example : tests check_3de1d05ccfc0_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第九条（节选）　省人民政府林业主管部门根据永久性生态公益林的规模和布局，编制全省永久性生态公益林保护总体规划，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_52ff6c746df4_9 : Rule := ⟨"省人民政府林业主管部门根据永久性生态公益林的规模和布局，编制全省永久性生态公益林保护总体规划，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_52ff6c746df4_9 (e : Evidence) : review check_52ff6c746df4_9 e = .met ↔ inOrder check_52ff6c746df4_9 e :=
  ordered_iff check_52ff6c746df4_9 e
example : tests check_52ff6c746df4_9 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十一条（节选）　省人民政府水行政主管部门会同有关部门和设区的市人民政府，编制汾河流域生态修复与保护综合规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_900383ee45fc_11 : Rule := ⟨"省人民政府水行政主管部门会同有关部门和设区的市人民政府，编制汾河流域生态修复与保护综合规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_900383ee45fc_11 (e : Evidence) : review check_900383ee45fc_11 e = .met ↔ inOrder check_900383ee45fc_11 e :=
  ordered_iff check_900383ee45fc_11 e
example : tests check_900383ee45fc_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十六条（节选）　省人民政府林业草原主管部门根据确认的湿地信息和专家评估意见，提出拟认定的省级重要湿地名录以及范围，报省人民政府批准后发布，
报批后单项程序核对
-/
def check_fc7b5e9e58a3_16 : Rule := ⟨"省人民政府林业草原主管部门根据确认的湿地信息和专家评估意见，提出拟认定的省级重要湿地名录以及范围，", "报", "省人民政府", .approval, .release, none⟩
theorem rule_fc7b5e9e58a3_16 (e : Evidence) : review check_fc7b5e9e58a3_16 e = .met ↔ inOrder check_fc7b5e9e58a3_16 e :=
  ordered_iff check_fc7b5e9e58a3_16 e
example : tests check_fc7b5e9e58a3_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第九条（节选）　城镇燃气发展专项规划报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_4af4c06e380b_9 : Rule := ⟨"城镇燃气发展专项规划", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_4af4c06e380b_9 (e : Evidence) : review check_4af4c06e380b_9 e = .met ↔ inOrder check_4af4c06e380b_9 e :=
  ordered_iff check_4af4c06e380b_9 e
example : tests check_4af4c06e380b_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十三条（节选）　设区的市、县(市)人民政府住房和城乡建设主管部门应当对本行政区域内既有建筑的建设年代、结构形式、用能系统、能耗指标、使用年限等组织调查统计和分析，会同相关部门制定既有建筑绿色化改造计划，明确改造的目标、范围和要求，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_604cbc00275b_33 : Rule := ⟨"设区的市、县(市)人民政府住房和城乡建设主管部门应当对本行政区域内既有建筑的建设年代、结构形式、用能系统、能耗指标、使用年限等组织调查统计和分析，会同相关部门制定既有建筑绿色化改造计划，明确改造的目标、范围和要求，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_604cbc00275b_33 (e : Evidence) : review check_604cbc00275b_33 e = .met ↔ inOrder check_604cbc00275b_33 e :=
  ordered_iff check_604cbc00275b_33 e
example : tests check_604cbc00275b_33 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十四条（节选）　地震重点监视防御区的县级以上地震工作主管部门应根据全省地震监测预报方案，制定本行政区域内的短期和临震监测预报方案，报省地震工作主管部门审批后实施。
报批后单项程序核对
-/
def check_b45f786b6136_14 : Rule := ⟨"地震重点监视防御区的县级以上地震工作主管部门应根据全省地震监测预报方案，制定本行政区域内的短期和临震监测预报方案，", "报", "省地震工作主管部门", .examination, .implement, none⟩
theorem rule_b45f786b6136_14 (e : Evidence) : review check_b45f786b6136_14 e = .met ↔ inOrder check_b45f786b6136_14 e :=
  ordered_iff check_b45f786b6136_14 e
example : tests check_b45f786b6136_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四十二条（节选）　灾区县级以上人民政府应根据震害情况和重新核定的抗震设防要求，组织制定恢复重建规划，并报经上一级人民政府批准后实施。
报批后单项程序核对
-/
def check_b45f786b6136_42 : Rule := ⟨"灾区县级以上人民政府应根据震害情况和重新核定的抗震设防要求，组织制定恢复重建规划，并", "报经", "上一级人民政府", .approval, .implement, none⟩
theorem rule_b45f786b6136_42 (e : Evidence) : review check_b45f786b6136_42 e = .met ↔ inOrder check_b45f786b6136_42 e :=
  ordered_iff check_b45f786b6136_42 e
example : tests check_b45f786b6136_42 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
