import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第四十九条（节选）　中医医疗服务的收费项目和标准由县级以上人民政府及其有关部门按照法定价格管理权限合理确定，体现中医药服务的成本和专业技术价值。
事项与原文指定办理方
-/
def check_67c369af68a3_49 : Rule :=
  ⟨"中医医疗服务的收费项目和标准", "由县级以上人民政府及其有关部门按照法定价格管理权限合理确定，体现中医药服务的成本和专业技术价值", .assignment⟩
theorem rule_67c369af68a3_49 (e : Evidence) :
    applyRule check_67c369af68a3_49 e = result check_67c369af68a3_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67c369af68a3_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67c369af68a3_49.response = .yes :=
  triggered_iff check_67c369af68a3_49 e
example : tests check_67c369af68a3_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第四条（节选）　听证会由听证机构负责人主持；
事项与原文指定办理方
-/
def check_a407cbedce81_4 : Rule :=
  ⟨"听证会", "由听证机构负责人主持", .assignment⟩
theorem rule_a407cbedce81_4 (e : Evidence) :
    applyRule check_a407cbedce81_4 e = result check_a407cbedce81_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a407cbedce81_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a407cbedce81_4.response = .yes :=
  triggered_iff check_a407cbedce81_4 e
example : tests check_a407cbedce81_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十五条（节选）　产权分界点电源侧为供电设施，日常维护及管理责任由供电设施产权人承担；
事项与原文指定办理方
-/
def check_ceb74e470c72_15 : Rule :=
  ⟨"产权分界点电源侧为供电设施，日常维护及管理责任", "由供电设施产权人承担", .assignment⟩
theorem rule_ceb74e470c72_15 (e : Evidence) :
    applyRule check_ceb74e470c72_15 e = result check_ceb74e470c72_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ceb74e470c72_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ceb74e470c72_15.response = .yes :=
  triggered_iff check_ceb74e470c72_15 e
example : tests check_ceb74e470c72_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十四条（节选）　拖拉机、联合收割机免征号牌（含号牌架、固定封装置）费、行驶证费、登记证费、驾驶证费、安全技术检验费，所需经费由同级财政预算予以统筹安排。
事项与原文指定办理方
-/
def check_34baffc9cf3a_34 : Rule :=
  ⟨"拖拉机、联合收割机免征号牌（含号牌架、固定封装置）费、行驶证费、登记证费、驾驶证费、安全技术检验费，所需经费", "由同级财政预算予以统筹安排", .assignment⟩
theorem rule_34baffc9cf3a_34 (e : Evidence) :
    applyRule check_34baffc9cf3a_34 e = result check_34baffc9cf3a_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34baffc9cf3a_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34baffc9cf3a_34.response = .yes :=
  triggered_iff check_34baffc9cf3a_34 e
example : tests check_34baffc9cf3a_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第二十八条（节选）　本条例规定的行政处罚，分别由商务、文旅、体育、教育、人社、民政、卫生健康、交通运输、市场监管等部门按照省人民政府确定的执法分工实施。
事项与原文指定办理方
-/
def check_15dd48d27e6a_28 : Rule :=
  ⟨"本条例规定的行政处罚，分别", "由商务、文旅、体育、教育、人社、民政、卫生健康、交通运输、市场监管等部门按照省人民政府确定的执法分工实施", .assignment⟩
theorem rule_15dd48d27e6a_28 (e : Evidence) :
    applyRule check_15dd48d27e6a_28 e = result check_15dd48d27e6a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_15dd48d27e6a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_15dd48d27e6a_28.response = .yes :=
  triggered_iff check_15dd48d27e6a_28 e
example : tests check_15dd48d27e6a_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十九条（节选）　具体式样由省人民政府公安机关统一规定。
事项与原文指定办理方
-/
def check_861fa29a8974_29 : Rule :=
  ⟨"具体式样", "由省人民政府公安机关统一规定", .assignment⟩
theorem rule_861fa29a8974_29 (e : Evidence) :
    applyRule check_861fa29a8974_29 e = result check_861fa29a8974_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_861fa29a8974_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_861fa29a8974_29.response = .yes :=
  triggered_iff check_861fa29a8974_29 e
example : tests check_861fa29a8974_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十八条（节选）　对因工作失职，贻误如期实现义务教育规划和目标的地区，由上一级人民政府追究该地区人民政府主要负责人和有关人员的行政责任。
事项与原文指定办理方
-/
def check_8ea3a0226edc_38 : Rule :=
  ⟨"对因工作失职，贻误如期实现义务教育规划和目标的地区，", "由上一级人民政府追究该地区人民政府主要负责人和有关人员的行政责任", .assignment⟩
