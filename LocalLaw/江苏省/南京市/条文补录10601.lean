import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十四条（节选）　市人民代表大会会议期间，代表在代表团全体会议、代表小组会议和专题审议会议上的发言，由秘书处编发简报发送代表。
明列事项的承办核对
-/
def check_7790d977aa8b_24 : Rule :=
  ⟨"市人民代表大会会议期间，代表在代表团全体会议、代表小组会议和专题审议会议上的发言", .matter, "秘书处编发简报发送代表"⟩
theorem rule_7790d977aa8b_24 (e : Evidence) :
    review check_7790d977aa8b_24 e = .recorded ↔ e.scope check_7790d977aa8b_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7790d977aa8b_24 e = .yes ∧ e.office check_7790d977aa8b_24.handling = .yes ∧
      e.action check_7790d977aa8b_24.handling = .yes :=
  recorded_iff check_7790d977aa8b_24 e
example : tests check_7790d977aa8b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十三条（节选）　农村村民住宅用地，由镇人民政府或者涉农街道办事处审批。
明列事项的承办核对
-/
def check_569a40208a01_43 : Rule :=
  ⟨"农村村民住宅用地", .matter, "镇人民政府或者涉农街道办事处审批"⟩
theorem rule_569a40208a01_43 (e : Evidence) :
    review check_569a40208a01_43 e = .recorded ↔ e.scope check_569a40208a01_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_569a40208a01_43 e = .yes ∧ e.office check_569a40208a01_43.handling = .yes ∧
      e.action check_569a40208a01_43.handling = .yes :=
  recorded_iff check_569a40208a01_43 e
example : tests check_569a40208a01_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十六条（节选）　行道树形成的城市林荫道，由市人民政府确认为绿色廊道，报市人民代表大会常务委员会备案，并向社会公布。
明列事项的承办核对
-/
def check_6b6011b9f5ed_36 : Rule :=
  ⟨"行道树形成的城市林荫道", .matter, "市人民政府确认为绿色廊道，报市人民代表大会常务委员会备案，并向社会公布"⟩
theorem rule_6b6011b9f5ed_36 (e : Evidence) :
    review check_6b6011b9f5ed_36 e = .recorded ↔ e.scope check_6b6011b9f5ed_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6b6011b9f5ed_36 e = .yes ∧ e.office check_6b6011b9f5ed_36.handling = .yes ∧
      e.action check_6b6011b9f5ed_36.handling = .yes :=
  recorded_iff check_6b6011b9f5ed_36 e
example : tests check_6b6011b9f5ed_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十五条（节选）　占道费按照省财政、省物价部门核定的标准，由市城市道路设施行政主管部门统一征收，实行财政专户储存，用于城市道路设施的维修、养护和管理。
明列事项的承办核对
-/
def check_bb4c8abab332_15 : Rule :=
  ⟨"占道费按照省财政、省物价部门核定的标准", .matter, "市城市道路设施行政主管部门统一征收，实行财政专户储存，用于城市道路设施的维修、养护和管理"⟩
theorem rule_bb4c8abab332_15 (e : Evidence) :
    review check_bb4c8abab332_15 e = .recorded ↔ e.scope check_bb4c8abab332_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bb4c8abab332_15 e = .yes ∧ e.office check_bb4c8abab332_15.handling = .yes ∧
      e.action check_bb4c8abab332_15.handling = .yes :=
  recorded_iff check_bb4c8abab332_15 e
example : tests check_bb4c8abab332_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第七条（节选）　本市将促进律师履行社会责任和保障律师依法执业纳入全面依法治市工作统筹协调，由司法行政部门会同有关部门、单位和组织建立工作机制，协调解决有关重大问题。
明列事项的承办核对
-/
def check_b837f99564d0_7 : Rule :=
  ⟨"本市将促进律师履行社会责任和保障律师依法执业纳入全面依法治市工作统筹协调", .matter, "司法行政部门会同有关部门、单位和组织建立工作机制，协调解决有关重大问题"⟩
