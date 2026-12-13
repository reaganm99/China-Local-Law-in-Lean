import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二十一条（节选）　违反本条例规定，依照有关法律、法规应当予以行政处罚的，由度假区管委会及其所属行政管理机构和其他有关行政管理机构按照各自职权依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_12f93dcd5b03_21 : Rule :=
  ⟨"违反本条例规定，依照有关法律、法规应当予以行政处罚的", "由度假区管委会及其所属行政管理机构和其他有关行政管理机构按照各自职权依法处罚", .impose⟩
theorem rule_12f93dcd5b03_21 (e : Evidence) :
    inspectCase check_12f93dcd5b03_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12f93dcd5b03_21.situation = .yes ∧ e.responseScope check_12f93dcd5b03_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12f93dcd5b03_21.branch e = .yes ∧
    e.record check_12f93dcd5b03_21.branch check_12f93dcd5b03_21.response = .yes :=
  documented_iff check_12f93dcd5b03_21 e
example : tests check_12f93dcd5b03_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十七条（节选）　保税区内的单位和个人违反有关法律、法规应当给予行政处罚的，由保税区管委会所属行政管理机构和其他有关行政管理机构按照各自职权依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c92b2b524862_17 : Rule :=
  ⟨"保税区内的单位和个人违反有关法律、法规应当给予行政处罚的", "由保税区管委会所属行政管理机构和其他有关行政管理机构按照各自职权依法处罚", .impose⟩
theorem rule_c92b2b524862_17 (e : Evidence) :
    inspectCase check_c92b2b524862_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c92b2b524862_17.situation = .yes ∧ e.responseScope check_c92b2b524862_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c92b2b524862_17.branch e = .yes ∧
    e.record check_c92b2b524862_17.branch check_c92b2b524862_17.response = .yes :=
  documented_iff check_c92b2b524862_17 e
example : tests check_c92b2b524862_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十八条（节选）　违反本条例规定，依照国家有关法律、法规应当给予行政处罚的，由高新区管理委员会及所属职能机构和其他有关行政管理机构按照各自职权依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_97021d2cfcef_38 : Rule :=
  ⟨"违反本条例规定，依照国家有关法律、法规应当给予行政处罚的", "由高新区管理委员会及所属职能机构和其他有关行政管理机构按照各自职权依法处罚", .impose⟩
theorem rule_97021d2cfcef_38 (e : Evidence) :
    inspectCase check_97021d2cfcef_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97021d2cfcef_38.situation = .yes ∧ e.responseScope check_97021d2cfcef_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97021d2cfcef_38.branch e = .yes ∧
    e.record check_97021d2cfcef_38.branch check_97021d2cfcef_38.response = .yes :=
  documented_iff check_97021d2cfcef_38 e
example : tests check_97021d2cfcef_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四十二条（节选）　违反本条例第十一条规定，企业违法降低协商代表工资以及其他待遇，未经本人同意调整工作岗位，拒绝劳动合同期限自动延长的，人力资源和社会保障主管部门应当责令企业限期改正；
明示条件分句·责令事项及前提核对
-/
def check_724d51797d69_42 : Rule :=
  ⟨"违反本条例第十一条规定，企业违法降低协商代表工资以及其他待遇，未经本人同意调整工作岗位，拒绝劳动合同期限自动延长的", "人力资源和社会保障主管部门应当责令企业限期改正", .rectify⟩
theorem rule_724d51797d69_42 (e : Evidence) :
    inspectCase check_724d51797d69_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_724d51797d69_42.situation = .yes ∧ e.responseScope check_724d51797d69_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_724d51797d69_42.branch e = .yes ∧
    e.record check_724d51797d69_42.branch check_724d51797d69_42.response = .yes :=
  documented_iff check_724d51797d69_42 e
example : tests check_724d51797d69_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十七条（节选）　负有保密义务的企业员工违反本条例规定，未遵守技术秘密保密制度，违反保密协议、竞业限制协议等约定造成企业经济损失的，应当依法承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_5bdcca577067_17 : Rule :=
  ⟨"负有保密义务的企业员工违反本条例规定，未遵守技术秘密保密制度，违反保密协议、竞业限制协议等约定造成企业经济损失的", "应当依法承担法律责任", .liability⟩
theorem rule_5bdcca577067_17 (e : Evidence) :
    inspectCase check_5bdcca577067_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bdcca577067_17.situation = .yes ∧ e.responseScope check_5bdcca577067_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bdcca577067_17.branch e = .yes ∧
    e.record check_5bdcca577067_17.branch check_5bdcca577067_17.response = .yes :=
  documented_iff check_5bdcca577067_17 e
example : tests check_5bdcca577067_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第二十二条（节选）　辅警履行职责时，对公民、法人或者其他组织合法权益造成损害的，由其所在公安机关依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_8a100655474b_22 : Rule :=
  ⟨"辅警履行职责时，对公民、法人或者其他组织合法权益造成损害的", "由其所在公安机关依法承担赔偿责任", .compensate⟩