theorem rule_8ea3a0226edc_38 (e : Evidence) :
    applyRule check_8ea3a0226edc_38 e = result check_8ea3a0226edc_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ea3a0226edc_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ea3a0226edc_38.response = .yes :=
  triggered_iff check_8ea3a0226edc_38 e
example : tests check_8ea3a0226edc_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十二条（节选）　对违反指令性分配计划截留师范毕业生的用人单位，除责令退回毕业生外，由主管分配的的教育行政主管部门按每生处以一万元的罚款；
事项与原文指定办理方
-/
def check_8ea3a0226edc_42 : Rule :=
  ⟨"对违反指令性分配计划截留师范毕业生的用人单位，除责令退回毕业生外，", "由主管分配的的教育行政主管部门按每生处以一万元的罚款", .assignment⟩
theorem rule_8ea3a0226edc_42 (e : Evidence) :
    applyRule check_8ea3a0226edc_42 e = result check_8ea3a0226edc_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ea3a0226edc_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ea3a0226edc_42.response = .yes :=
  triggered_iff check_8ea3a0226edc_42 e
example : tests check_8ea3a0226edc_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十五条（节选）　侮辱、殴打教师，违反治安管理处罚条例的由公安机关依法处理；
事项与原文指定办理方
-/
def check_8ea3a0226edc_45 : Rule :=
  ⟨"侮辱、殴打教师，违反治安管理处罚条例的", "由公安机关依法处理", .assignment⟩
theorem rule_8ea3a0226edc_45 (e : Evidence) :
    applyRule check_8ea3a0226edc_45 e = result check_8ea3a0226edc_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ea3a0226edc_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ea3a0226edc_45.response = .yes :=
  triggered_iff check_8ea3a0226edc_45 e
example : tests check_8ea3a0226edc_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十五条（节选）　婚前医学检查人员的考核发证，由州、市（地区）以上卫生行政部门负责；
事项与原文指定办理方
-/
def check_27584b7c4922_25 : Rule :=
  ⟨"婚前医学检查人员的考核发证，", "由州、市（地区）以上卫生行政部门负责", .assignment⟩
theorem rule_27584b7c4922_25 (e : Evidence) :
    applyRule check_27584b7c4922_25 e = result check_27584b7c4922_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27584b7c4922_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27584b7c4922_25.response = .yes :=
  triggered_iff check_27584b7c4922_25 e
example : tests check_27584b7c4922_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第五十三条（节选）　对有关责任人员，由其所在单位或者上级主管机关给予处分；
事项与原文指定办理方
-/
def check_0c3c655e3f95_53 : Rule :=
  ⟨"对有关责任人员，", "由其所在单位或者上级主管机关给予处分", .assignment⟩
theorem rule_0c3c655e3f95_53 (e : Evidence) :
    applyRule check_0c3c655e3f95_53 e = result check_0c3c655e3f95_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c3c655e3f95_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c3c655e3f95_53.response = .yes :=
  triggered_iff check_0c3c655e3f95_53 e
example : tests check_0c3c655e3f95_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十四条（节选）　娱乐性游钓的具体管理办法由县级以上人民政府根据水生生物资源情况制定。
事项与原文指定办理方
-/
def check_390c586843c6_24 : Rule :=
  ⟨"娱乐性游钓的具体管理办法", "由县级以上人民政府根据水生生物资源情况制定", .assignment⟩
theorem rule_390c586843c6_24 (e : Evidence) :
    applyRule check_390c586843c6_24 e = result check_390c586843c6_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_390c586843c6_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_390c586843c6_24.response = .yes :=
  triggered_iff check_390c586843c6_24 e
example : tests check_390c586843c6_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第三十一条（节选）　如果职务相同，则保留得票最多的一人的职务，其他当选人由村民选举委员会宣布当选无效。
事项与原文指定办理方
-/
def check_6171613955d9_31 : Rule :=
  ⟨"如果职务相同，则保留得票最多的一人的职务，其他当选人", "由村民选举委员会宣布当选无效", .assignment⟩
theorem rule_6171613955d9_31 (e : Evidence) :
    applyRule check_6171613955d9_31 e = result check_6171613955d9_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6171613955d9_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6171613955d9_31.response = .yes :=
  triggered_iff check_6171613955d9_31 e
example : tests check_6171613955d9_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第二十三条（节选）　拒绝、阻碍市场监督管理部门工作人员依法履行职务，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理。
事项与原文指定办理方
-/
def check_bcf33b333e4e_23 : Rule :=
  ⟨"拒绝、阻碍市场监督管理部门工作人员依法履行职务，", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处理", .assignment⟩
