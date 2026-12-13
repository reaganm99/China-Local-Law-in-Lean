import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十七条（节选）　种植规划与具体措施由省人民政府中医药主管部门会同省人民政府林业和草原、农业农村主管部门制定。
事项与原文指定办理方
-/
def check_ff926fcc50f5_27 : Rule :=
  ⟨"种植规划与具体措施", "由省人民政府中医药主管部门会同省人民政府林业和草原、农业农村主管部门制定", .assignment⟩
theorem rule_ff926fcc50f5_27 (e : Evidence) :
    applyRule check_ff926fcc50f5_27 e = result check_ff926fcc50f5_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff926fcc50f5_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff926fcc50f5_27.response = .yes :=
  triggered_iff check_ff926fcc50f5_27 e
example : tests check_ff926fcc50f5_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十一条（节选）　对涉及人体健康和人身、财产安全的产品，由产品质量监督部门通过严格实行生产许可证、产品质量安全认证制度，加强监督管理。
事项与原文指定办理方
-/
def check_d5e72f3df432_11 : Rule :=
  ⟨"对涉及人体健康和人身、财产安全的产品，", "由产品质量监督部门通过严格实行生产许可证、产品质量安全认证制度，加强监督管理", .assignment⟩
theorem rule_d5e72f3df432_11 (e : Evidence) :
    applyRule check_d5e72f3df432_11 e = result check_d5e72f3df432_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_11.response = .yes :=
  triggered_iff check_d5e72f3df432_11 e
example : tests check_d5e72f3df432_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十五条（节选）　人事任免案分别由省人大常委会主任会议、省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长提请省人大常委会审议，作出决定。
事项与原文指定办理方
-/
def check_95416d903dba_15 : Rule :=
  ⟨"人事任免案分别", "由省人大常委会主任会议、省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长提请省人大常委会审议，作出决定", .assignment⟩
theorem rule_95416d903dba_15 (e : Evidence) :
    applyRule check_95416d903dba_15 e = result check_95416d903dba_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95416d903dba_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95416d903dba_15.response = .yes :=
  triggered_iff check_95416d903dba_15 e
example : tests check_95416d903dba_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十四条（节选）　上述情况由原提请机关报省人大常委会备案。
事项与原文指定办理方
-/
def check_95416d903dba_24 : Rule :=
  ⟨"上述情况", "由原提请机关报省人大常委会备案", .assignment⟩
theorem rule_95416d903dba_24 (e : Evidence) :
    applyRule check_95416d903dba_24 e = result check_95416d903dba_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95416d903dba_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95416d903dba_24.response = .yes :=
  triggered_iff check_95416d903dba_24 e
example : tests check_95416d903dba_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十二条（节选）　辅警招聘由县级以上公安机关会同同级人力资源社会保障部门按照批准的用人计划统一组织实施。
事项与原文指定办理方
-/
def check_1c05df9149d2_12 : Rule :=
  ⟨"辅警招聘", "由县级以上公安机关会同同级人力资源社会保障部门按照批准的用人计划统一组织实施", .assignment⟩
theorem rule_1c05df9149d2_12 (e : Evidence) :
    applyRule check_1c05df9149d2_12 e = result check_1c05df9149d2_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c05df9149d2_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c05df9149d2_12.response = .yes :=
  triggered_iff check_1c05df9149d2_12 e
example : tests check_1c05df9149d2_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第五条（节选）　专用公路由其主管单位建设、养护和管理，省人民政府交通主管部门（以下简称省交通主管部门）负责对专用公路建设、养护和管理的监督指导。
事项与原文指定办理方
-/
def check_847340ced319_5 : Rule :=
  ⟨"专用公路", "由其主管单位建设、养护和管理，省人民政府交通主管部门（以下简称省交通主管部门）负责对专用公路建设、养护和管理的监督指导", .assignment⟩
theorem rule_847340ced319_5 (e : Evidence) :
    applyRule check_847340ced319_5 e = result check_847340ced319_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_847340ced319_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_847340ced319_5.response = .yes :=
  triggered_iff check_847340ced319_5 e