theorem rule_b837f99564d0_7 (e : Evidence) :
    review check_b837f99564d0_7 e = .recorded ↔ e.scope check_b837f99564d0_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b837f99564d0_7 e = .yes ∧ e.office check_b837f99564d0_7.handling = .yes ∧
      e.action check_b837f99564d0_7.handling = .yes :=
  recorded_iff check_b837f99564d0_7 e
example : tests check_b837f99564d0_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十一条（节选）　法人、其他组织和个人对档案的鉴定和档案进馆范围有异议的，由档案行政管理部门按照档案管理的要求作出决定，书面通知当事人。
明示前提的承办核对
-/
def check_9e9aaedc9ae2_21 : Rule :=
  ⟨"法人、其他组织和个人对档案的鉴定和档案进馆范围有异议的", .ifCase, "档案行政管理部门按照档案管理的要求作出决定，书面通知当事人"⟩
theorem rule_9e9aaedc9ae2_21 (e : Evidence) :
    review check_9e9aaedc9ae2_21 e = .recorded ↔ e.scope check_9e9aaedc9ae2_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e9aaedc9ae2_21 e = .yes ∧ e.office check_9e9aaedc9ae2_21.handling = .yes ∧
      e.action check_9e9aaedc9ae2_21.handling = .yes :=
  recorded_iff check_9e9aaedc9ae2_21 e
example : tests check_9e9aaedc9ae2_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十一条（节选）　适龄残疾儿童、少年不能接受普通教育的，由区、江北新区教育行政主管部门统筹安排进入特殊教育学校接受义务教育。
明示前提的承办核对
-/
def check_b6dd69a2af10_21 : Rule :=
  ⟨"适龄残疾儿童、少年不能接受普通教育的", .ifCase, "区、江北新区教育行政主管部门统筹安排进入特殊教育学校接受义务教育"⟩
theorem rule_b6dd69a2af10_21 (e : Evidence) :
    review check_b6dd69a2af10_21 e = .recorded ↔ e.scope check_b6dd69a2af10_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6dd69a2af10_21 e = .yes ∧ e.office check_b6dd69a2af10_21.handling = .yes ∧
      e.action check_b6dd69a2af10_21.handling = .yes :=
  recorded_iff check_b6dd69a2af10_21 e
example : tests check_b6dd69a2af10_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第三十五条（节选）　保护范围内设置商业服务网点涉及汤山旅游资源的，由管理机构根据景点景区的承载能力统一规划、控制数量、合理布局，与周围景观和环境相协调。
明示前提的承办核对
-/
def check_4e05b612cca1_35 : Rule :=
  ⟨"保护范围内设置商业服务网点涉及汤山旅游资源的", .ifCase, "管理机构根据景点景区的承载能力统一规划、控制数量、合理布局，与周围景观和环境相协调"⟩
theorem rule_4e05b612cca1_35 (e : Evidence) :
    review check_4e05b612cca1_35 e = .recorded ↔ e.scope check_4e05b612cca1_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4e05b612cca1_35 e = .yes ∧ e.office check_4e05b612cca1_35.handling = .yes ∧
      e.action check_4e05b612cca1_35.handling = .yes :=
  recorded_iff check_4e05b612cca1_35 e
example : tests check_4e05b612cca1_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第六条（节选）　为保护渔业资源做出显著成绩的单位和个人，由市、区人民政府和江北新区管理机构或者渔业行政主管部门给予表彰。
明列事项的承办核对
-/
def check_1e05d82c6c55_6 : Rule :=
  ⟨"为保护渔业资源做出显著成绩的单位和个人", .matter, "市、区人民政府和江北新区管理机构或者渔业行政主管部门给予表彰"⟩
theorem rule_1e05d82c6c55_6 (e : Evidence) :
    review check_1e05d82c6c55_6 e = .recorded ↔ e.scope check_1e05d82c6c55_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1e05d82c6c55_6 e = .yes ∧ e.office check_1e05d82c6c55_6.handling = .yes ∧
      e.action check_1e05d82c6c55_6.handling = .yes :=
  recorded_iff check_1e05d82c6c55_6 e
example : tests check_1e05d82c6c55_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