theorem rule_bcf33b333e4e_23 (e : Evidence) :
    applyRule check_bcf33b333e4e_23 e = result check_bcf33b333e4e_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bcf33b333e4e_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bcf33b333e4e_23.response = .yes :=
  triggered_iff check_bcf33b333e4e_23 e
example : tests check_bcf33b333e4e_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五条（节选）　矿井地下部分、核电厂的消防工作，由其主管单位监督管理。
事项与原文指定办理方
-/
def check_94c68ecf1065_5 : Rule :=
  ⟨"矿井地下部分、核电厂的消防工作，", "由其主管单位监督管理", .assignment⟩
theorem rule_94c68ecf1065_5 (e : Evidence) :
    applyRule check_94c68ecf1065_5 e = result check_94c68ecf1065_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94c68ecf1065_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94c68ecf1065_5.response = .yes :=
  triggered_iff check_94c68ecf1065_5 e
example : tests check_94c68ecf1065_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十六条（节选）　特困人员供养标准，由市(州)人民政府根据当地居民上年度人均消费支出、疾病治疗、丧葬等所需要的费用制定，报省人民政府备案后公布。
事项与原文指定办理方
-/
def check_341d47226214_16 : Rule :=
  ⟨"特困人员供养标准，", "由市(州)人民政府根据当地居民上年度人均消费支出、疾病治疗、丧葬等所需要的费用制定，报省人民政府备案后公布", .assignment⟩
theorem rule_341d47226214_16 (e : Evidence) :
    applyRule check_341d47226214_16 e = result check_341d47226214_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_341d47226214_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_341d47226214_16.response = .yes :=
  triggered_iff check_341d47226214_16 e
example : tests check_341d47226214_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十七条（节选）　医疗救助标准，由县级以上人民政府按照经济社会发展水平和医疗救助资金情况确定、公布，并根据当地社会经济发展水平适时调整。
事项与原文指定办理方
-/
def check_341d47226214_27 : Rule :=
  ⟨"医疗救助标准，", "由县级以上人民政府按照经济社会发展水平和医疗救助资金情况确定、公布，并根据当地社会经济发展水平适时调整", .assignment⟩
theorem rule_341d47226214_27 (e : Evidence) :
    applyRule check_341d47226214_27 e = result check_341d47226214_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_341d47226214_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_341d47226214_27.response = .yes :=
  triggered_iff check_341d47226214_27 e
example : tests check_341d47226214_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十三条（节选）　对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
事项与原文指定办理方
-/
def check_2072d20e77dd_43 : Rule :=
  ⟨"对直接负责的主管人员和其他直接责任人员，", "由任免机关或者监察机关依法给予处分", .assignment⟩
theorem rule_2072d20e77dd_43 (e : Evidence) :
    applyRule check_2072d20e77dd_43 e = result check_2072d20e77dd_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2072d20e77dd_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2072d20e77dd_43.response = .yes :=
  triggered_iff check_2072d20e77dd_43 e
example : tests check_2072d20e77dd_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第九条（节选）　生态保护补偿办法，由省人民政府制定。
事项与原文指定办理方
-/
def check_45366ff3a45e_9 : Rule :=
  ⟨"生态保护补偿办法，", "由省人民政府制定", .assignment⟩
theorem rule_45366ff3a45e_9 (e : Evidence) :
    applyRule check_45366ff3a45e_9 e = result check_45366ff3a45e_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45366ff3a45e_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45366ff3a45e_9.response = .yes :=
  triggered_iff check_45366ff3a45e_9 e
example : tests check_45366ff3a45e_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百二十一条（节选）　道路两侧及隔离带上种植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，由公安机关交通管理部门责令行为人排除妨碍；
事项与原文指定办理方
-/
def check_00d78b626194_121 : Rule :=
  ⟨"道路两侧及隔离带上种植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，", "由公安机关交通管理部门责令行为人排除妨碍", .assignment⟩
theorem rule_00d78b626194_121 (e : Evidence) :
    applyRule check_00d78b626194_121 e = result check_00d78b626194_121.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00d78b626194_121.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00d78b626194_121.response = .yes :=
  triggered_iff check_00d78b626194_121 e
example : tests check_00d78b626194_121 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二十一条（节选）　集体协商主要采取协商会议的形式，会议召集人由双方首席协商代表轮流担任。
事项与原文指定办理方
-/
def check_b260650b176f_21 : Rule :=
  ⟨"集体协商主要采取协商会议的形式，会议召集人", "由双方首席协商代表轮流担任", .assignment⟩
theorem rule_b260650b176f_21 (e : Evidence) :
    applyRule check_b260650b176f_21 e = result check_b260650b176f_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b260650b176f_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b260650b176f_21.response = .yes :=
  triggered_iff check_b260650b176f_21 e
example : tests check_b260650b176f_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