example : tests check_847340ced319_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十一条（节选）　大型和中型农田水利工程的管理，实行专业管理与群众性管理相结合的办法，其中骨干工程由农田水利工程管理单位管理、维修、养护；
事项与原文指定办理方
-/
def check_342de8a767b8_21 : Rule :=
  ⟨"大型和中型农田水利工程的管理，实行专业管理与群众性管理相结合的办法，其中骨干工程", "由农田水利工程管理单位管理、维修、养护", .assignment⟩
theorem rule_342de8a767b8_21 (e : Evidence) :
    applyRule check_342de8a767b8_21 e = result check_342de8a767b8_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_342de8a767b8_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_342de8a767b8_21.response = .yes :=
  triggered_iff check_342de8a767b8_21 e
example : tests check_342de8a767b8_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十三条（节选）　对有本条例第八条、第九条规定行为之一的经营者，由价格主管部门依照国务院《价格违法行为行政处罚规定》给予处罚。
事项与原文指定办理方
-/
def check_5381e953ac77_13 : Rule :=
  ⟨"对有本条例第八条、第九条规定行为之一的经营者，", "由价格主管部门依照国务院《价格违法行为行政处罚规定》给予处罚", .assignment⟩
theorem rule_5381e953ac77_13 (e : Evidence) :
    applyRule check_5381e953ac77_13 e = result check_5381e953ac77_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5381e953ac77_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5381e953ac77_13.response = .yes :=
  triggered_iff check_5381e953ac77_13 e
example : tests check_5381e953ac77_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十二条（节选）　对职业介绍机构、职业技能培训机构、职业技能考核鉴定机构、医疗保险定点医疗机构、医疗保险定点药品零售药店、工伤保险协议医疗机构的劳动保障监察，由其所在地的县级以上人力资源和社会保障行政部门实施。
事项与原文指定办理方
-/
def check_87247e0a3ac6_12 : Rule :=
  ⟨"对职业介绍机构、职业技能培训机构、职业技能考核鉴定机构、医疗保险定点医疗机构、医疗保险定点药品零售药店、工伤保险协议医疗机构的劳动保障监察，", "由其所在地的县级以上人力资源和社会保障行政部门实施", .assignment⟩
theorem rule_87247e0a3ac6_12 (e : Evidence) :
    applyRule check_87247e0a3ac6_12 e = result check_87247e0a3ac6_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87247e0a3ac6_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87247e0a3ac6_12.response = .yes :=
  triggered_iff check_87247e0a3ac6_12 e
example : tests check_87247e0a3ac6_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五十二条（节选）　国家机关、事业单位、社会团体遵守劳动保障法律、法规和规章的情况，由人力资源和社会保障行政部门根据职责，依照本条例实施劳动保障监察。
事项与原文指定办理方
-/
def check_87247e0a3ac6_52 : Rule :=
  ⟨"国家机关、事业单位、社会团体遵守劳动保障法律、法规和规章的情况，", "由人力资源和社会保障行政部门根据职责，依照本条例实施劳动保障监察", .assignment⟩
theorem rule_87247e0a3ac6_52 (e : Evidence) :
    applyRule check_87247e0a3ac6_52 e = result check_87247e0a3ac6_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87247e0a3ac6_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87247e0a3ac6_52.response = .yes :=
  triggered_iff check_87247e0a3ac6_52 e
example : tests check_87247e0a3ac6_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十二条（节选）　公有房产的租金标准按国家和省的有关规定，由各市（地）人民政府（行署）制定。
事项与原文指定办理方
-/
def check_3cb78e362f64_22 : Rule :=
  ⟨"公有房产的租金标准按国家和省的有关规定，", "由各市（地）人民政府（行署）制定", .assignment⟩
theorem rule_3cb78e362f64_22 (e : Evidence) :
    applyRule check_3cb78e362f64_22 e = result check_3cb78e362f64_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cb78e362f64_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cb78e362f64_22.response = .yes :=
  triggered_iff check_3cb78e362f64_22 e
example : tests check_3cb78e362f64_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十一条（节选）　社会保险经办机构所需经费列入预算，由财政部门拨付。
事项与原文指定办理方
-/
def check_fe251720b6fc_41 : Rule :=
  ⟨"社会保险经办机构所需经费列入预算，", "由财政部门拨付", .assignment⟩
