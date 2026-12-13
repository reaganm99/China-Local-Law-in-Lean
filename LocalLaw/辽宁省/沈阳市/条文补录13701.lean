import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十二条（节选）　适龄儿童、少年的父母或者其他法定监护人违反本条例第十二条规定，无正当理由未送适龄儿童、少年入学接受义务教育的，由区、县（市）教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_2f77d31f0e78_32 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人违反本条例第十二条规定，无正当理由未送适龄儿童、少年入学接受义务教育的", "由区、县（市）教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_2f77d31f0e78_32 (e : Evidence) :
    inspectCase check_2f77d31f0e78_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f77d31f0e78_32.situation = .yes ∧ e.responseScope check_2f77d31f0e78_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f77d31f0e78_32.branch e = .yes ∧
    e.record check_2f77d31f0e78_32.branch check_2f77d31f0e78_32.response = .yes :=
  documented_iff check_2f77d31f0e78_32 e
example : tests check_2f77d31f0e78_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第四十一条（节选）　国家机关工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_6ea5e7686920_41 : Rule :=
  ⟨"国家机关工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6ea5e7686920_41 (e : Evidence) :
    inspectCase check_6ea5e7686920_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ea5e7686920_41.situation = .yes ∧ e.responseScope check_6ea5e7686920_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ea5e7686920_41.branch e = .yes ∧
    e.record check_6ea5e7686920_41.branch check_6ea5e7686920_41.response = .yes :=
  documented_iff check_6ea5e7686920_41 e
example : tests check_6ea5e7686920_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十四条（节选）　违反本条例第十八条第二款规定的，责令其改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3bf5821a4a0a_24 : Rule :=
  ⟨"违反本条例第十八条第二款规定的", "责令其改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_3bf5821a4a0a_24 (e : Evidence) :
    inspectCase check_3bf5821a4a0a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bf5821a4a0a_24.situation = .yes ∧ e.responseScope check_3bf5821a4a0a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bf5821a4a0a_24.branch e = .yes ∧
    e.record check_3bf5821a4a0a_24.branch check_3bf5821a4a0a_24.response = .yes :=
  documented_iff check_3bf5821a4a0a_24 e
example : tests check_3bf5821a4a0a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十二条（节选）　城乡规划主管部门违反法律、法规规定编制、审批、修改城乡规划，审批建设项目或者进行规划核实的，由同级人民政府或者上级城乡规划主管部门责令其撤销或者直接予以撤销，并通报批评，责令限期整改；对有关负责人和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3b41a35a9a30_32 : Rule :=
  ⟨"城乡规划主管部门违反法律、法规规定编制、审批、修改城乡规划，审批建设项目或者进行规划核实的", "由同级人民政府或者上级城乡规划主管部门责令其撤销或者直接予以撤销，并通报批评，责令限期整改", .rectify⟩
theorem rule_3b41a35a9a30_32 (e : Evidence) :
    inspectCase check_3b41a35a9a30_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b41a35a9a30_32.situation = .yes ∧ e.responseScope check_3b41a35a9a30_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b41a35a9a30_32.branch e = .yes ∧
    e.record check_3b41a35a9a30_32.branch check_3b41a35a9a30_32.response = .yes :=
  documented_iff check_3b41a35a9a30_32 e
example : tests check_3b41a35a9a30_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四十二条（节选）　违反本条例规定，侵占公共汽车客运设施用地或者擅自改变土地用途的，由规划国土部门依法给予处罚。
处罚条件及认定核对
-/
def check_d2495461dbe2_42 : Rule :=
  ⟨"违反本条例规定，侵占公共汽车客运设施用地或者擅自改变土地用途的", "由规划国土部门依法给予处罚", .impose⟩
theorem rule_d2495461dbe2_42 (e : Evidence) :
    inspectCase check_d2495461dbe2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2495461dbe2_42.situation = .yes ∧ e.responseScope check_d2495461dbe2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2495461dbe2_42.branch e = .yes ∧
    e.record check_d2495461dbe2_42.branch check_d2495461dbe2_42.response = .yes :=
  documented_iff check_d2495461dbe2_42 e