theorem rule_8a100655474b_22 (e : Evidence) :
    inspectCase check_8a100655474b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a100655474b_22.situation = .yes ∧ e.responseScope check_8a100655474b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a100655474b_22.branch e = .yes ∧
    e.record check_8a100655474b_22.branch check_8a100655474b_22.response = .yes :=
  documented_iff check_8a100655474b_22 e
example : tests check_8a100655474b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第五十条（节选）　违反本条例第二十六条第一款规定，拒绝将受害人送诊的，由公安机关处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7b35da58f37a_50 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，拒绝将受害人送诊的", "由公安机关处二千元罚款", .impose⟩
theorem rule_7b35da58f37a_50 (e : Evidence) :
    inspectCase check_7b35da58f37a_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b35da58f37a_50.situation = .yes ∧ e.responseScope check_7b35da58f37a_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b35da58f37a_50.branch e = .yes ∧
    e.record check_7b35da58f37a_50.branch check_7b35da58f37a_50.response = .yes :=
  documented_iff check_7b35da58f37a_50 e
example : tests check_7b35da58f37a_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第四十四条（节选）　违反本条例规定，出租汽车驾驶员服务质量考评连续两年不合格的，由原许可单位吊销其从业资格证。
明示条件分句·处罚条件及认定核对
-/
def check_3235b669d0ec_44 : Rule :=
  ⟨"违反本条例规定，出租汽车驾驶员服务质量考评连续两年不合格的", "由原许可单位吊销其从业资格证", .impose⟩
theorem rule_3235b669d0ec_44 (e : Evidence) :
    inspectCase check_3235b669d0ec_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3235b669d0ec_44.situation = .yes ∧ e.responseScope check_3235b669d0ec_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3235b669d0ec_44.branch e = .yes ∧
    e.record check_3235b669d0ec_44.branch check_3235b669d0ec_44.response = .yes :=
  documented_iff check_3235b669d0ec_44 e
example : tests check_3235b669d0ec_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十七条（节选）　违反本条例第十六条第一款规定，构成违反治安管理行为的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_17b46ae77474_27 : Rule :=
  ⟨"违反本条例第十六条第一款规定，构成违反治安管理行为的", "由公安机关依法处罚", .impose⟩
theorem rule_17b46ae77474_27 (e : Evidence) :
    inspectCase check_17b46ae77474_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_17b46ae77474_27.situation = .yes ∧ e.responseScope check_17b46ae77474_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_17b46ae77474_27.branch e = .yes ∧
    e.record check_17b46ae77474_27.branch check_17b46ae77474_27.response = .yes :=
  documented_iff check_17b46ae77474_27 e
example : tests check_17b46ae77474_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第五十条（节选）　违反本条例第二十一条第三款规定，房屋装修施工产生噪声、粉尘、臭气等污染，妨碍他人正常生活、学习和工作或者影响他人正常休息的，由房屋所在地县（市）区住房和城乡建设行政主管部门和公安、环保等其他有关行政管理部门依照环境噪声污染防治、大气污染防治等相关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_2106932b6914_50 : Rule :=
  ⟨"违反本条例第二十一条第三款规定，房屋装修施工产生噪声、粉尘、臭气等污染，妨碍他人正常生活、学习和工作或者影响他人正常休息的", "由房屋所在地县（市）区住房和城乡建设行政主管部门和公安、环保等其他有关行政管理部门依照环境噪声污染防治、大气污染防治等相关法律、法规的规定处理", .refer⟩
theorem rule_2106932b6914_50 (e : Evidence) :
    inspectCase check_2106932b6914_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2106932b6914_50.situation = .yes ∧ e.responseScope check_2106932b6914_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2106932b6914_50.branch e = .yes ∧
    e.record check_2106932b6914_50.branch check_2106932b6914_50.response = .yes :=
  documented_iff check_2106932b6914_50 e
example : tests check_2106932b6914_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十五条（节选）　违反本条例第三十三条、第三十四条规定，擅自砍伐、迁移树木，或者未按照规定补植树木、采取其他补救措施的，由城市绿化行政主管部门责令停止违法行为，可以处树木价值一至五倍罚款；
明示条件分句·处罚条件及认定核对
-/
def check_ff74d3ef57ae_45 : Rule :=
  ⟨"违反本条例第三十三条、第三十四条规定，擅自砍伐、迁移树木，或者未按照规定补植树木、采取其他补救措施的", "由城市绿化行政主管部门责令停止违法行为，可以处树木价值一至五倍罚款", .impose⟩
theorem rule_ff74d3ef57ae_45 (e : Evidence) :
    inspectCase check_ff74d3ef57ae_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff74d3ef57ae_45.situation = .yes ∧ e.responseScope check_ff74d3ef57ae_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff74d3ef57ae_45.branch e = .yes ∧
    e.record check_ff74d3ef57ae_45.branch check_ff74d3ef57ae_45.response = .yes :=
  documented_iff check_ff74d3ef57ae_45 e