theorem rule_fe251720b6fc_41 (e : Evidence) :
    applyRule check_fe251720b6fc_41 e = result check_fe251720b6fc_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe251720b6fc_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe251720b6fc_41.response = .yes :=
  triggered_iff check_fe251720b6fc_41 e
example : tests check_fe251720b6fc_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十一条（节选）　各级人民政府有关部门工作人员滥用职权、玩忽职守，侵犯教师合法权益，由人民政府有关主管部门给予行政处分。
事项与原文指定办理方
-/
def check_34ed1c097421_31 : Rule :=
  ⟨"各级人民政府有关部门工作人员滥用职权、玩忽职守，侵犯教师合法权益，", "由人民政府有关主管部门给予行政处分", .assignment⟩
theorem rule_34ed1c097421_31 (e : Evidence) :
    applyRule check_34ed1c097421_31 e = result check_34ed1c097421_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34ed1c097421_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34ed1c097421_31.response = .yes :=
  triggered_iff check_34ed1c097421_31 e
example : tests check_34ed1c097421_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十四条（节选）　审计机关负责人的回避，由本级人民政府或者上一级审计机关负责人决定。
事项与原文指定办理方
-/
def check_b8b5bce993c6_14 : Rule :=
  ⟨"审计机关负责人的回避，", "由本级人民政府或者上一级审计机关负责人决定", .assignment⟩
theorem rule_b8b5bce993c6_14 (e : Evidence) :
    applyRule check_b8b5bce993c6_14 e = result check_b8b5bce993c6_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8b5bce993c6_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8b5bce993c6_14.response = .yes :=
  triggered_iff check_b8b5bce993c6_14 e
example : tests check_b8b5bce993c6_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十七条（节选）　具体责任划分由省人民政府确定。
事项与原文指定办理方
-/
def check_ca5fde6b4452_47 : Rule :=
  ⟨"具体责任划分", "由省人民政府确定", .assignment⟩
theorem rule_ca5fde6b4452_47 (e : Evidence) :
    applyRule check_ca5fde6b4452_47 e = result check_ca5fde6b4452_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5fde6b4452_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5fde6b4452_47.response = .yes :=
  triggered_iff check_ca5fde6b4452_47 e
example : tests check_ca5fde6b4452_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十二条（节选）　重要水利工程和受益及影响范围在两个市（行署）以上的水利工程，由省水行政主管部门或其委托的单位负责管理；
事项与原文指定办理方
-/
def check_8db6c6f9919e_12 : Rule :=
  ⟨"重要水利工程和受益及影响范围在两个市（行署）以上的水利工程，", "由省水行政主管部门或其委托的单位负责管理", .assignment⟩
theorem rule_8db6c6f9919e_12 (e : Evidence) :
    applyRule check_8db6c6f9919e_12 e = result check_8db6c6f9919e_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8db6c6f9919e_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8db6c6f9919e_12.response = .yes :=
  triggered_iff check_8db6c6f9919e_12 e
example : tests check_8db6c6f9919e_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三十九条（节选）　对违反本条例的行为，由县级以上人民政府水行政主管部门或者相关部门按照各自职责，依据《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规规定予以处罚。
事项与原文指定办理方
-/
def check_e30c4a30459d_39 : Rule :=
  ⟨"对违反本条例的行为，", "由县级以上人民政府水行政主管部门或者相关部门按照各自职责，依据《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规规定予以处罚", .assignment⟩
theorem rule_e30c4a30459d_39 (e : Evidence) :
    applyRule check_e30c4a30459d_39 e = result check_e30c4a30459d_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e30c4a30459d_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e30c4a30459d_39.response = .yes :=
  triggered_iff check_e30c4a30459d_39 e
example : tests check_e30c4a30459d_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十五条（节选）　前款所列戒毒人员具体收戒办法，由省人民政府公安机关、司法行政部门会同省卫生和计划生育行政部门共同制定。
事项与原文指定办理方
-/
def check_f2c9fc2b78f2_35 : Rule :=
  ⟨"前款所列戒毒人员具体收戒办法，", "由省人民政府公安机关、司法行政部门会同省卫生和计划生育行政部门共同制定", .assignment⟩