example : tests check_d2495461dbe2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四十六条（节选）　（二）未按照公共交通管理机构确定的运营方案组织运营的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；情节特别严重的，取消公共汽车客运线路经营权。
处罚条件及认定核对
-/
def check_d2495461dbe2_46 : Rule :=
  ⟨"（二）未按照公共交通管理机构确定的运营方案组织运营的", "处五千元以上一万元以下罚款", .impose⟩
theorem rule_d2495461dbe2_46 (e : Evidence) :
    inspectCase check_d2495461dbe2_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2495461dbe2_46.situation = .yes ∧ e.responseScope check_d2495461dbe2_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2495461dbe2_46.branch e = .yes ∧
    e.record check_d2495461dbe2_46.branch check_d2495461dbe2_46.response = .yes :=
  documented_iff check_d2495461dbe2_46 e
example : tests check_d2495461dbe2_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六十九条（节选）　对违反本条例规定的其他行为，法律、法规有处罚规定的，依照有关法律、法规的规定处理。
处理依据转引核对
-/
def check_2f130a0cf90e_69 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规有处罚规定的", "依照有关法律、法规的规定处理", .refer⟩
theorem rule_2f130a0cf90e_69 (e : Evidence) :
    inspectCase check_2f130a0cf90e_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f130a0cf90e_69.situation = .yes ∧ e.responseScope check_2f130a0cf90e_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f130a0cf90e_69.branch e = .yes ∧
    e.record check_2f130a0cf90e_69.branch check_2f130a0cf90e_69.response = .yes :=
  documented_iff check_2f130a0cf90e_69 e
example : tests check_2f130a0cf90e_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三十五条（节选）　违反本条例第十二条规定，新建、改建、扩建的城市排水工程，建设单位未按照有关规定组织有关部门进行验收，擅自投入使用的，按照管理权限，由市或者区城市建设管理部门责令其限期整改，并处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_e391dbe112de_35 : Rule :=
  ⟨"违反本条例第十二条规定，新建、改建、扩建的城市排水工程，建设单位未按照有关规定组织有关部门进行验收，擅自投入使用的", "按照管理权限，由市或者区城市建设管理部门责令其限期整改，并处工程合同价款百分之二以上百分之四以下的罚款", .rectify⟩
theorem rule_e391dbe112de_35 (e : Evidence) :
    inspectCase check_e391dbe112de_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e391dbe112de_35.situation = .yes ∧ e.responseScope check_e391dbe112de_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e391dbe112de_35.branch e = .yes ∧
    e.record check_e391dbe112de_35.branch check_e391dbe112de_35.response = .yes :=
  documented_iff check_e391dbe112de_35 e
example : tests check_e391dbe112de_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十三条（节选）　违反本条例第二十九条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行的，由市政设施主管部门责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款；致使通行的人员、车辆及其他财产遭受损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_2429ea763ce3_43 : Rule :=
  ⟨"违反本条例第二十九条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行的", "由市政设施主管部门责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款", .rectify⟩
theorem rule_2429ea763ce3_43 (e : Evidence) :
    inspectCase check_2429ea763ce3_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2429ea763ce3_43.situation = .yes ∧ e.responseScope check_2429ea763ce3_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2429ea763ce3_43.branch e = .yes ∧
    e.record check_2429ea763ce3_43.branch check_2429ea763ce3_43.response = .yes :=
  documented_iff check_2429ea763ce3_43 e
example : tests check_2429ea763ce3_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十七条（节选）　违反本条例规定的其他行为，由工商、价格、建设、规划、房产、城市管理综合执法等主管部门依据有关的法律、法规予以处罚。
处罚条件及认定核对
-/
def check_2429ea763ce3_47 : Rule :=
  ⟨"违反本条例规定的其他行为", "由工商、价格、建设、规划、房产、城市管理综合执法等主管部门依据有关的法律、法规予以处罚", .impose⟩
theorem rule_2429ea763ce3_47 (e : Evidence) :
    inspectCase check_2429ea763ce3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2429ea763ce3_47.situation = .yes ∧ e.responseScope check_2429ea763ce3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2429ea763ce3_47.branch e = .yes ∧
    e.record check_2429ea763ce3_47.branch check_2429ea763ce3_47.response = .yes :=
  documented_iff check_2429ea763ce3_47 e
