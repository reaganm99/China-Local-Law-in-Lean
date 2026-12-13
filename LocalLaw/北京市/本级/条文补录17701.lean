import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十九条（节选）　人民法院执行案件需要查找被执行人或者被执行人的法定代表人、主要负责人、影响债务履行的直接责任人员、实际控制人等人员，或者被执行人车辆的，可以向公安机关提出协助查找需求，公安机关应当予以配合。
相邻行为分别核对可选行为与义务
-/
def check_00d0640f5c72_89 : Rule :=
  ⟨⟨"人民法院执行案件需要查找被执行人或者被执行人的法定代表人、主要负责人、影响债务履行的直接责任人员、实际控制人等人员，或者被执行人车辆的，", .option, "向公安机关提出协助查找需求"⟩, ⟨"公安机关", .duty, "予以配合"⟩⟩
theorem rule_00d0640f5c72_89 (a b : Evidence) :
    review check_00d0640f5c72_89 a b =
      (interpret check_00d0640f5c72_89.first.mode .yes, interpret check_00d0640f5c72_89.second.mode .yes) ↔
      (a.applies check_00d0640f5c72_89.first = .yes ∧ a.occurrence check_00d0640f5c72_89.first = .yes) ∧
      (b.applies check_00d0640f5c72_89.second = .yes ∧ b.occurrence check_00d0640f5c72_89.second = .yes) :=
  review_iff check_00d0640f5c72_89 a b
example : tests check_00d0640f5c72_89 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十五条（节选）　市地方金融监督管理部门可以根据业务特点和风险情况，对地方金融组织业务创新实施包容审慎监督管理，可以为创新型金融产品、服务、业务模式提供安全、可控的小范围内部测试环境。
相邻行为分别核对可选行为与可选行为
-/
def check_29dd9e4fd8af_25 : Rule :=
  ⟨⟨"市地方金融监督管理部门", .option, "根据业务特点和风险情况，对地方金融组织业务创新实施包容审慎监督管理"⟩, ⟨"", .option, "为创新型金融产品、服务、业务模式提供安全、可控的小范围内部测试环境"⟩⟩
theorem rule_29dd9e4fd8af_25 (a b : Evidence) :
    review check_29dd9e4fd8af_25 a b =
      (interpret check_29dd9e4fd8af_25.first.mode .yes, interpret check_29dd9e4fd8af_25.second.mode .yes) ↔
      (a.applies check_29dd9e4fd8af_25.first = .yes ∧ a.occurrence check_29dd9e4fd8af_25.first = .yes) ∧
      (b.applies check_29dd9e4fd8af_25.second = .yes ∧ b.occurrence check_29dd9e4fd8af_25.second = .yes) :=
  review_iff check_29dd9e4fd8af_25 a b
example : tests check_29dd9e4fd8af_25 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十八条（节选）　对于违反城市更新有关规定的行为，任何单位和个人有权向市、区人民政府及其有关部门投诉、举报，市、区人民政府及其有关部门应当按照规定及时核实处理。
相邻行为分别核对权利与义务
-/
def check_491eeed24ef3_58 : Rule :=
  ⟨⟨"对于违反城市更新有关规定的行为，任何单位和个人", .right, "向市、区人民政府及其有关部门投诉、举报"⟩, ⟨"市、区人民政府及其有关部门", .duty, "按照规定及时核实处理"⟩⟩
theorem rule_491eeed24ef3_58 (a b : Evidence) :
    review check_491eeed24ef3_58 a b =
      (interpret check_491eeed24ef3_58.first.mode .yes, interpret check_491eeed24ef3_58.second.mode .yes) ↔
      (a.applies check_491eeed24ef3_58.first = .yes ∧ a.occurrence check_491eeed24ef3_58.first = .yes) ∧
      (b.applies check_491eeed24ef3_58.second = .yes ∧ b.occurrence check_491eeed24ef3_58.second = .yes) :=
  review_iff check_491eeed24ef3_58 a b
example : tests check_491eeed24ef3_58 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十七条（节选）　环境保护行政主管部门可以在机动车停放地，对在用机动车排放污染进行检查和检测，并可以在公安机关交通管理部门配合下，对行驶中的机动车排放污染状况进行抽测。
相邻行为分别核对可选行为与可选行为
-/
def check_070b03337fb1_67 : Rule :=
  ⟨⟨"环境保护行政主管部门", .option, "在机动车停放地，对在用机动车排放污染进行检查和检测"⟩, ⟨"并", .option, "在公安机关交通管理部门配合下，对行驶中的机动车排放污染状况进行抽测"⟩⟩