theorem rule_f2c9fc2b78f2_35 (e : Evidence) :
    applyRule check_f2c9fc2b78f2_35 e = result check_f2c9fc2b78f2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2c9fc2b78f2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2c9fc2b78f2_35.response = .yes :=
  triggered_iff check_f2c9fc2b78f2_35 e
example : tests check_f2c9fc2b78f2_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十六条（节选）　非机动车号牌、行驶证的式样由省公安机关交通管理部门规定并监制。
事项与原文指定办理方
-/
def check_d3f68cd1e21b_36 : Rule :=
  ⟨"非机动车号牌、行驶证的式样", "由省公安机关交通管理部门规定并监制", .assignment⟩
theorem rule_d3f68cd1e21b_36 (e : Evidence) :
    applyRule check_d3f68cd1e21b_36 e = result check_d3f68cd1e21b_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_36.response = .yes :=
  triggered_iff check_d3f68cd1e21b_36 e
example : tests check_d3f68cd1e21b_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十四条（节选）　对上道路行驶的拖拉机，由农业（农业机械）主管部门行使本条例第二十四条、第三十一条、第三十四条、第四十二条规定的公安机关交通管理部门的管理职权。
事项与原文指定办理方
-/
def check_d3f68cd1e21b_154 : Rule :=
  ⟨"对上道路行驶的拖拉机，", "由农业（农业机械）主管部门行使本条例第二十四条、第三十一条、第三十四条、第四十二条规定的公安机关交通管理部门的管理职权", .assignment⟩
theorem rule_d3f68cd1e21b_154 (e : Evidence) :
    applyRule check_d3f68cd1e21b_154 e = result check_d3f68cd1e21b_154.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_154.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_154.response = .yes :=
  triggered_iff check_d3f68cd1e21b_154 e
example : tests check_d3f68cd1e21b_154 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十六条（节选）　利用完毕的遗体，由接受机构负责送殡葬单位火化后妥善处理；
事项与原文指定办理方
-/
def check_2890d68474e8_26 : Rule :=
  ⟨"利用完毕的遗体，", "由接受机构负责送殡葬单位火化后妥善处理", .assignment⟩
theorem rule_2890d68474e8_26 (e : Evidence) :
    applyRule check_2890d68474e8_26 e = result check_2890d68474e8_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2890d68474e8_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2890d68474e8_26.response = .yes :=
  triggered_iff check_2890d68474e8_26 e
example : tests check_2890d68474e8_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十条（节选）　违反本条例规定，未经确认公布擅自接受遗体和眼角膜捐献的单位和个人，由市以上卫生行政部门责令停止违法行为，并处以一万元以上三万元以下罚款，违法接受的遗体或者眼角膜交有资格的接受机构处理。
事项与原文指定办理方
-/
def check_2890d68474e8_30 : Rule :=
  ⟨"违反本条例规定，未经确认公布擅自接受遗体和眼角膜捐献的单位和个人，", "由市以上卫生行政部门责令停止违法行为，并处以一万元以上三万元以下罚款，违法接受的遗体或者眼角膜交有资格的接受机构处理", .assignment⟩
theorem rule_2890d68474e8_30 (e : Evidence) :
    applyRule check_2890d68474e8_30 e = result check_2890d68474e8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2890d68474e8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2890d68474e8_30.response = .yes :=
  triggered_iff check_2890d68474e8_30 e
example : tests check_2890d68474e8_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十四条（节选）　未纳入全国防沙治沙规划确定范围的沙化土地，由县级人民政府组织林业、农业、草原、水利、国土资源、环境保护等有关主管部门提出具体范围，逐级报省人民政府批准确定。
事项与原文指定办理方
-/
def check_f772b2d3d01d_14 : Rule :=
  ⟨"未纳入全国防沙治沙规划确定范围的沙化土地，", "由县级人民政府组织林业、农业、草原、水利、国土资源、环境保护等有关主管部门提出具体范围，逐级报省人民政府批准确定", .assignment⟩
theorem rule_f772b2d3d01d_14 (e : Evidence) :
    applyRule check_f772b2d3d01d_14 e = result check_f772b2d3d01d_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f772b2d3d01d_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f772b2d3d01d_14.response = .yes :=
  triggered_iff check_f772b2d3d01d_14 e
example : tests check_f772b2d3d01d_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