example : tests check_2429ea763ce3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十四条（节选）　违反本条例第十五条第二款、第三款规定，建设项目附属的绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由市或者区、县（市）城市绿化主管部门责令停止施工、限期改正或者采取其他补救措施。
责令事项及前提核对
-/
def check_a1efe5e31b9a_44 : Rule :=
  ⟨"违反本条例第十五条第二款、第三款规定，建设项目附属的绿化工程设计方案，未经批准或者未按照批准的设计方案施工的", "由市或者区、县（市）城市绿化主管部门责令停止施工、限期改正或者采取其他补救措施", .rectify⟩
theorem rule_a1efe5e31b9a_44 (e : Evidence) :
    inspectCase check_a1efe5e31b9a_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1efe5e31b9a_44.situation = .yes ∧ e.responseScope check_a1efe5e31b9a_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1efe5e31b9a_44.branch e = .yes ∧
    e.record check_a1efe5e31b9a_44.branch check_a1efe5e31b9a_44.response = .yes :=
  documented_iff check_a1efe5e31b9a_44 e
example : tests check_a1efe5e31b9a_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十九条（节选）　对违反本条例的直接责任人员或者单位负责人，可以由其所在单位或者上级主管机关给予行政处分。
处分对象及认定核对
-/
def check_a1efe5e31b9a_49 : Rule :=
  ⟨"对违反本条例的直接责任人员或者单位负责人", "可以由其所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_a1efe5e31b9a_49 (e : Evidence) :
    inspectCase check_a1efe5e31b9a_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1efe5e31b9a_49.situation = .yes ∧ e.responseScope check_a1efe5e31b9a_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1efe5e31b9a_49.branch e = .yes ∧
    e.record check_a1efe5e31b9a_49.branch check_a1efe5e31b9a_49.response = .yes :=
  documented_iff check_a1efe5e31b9a_49 e
example : tests check_a1efe5e31b9a_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十九条（节选）　对违反本条例规定的其他行为，法律、法规有处罚规定的，依照有关法律、法规的规定处理。
处理依据转引核对
-/
def check_8c80b917b285_39 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规有处罚规定的", "依照有关法律、法规的规定处理", .refer⟩
theorem rule_8c80b917b285_39 (e : Evidence) :
    inspectCase check_8c80b917b285_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c80b917b285_39.situation = .yes ∧ e.responseScope check_8c80b917b285_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c80b917b285_39.branch e = .yes ∧
    e.record check_8c80b917b285_39.branch check_8c80b917b285_39.response = .yes :=
  documented_iff check_8c80b917b285_39 e
example : tests check_8c80b917b285_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十条（节选）　违反本条例，造成档案损失的，由市或者区、县档案行政管理部门根据档案的价值和数量，责令赔偿损失。
责令事项及前提核对
-/
def check_f70145dd7620_30 : Rule :=
  ⟨"违反本条例，造成档案损失的", "由市或者区、县档案行政管理部门根据档案的价值和数量，责令赔偿损失", .rectify⟩
theorem rule_f70145dd7620_30 (e : Evidence) :
    inspectCase check_f70145dd7620_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f70145dd7620_30.situation = .yes ∧ e.responseScope check_f70145dd7620_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f70145dd7620_30.branch e = .yes ∧
    e.record check_f70145dd7620_30.branch check_f70145dd7620_30.response = .yes :=
  documented_iff check_f70145dd7620_30 e
example : tests check_f70145dd7620_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第六十三条（节选）　市和区、县（市）人民政府及其负有水污染防治监督管理职责部门的工作人员徇私舞弊、滥用职权、玩忽职守，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_f52b376657da_63 : Rule :=
  ⟨"市和区、县（市）人民政府及其负有水污染防治监督管理职责部门的工作人员徇私舞弊、滥用职权、玩忽职守，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f52b376657da_63 (e : Evidence) :
    inspectCase check_f52b376657da_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f52b376657da_63.situation = .yes ∧ e.responseScope check_f52b376657da_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f52b376657da_63.branch e = .yes ∧
    e.record check_f52b376657da_63.branch check_f52b376657da_63.response = .yes :=
  documented_iff check_f52b376657da_63 e