theorem rule_070b03337fb1_67 (a b : Evidence) :
    review check_070b03337fb1_67 a b =
      (interpret check_070b03337fb1_67.first.mode .yes, interpret check_070b03337fb1_67.second.mode .yes) ↔
      (a.applies check_070b03337fb1_67.first = .yes ∧ a.occurrence check_070b03337fb1_67.first = .yes) ∧
      (b.applies check_070b03337fb1_67.second = .yes ∧ b.occurrence check_070b03337fb1_67.second = .yes) :=
  review_iff check_070b03337fb1_67 a b
example : tests check_070b03337fb1_67 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十条（节选）　离婚、丧偶妇女有权自主处分本人所有的财产，任何单位或者个人不得以妇女离婚、丧偶、再婚为由侵害其财产权益。
相邻行为分别核对权利与禁止
-/
def check_608c67bfe4b5_30 : Rule :=
  ⟨⟨"离婚、丧偶妇女", .right, "自主处分本人所有的财产"⟩, ⟨"任何单位或者个人", .ban, "以妇女离婚、丧偶、再婚为由侵害其财产权益"⟩⟩
theorem rule_608c67bfe4b5_30 (a b : Evidence) :
    review check_608c67bfe4b5_30 a b =
      (interpret check_608c67bfe4b5_30.first.mode .yes, interpret check_608c67bfe4b5_30.second.mode .yes) ↔
      (a.applies check_608c67bfe4b5_30.first = .yes ∧ a.occurrence check_608c67bfe4b5_30.first = .yes) ∧
      (b.applies check_608c67bfe4b5_30.second = .yes ∧ b.occurrence check_608c67bfe4b5_30.second = .yes) :=
  review_iff check_608c67bfe4b5_30 a b
example : tests check_608c67bfe4b5_30 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十二条（节选）　前款所列档案，因保管条件恶劣或者其他原因可能导致档案损毁和不安全的，经市或者区档案行政管理部门批准，可以由综合档案馆和专门档案馆代为保管，必要时可以收购或者征购。
相邻行为分别核对可选行为与可选行为
-/
def check_0a6927abf77a_22 : Rule :=
  ⟨⟨"前款所列档案，因保管条件恶劣或者其他原因可能导致档案损毁和不安全的，经市或者区档案行政管理部门批准，", .option, "由综合档案馆和专门档案馆代为保管"⟩, ⟨"必要时", .option, "收购或者征购"⟩⟩
theorem rule_0a6927abf77a_22 (a b : Evidence) :
    review check_0a6927abf77a_22 a b =
      (interpret check_0a6927abf77a_22.first.mode .yes, interpret check_0a6927abf77a_22.second.mode .yes) ↔
      (a.applies check_0a6927abf77a_22.first = .yes ∧ a.occurrence check_0a6927abf77a_22.first = .yes) ∧
      (b.applies check_0a6927abf77a_22.second = .yes ∧ b.occurrence check_0a6927abf77a_22.second = .yes) :=
  review_iff check_0a6927abf77a_22 a b
example : tests check_0a6927abf77a_22 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十三条（节选）　区人民政府应当根据本行政区域的森林资源分布状况和森林火灾发生规律科学划定森林防火区，可以结合实际调整森林防火期或者森林高火险期，并向社会公布。
相邻行为分别核对义务与可选行为
-/
def check_663cc1b16af1_13 : Rule :=
  ⟨⟨"区人民政府", .duty, "根据本行政区域的森林资源分布状况和森林火灾发生规律科学划定森林防火区"⟩, ⟨"", .option, "结合实际调整森林防火期或者森林高火险期，并向社会公布"⟩⟩
theorem rule_663cc1b16af1_13 (a b : Evidence) :
    review check_663cc1b16af1_13 a b =
      (interpret check_663cc1b16af1_13.first.mode .yes, interpret check_663cc1b16af1_13.second.mode .yes) ↔
      (a.applies check_663cc1b16af1_13.first = .yes ∧ a.occurrence check_663cc1b16af1_13.first = .yes) ∧
      (b.applies check_663cc1b16af1_13.second = .yes ∧ b.occurrence check_663cc1b16af1_13.second = .yes) :=
  review_iff check_663cc1b16af1_13 a b
example : tests check_663cc1b16af1_13 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十条（节选）　机动车在道路空闲、视线良好且不违反道路交通安全法律、法规规定的情况下，应当快速接续行驶，不得妨碍后车通行。
相邻行为分别核对义务与禁止
-/
def check_b63be49b9f98_40 : Rule :=
  ⟨⟨"机动车在道路空闲、视线良好且不违反道路交通安全法律、法规规定的情况下，", .duty, "快速接续行驶"⟩, ⟨"", .ban, "妨碍后车通行"⟩⟩
theorem rule_b63be49b9f98_40 (a b : Evidence) :
    review check_b63be49b9f98_40 a b =
      (interpret check_b63be49b9f98_40.first.mode .yes, interpret check_b63be49b9f98_40.second.mode .yes) ↔
      (a.applies check_b63be49b9f98_40.first = .yes ∧ a.occurrence check_b63be49b9f98_40.first = .yes) ∧
      (b.applies check_b63be49b9f98_40.second = .yes ∧ b.occurrence check_b63be49b9f98_40.second = .yes) :=
  review_iff check_b63be49b9f98_40 a b