example : tests check_ff74d3ef57ae_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十三条（节选）　发生学校安全事故,造成学校财产损失的，由有过错的当事人依法承担相应的责任。
明示条件分句·追责前提及认定核对
-/
def check_d0bbd11e06a9_33 : Rule :=
  ⟨"发生学校安全事故,造成学校财产损失的", "由有过错的当事人依法承担相应的责任", .liability⟩
theorem rule_d0bbd11e06a9_33 (e : Evidence) :
    inspectCase check_d0bbd11e06a9_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0bbd11e06a9_33.situation = .yes ∧ e.responseScope check_d0bbd11e06a9_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0bbd11e06a9_33.branch e = .yes ∧
    e.record check_d0bbd11e06a9_33.branch check_d0bbd11e06a9_33.response = .yes :=
  documented_iff check_d0bbd11e06a9_33 e
example : tests check_d0bbd11e06a9_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第五十二条（节选）　构成违反治安管理等行为的，依照《中华人民共和国治安管理处罚法》等法律、法规的规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_1c9aab94460e_52 : Rule :=
  ⟨"构成违反治安管理等行为的", "依照《中华人民共和国治安管理处罚法》等法律、法规的规定予以处理", .refer⟩
theorem rule_1c9aab94460e_52 (e : Evidence) :
    inspectCase check_1c9aab94460e_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c9aab94460e_52.situation = .yes ∧ e.responseScope check_1c9aab94460e_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c9aab94460e_52.branch e = .yes ∧
    e.record check_1c9aab94460e_52.branch check_1c9aab94460e_52.response = .yes :=
  documented_iff check_1c9aab94460e_52 e
example : tests check_1c9aab94460e_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第三十七条（节选）　违反本条例第十条第一项规定，在行驶的车辆内向外抛掷物品，属驾驶人行为的，由公安机关交通管理部门处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c76c2ac3b521_37 : Rule :=
  ⟨"违反本条例第十条第一项规定，在行驶的车辆内向外抛掷物品，属驾驶人行为的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_c76c2ac3b521_37 (e : Evidence) :
    inspectCase check_c76c2ac3b521_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c76c2ac3b521_37.situation = .yes ∧ e.responseScope check_c76c2ac3b521_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c76c2ac3b521_37.branch e = .yes ∧
    e.record check_c76c2ac3b521_37.branch check_c76c2ac3b521_37.response = .yes :=
  documented_iff check_c76c2ac3b521_37 e
example : tests check_c76c2ac3b521_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十六条（节选）　对拒绝、阻碍水行政主管部门和其他有关主管部门及其工作人员依法执行公务,辱骂殴打执法人员的，由公安机关按照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_684860845023_36 : Rule :=
  ⟨"对拒绝、阻碍水行政主管部门和其他有关主管部门及其工作人员依法执行公务,辱骂殴打执法人员的", "由公安机关按照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_684860845023_36 (e : Evidence) :
    inspectCase check_684860845023_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_684860845023_36.situation = .yes ∧ e.responseScope check_684860845023_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_684860845023_36.branch e = .yes ∧
    e.record check_684860845023_36.branch check_684860845023_36.response = .yes :=
  documented_iff check_684860845023_36 e
example : tests check_684860845023_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第三十四条（节选）　违反本规定第二十四条规定，在本市道路上行驶的机动车排放明显可见黑烟的，由公安机关交通管理部门责令停车检查，并依照法律、法规的规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_2acdb610d04e_34 : Rule :=
  ⟨"违反本规定第二十四条规定，在本市道路上行驶的机动车排放明显可见黑烟的", "由公安机关交通管理部门责令停车检查，并依照法律、法规的规定予以处理", .refer⟩
theorem rule_2acdb610d04e_34 (e : Evidence) :
    inspectCase check_2acdb610d04e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2acdb610d04e_34.situation = .yes ∧ e.responseScope check_2acdb610d04e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2acdb610d04e_34.branch e = .yes ∧
    e.record check_2acdb610d04e_34.branch check_2acdb610d04e_34.response = .yes :=
  documented_iff check_2acdb610d04e_34 e
example : tests check_2acdb610d04e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四十九条（节选）　卫生、公安等有关行政部门有玩忽职守、徇私舞弊、滥用职权等违法行为的，由本级人民政府或者其上级行政主管部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_37398e1d1bef_49 : Rule :=
  ⟨"卫生、公安等有关行政部门有玩忽职守、徇私舞弊、滥用职权等违法行为的", "由本级人民政府或者其上级行政主管部门责令改正", .rectify⟩
theorem rule_37398e1d1bef_49 (e : Evidence) :
    inspectCase check_37398e1d1bef_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37398e1d1bef_49.situation = .yes ∧ e.responseScope check_37398e1d1bef_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37398e1d1bef_49.branch e = .yes ∧
    e.record check_37398e1d1bef_49.branch check_37398e1d1bef_49.response = .yes :=
  documented_iff check_37398e1d1bef_49 e
example : tests check_37398e1d1bef_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