example : tests check_f52b376657da_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第三十二条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，依照有关法律、法规的规定处理。
处理依据转引核对
-/
def check_72b2a6ac4a80_32 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规已有处罚规定的", "依照有关法律、法规的规定处理", .refer⟩
theorem rule_72b2a6ac4a80_32 (e : Evidence) :
    inspectCase check_72b2a6ac4a80_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72b2a6ac4a80_32.situation = .yes ∧ e.responseScope check_72b2a6ac4a80_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72b2a6ac4a80_32.branch e = .yes ∧
    e.record check_72b2a6ac4a80_32.branch check_72b2a6ac4a80_32.response = .yes :=
  documented_iff check_72b2a6ac4a80_32 e
example : tests check_72b2a6ac4a80_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第三十条（节选）　业主大会、业主委员会作出的决定违反法律法规的，区、县（市）房产主管部门或者街道办事处、乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_81d0ef21968e_30 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律法规的", "区、县（市）房产主管部门或者街道办事处、乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_81d0ef21968e_30 (e : Evidence) :
    inspectCase check_81d0ef21968e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81d0ef21968e_30.situation = .yes ∧ e.responseScope check_81d0ef21968e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81d0ef21968e_30.branch e = .yes ∧
    e.record check_81d0ef21968e_30.branch check_81d0ef21968e_30.response = .yes :=
  documented_iff check_81d0ef21968e_30 e
example : tests check_81d0ef21968e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第三十二条（节选）　对违反本条例规定的其他行为，法律、法规有处罚规定的，依照有关法律、法规的规定处理。
处理依据转引核对
-/
def check_06c0477e609c_32 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规有处罚规定的", "依照有关法律、法规的规定处理", .refer⟩
theorem rule_06c0477e609c_32 (e : Evidence) :
    inspectCase check_06c0477e609c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06c0477e609c_32.situation = .yes ∧ e.responseScope check_06c0477e609c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06c0477e609c_32.branch e = .yes ∧
    e.record check_06c0477e609c_32.branch check_06c0477e609c_32.response = .yes :=
  documented_iff check_06c0477e609c_32 e
example : tests check_06c0477e609c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十八条（节选）　违反本条例第二十三条第二款规定，毁损或者擅自变动耕地质量监测点的设施或者标志的，由市或者区、县（市）农业农村主管部门责令限期修复或者恢复原状；造成损失的，依法予以赔偿。
责令事项及前提核对
-/
def check_cc8bf1ee6755_28 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，毁损或者擅自变动耕地质量监测点的设施或者标志的", "由市或者区、县（市）农业农村主管部门责令限期修复或者恢复原状", .rectify⟩
theorem rule_cc8bf1ee6755_28 (e : Evidence) :
    inspectCase check_cc8bf1ee6755_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc8bf1ee6755_28.situation = .yes ∧ e.responseScope check_cc8bf1ee6755_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc8bf1ee6755_28.branch e = .yes ∧
    e.record check_cc8bf1ee6755_28.branch check_cc8bf1ee6755_28.response = .yes :=
  documented_iff check_cc8bf1ee6755_28 e
example : tests check_cc8bf1ee6755_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十九条（节选）　从事耕地质量保护和监督管理的工作人员，在耕地质量保护工作中，玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_cc8bf1ee6755_29 : Rule :=
  ⟨"从事耕地质量保护和监督管理的工作人员，在耕地质量保护工作中，玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cc8bf1ee6755_29 (e : Evidence) :
    inspectCase check_cc8bf1ee6755_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc8bf1ee6755_29.situation = .yes ∧ e.responseScope check_cc8bf1ee6755_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc8bf1ee6755_29.branch e = .yes ∧
    e.record check_cc8bf1ee6755_29.branch check_cc8bf1ee6755_29.response = .yes :=
  documented_iff check_cc8bf1ee6755_29 e
example : tests check_cc8bf1ee6755_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