example : tests check_b63be49b9f98_40 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一百零九条（节选）　公安机关交通管理部门及其交通警察发现机动车有未处理的违法行为记录的，应当通过信函或者手机短信、电子邮件等方式通知机动车所有人或者驾驶人，机动车所有人或者驾驶人应当按照告知的时间、地点接受处理。
相邻行为分别核对义务与义务
-/
def check_b63be49b9f98_109 : Rule :=
  ⟨⟨"公安机关交通管理部门及其交通警察发现机动车有未处理的违法行为记录的，", .duty, "通过信函或者手机短信、电子邮件等方式通知机动车所有人或者驾驶人"⟩, ⟨"机动车所有人或者驾驶人", .duty, "按照告知的时间、地点接受处理"⟩⟩
theorem rule_b63be49b9f98_109 (a b : Evidence) :
    review check_b63be49b9f98_109 a b =
      (interpret check_b63be49b9f98_109.first.mode .yes, interpret check_b63be49b9f98_109.second.mode .yes) ↔
      (a.applies check_b63be49b9f98_109.first = .yes ∧ a.occurrence check_b63be49b9f98_109.first = .yes) ∧
      (b.applies check_b63be49b9f98_109.second = .yes ∧ b.occurrence check_b63be49b9f98_109.second = .yes) :=
  review_iff check_b63be49b9f98_109 a b
example : tests check_b63be49b9f98_109 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十四条（节选）　任何单位和个人有权将违反房屋建筑使用安全管理规定的行为向有关部门投诉和举报，有关部门应当按照规定及时处理。
相邻行为分别核对权利与义务
-/
def check_0358d2cfdd3e_14 : Rule :=
  ⟨⟨"任何单位和个人", .right, "将违反房屋建筑使用安全管理规定的行为向有关部门投诉和举报"⟩, ⟨"有关部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_0358d2cfdd3e_14 (a b : Evidence) :
    review check_0358d2cfdd3e_14 a b =
      (interpret check_0358d2cfdd3e_14.first.mode .yes, interpret check_0358d2cfdd3e_14.second.mode .yes) ↔
      (a.applies check_0358d2cfdd3e_14.first = .yes ∧ a.occurrence check_0358d2cfdd3e_14.first = .yes) ∧
      (b.applies check_0358d2cfdd3e_14.second = .yes ∧ b.occurrence check_0358d2cfdd3e_14.second = .yes) :=
  review_iff check_0358d2cfdd3e_14 a b
example : tests check_0358d2cfdd3e_14 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十九条（节选）　物业服务人可以将物业服务合同中的专项服务事项委托给专业服务企业，但是不得将物业服务合同约定的全部事项一并委托给第三方。
相邻行为分别核对可选行为与禁止
-/
def check_f6387d871123_69 : Rule :=
  ⟨⟨"物业服务人", .option, "将物业服务合同中的专项服务事项委托给专业服务企业"⟩, ⟨"但是", .ban, "将物业服务合同约定的全部事项一并委托给第三方"⟩⟩
theorem rule_f6387d871123_69 (a b : Evidence) :
    review check_f6387d871123_69 a b =
      (interpret check_f6387d871123_69.first.mode .yes, interpret check_f6387d871123_69.second.mode .yes) ↔
      (a.applies check_f6387d871123_69.first = .yes ∧ a.occurrence check_f6387d871123_69.first = .yes) ∧
      (b.applies check_f6387d871123_69.second = .yes ∧ b.occurrence check_f6387d871123_69.second = .yes) :=
  review_iff check_f6387d871123_69 a b
example : tests check_f6387d871123_69 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十九条（节选）　有前款规定作业的，运营单位可以对作业影响区域进行动态监测，并有权进入施工作业现场进行巡查。
相邻行为分别核对可选行为与权利
-/
def check_74c873796ae2_19 : Rule :=
  ⟨⟨"有前款规定作业的，运营单位", .option, "对作业影响区域进行动态监测"⟩, ⟨"并", .right, "进入施工作业现场进行巡查"⟩⟩
theorem rule_74c873796ae2_19 (a b : Evidence) :
    review check_74c873796ae2_19 a b =
      (interpret check_74c873796ae2_19.first.mode .yes, interpret check_74c873796ae2_19.second.mode .yes) ↔
      (a.applies check_74c873796ae2_19.first = .yes ∧ a.occurrence check_74c873796ae2_19.first = .yes) ∧
      (b.applies check_74c873796ae2_19.second = .yes ∧ b.occurrence check_74c873796ae2_19.second = .yes) :=
  review_iff check_74c873796ae2_19 a b
example : tests check_74c873796ae2_19 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

end LocalLaw.Supplement
