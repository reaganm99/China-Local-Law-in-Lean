import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第四十一条（节选）　违反本条例规定，建设单位违反约定未将配建的中小学校、幼儿园的校舍、场地及相关建设资料在规定期限内移交的，由教育行政部门作出限期移交决定；
明示承办与办理环节
-/
def check_664e89766914_41 : Rule :=
  ⟨"违反本条例规定，建设单位违反约定未将配建的中小学校、幼儿园的校舍、场地及相关建设资料在规定期限内移交的，", false, .department, "教育行政部门", .decision, "作出限期移交决定"⟩
theorem rule_664e89766914_41 (e : Evidence) :
    review check_664e89766914_41 e = .matched ↔ confirmed check_664e89766914_41 e :=
  matched_iff check_664e89766914_41 e
example : tests check_664e89766914_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第十二条（节选）　市人民政府、市中级人民法院、市人民检察院依据本规定应当提请市人民代表大会常务委员会决定的重大事项自行作出决定的，由常务委员会责令其纠正或依法撤销其决定。
明示承办与办理环节
-/
def check_946038493011_12 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院依据本规定应当提请市人民代表大会常务委员会决定的重大事项自行作出决定的，", false, .standing, "常务委员会", .order, "责令其纠正或依法撤销其决定"⟩
theorem rule_946038493011_12 (e : Evidence) :
    review check_946038493011_12 e = .matched ↔ confirmed check_946038493011_12 e :=
  matched_iff check_946038493011_12 e
example : tests check_946038493011_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第九条（节选）　企业的领导人员不按规定实行企务公开或者公开内容失实的，由企业工会组织提出批评，
明示承办与办理环节
-/
def check_ed16f8c80978_9 : Rule :=
  ⟨"企业的领导人员不按规定实行企务公开或者公开内容失实的，", false, .organization, "企业工会组织", .drafting, "提出批评"⟩
theorem rule_ed16f8c80978_9 (e : Evidence) :
    review check_ed16f8c80978_9 e = .matched ↔ confirmed check_ed16f8c80978_9 e :=
  matched_iff check_ed16f8c80978_9 e
example : tests check_ed16f8c80978_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十八条（节选）　住房公积金缴存比例由太原住房公积金管理委员会拟订，
明示承办与办理环节
-/
def check_9910a0d76cfa_18 : Rule :=
  ⟨"住房公积金缴存比例", false, .committee, "太原住房公积金管理委员会", .drafting, "拟订"⟩
theorem rule_9910a0d76cfa_18 (e : Evidence) :
    review check_9910a0d76cfa_18 e = .matched ↔ confirmed check_9910a0d76cfa_18 e :=
  matched_iff check_9910a0d76cfa_18 e
example : tests check_9910a0d76cfa_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十七条（节选）　公园建设项目的设计、施工、监理应当由具有相应资质等级的单位承担。
明示承办与办理环节
-/
def check_22daefde6d10_17 : Rule :=
  ⟨"公园建设项目的设计、施工、监理应当", false, .unit, "具有相应资质等级的单位", .operation, "承担"⟩
theorem rule_22daefde6d10_17 (e : Evidence) :
    review check_22daefde6d10_17 e = .matched ↔ confirmed check_22daefde6d10_17 e :=
  matched_iff check_22daefde6d10_17 e
example : tests check_22daefde6d10_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十一条（节选）　兰村泉域水资源的保护规划，由市水行政主管部门组织编制，
明示承办与办理环节
-/
def check_d37420083469_11 : Rule :=
  ⟨"兰村泉域水资源的保护规划，", false, .department, "市水行政主管部门", .operation, "组织编制"⟩
theorem rule_d37420083469_11 (e : Evidence) :
    review check_d37420083469_11 e = .matched ↔ confirmed check_d37420083469_11 e :=
  matched_iff check_d37420083469_11 e
example : tests check_d37420083469_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十五条（节选）　违反本条例规定，擅自开山采石，排放、倾倒工业废水、生活污水和工业废渣、城镇垃圾、其他废弃物，新建、改建、扩建项目等违法行为，由相关行政主管部门依法处理。
明示承办与办理环节
-/
def check_d37420083469_25 : Rule :=
  ⟨"违反本条例规定，擅自开山采石，排放、倾倒工业废水、生活污水和工业废渣、城镇垃圾、其他废弃物，新建、改建、扩建项目等违法行为，", false, .department, "相关行政主管部门", .response, "依法处理"⟩
theorem rule_d37420083469_25 (e : Evidence) :
    review check_d37420083469_25 e = .matched ↔ confirmed check_d37420083469_25 e :=
  matched_iff check_d37420083469_25 e
example : tests check_d37420083469_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十六条（节选）　本规定的具体应用问题，由太原市人民政府解释。
明示承办与办理环节
-/
def check_833d1365f39a_26 : Rule :=
  ⟨"本规定的具体应用问题，", false, .government, "太原市人民政府", .response, "解释"⟩
theorem rule_833d1365f39a_26 (e : Evidence) :
    review check_833d1365f39a_26 e = .matched ↔ confirmed check_833d1365f39a_26 e :=
  matched_iff check_833d1365f39a_26 e
example : tests check_833d1365f39a_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十九条（节选）　违反本条例规定，未即时清除犬只粪便的，由城乡管理部门责令清除；
明示承办与办理环节
-/
def check_8d9d6755b5dc_59 : Rule :=
  ⟨"违反本条例规定，未即时清除犬只粪便的，", false, .department, "城乡管理部门", .order, "责令清除"⟩
theorem rule_8d9d6755b5dc_59 (e : Evidence) :
    review check_8d9d6755b5dc_59 e = .matched ↔ confirmed check_8d9d6755b5dc_59 e :=
  matched_iff check_8d9d6755b5dc_59 e
example : tests check_8d9d6755b5dc_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十九条（节选）　同一资源不同部门的数据出现不一致时，由农业行政主管部门组织有关农业资源专业管理部门进行协调、订正。
明示承办与办理环节
-/
def check_6b77e4da44fc_19 : Rule :=
  ⟨"同一资源不同部门的数据出现不一致时，", false, .department, "农业行政主管部门", .operation, "组织有关农业资源专业管理部门进行协调、订正"⟩
theorem rule_6b77e4da44fc_19 (e : Evidence) :
    review check_6b77e4da44fc_19 e = .matched ↔ confirmed check_6b77e4da44fc_19 e :=
  matched_iff check_6b77e4da44fc_19 e
example : tests check_6b77e4da44fc_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第九条（节选）　村庄规划由乡（镇）人民政府组织编制，
明示承办与办理环节
-/
def check_76cfd516c917_9 : Rule :=
  ⟨"村庄规划", false, .government, "乡（镇）人民政府", .operation, "组织编制"⟩
theorem rule_76cfd516c917_9 (e : Evidence) :
    review check_76cfd516c917_9 e = .matched ↔ confirmed check_76cfd516c917_9 e :=
  matched_iff check_76cfd516c917_9 e
example : tests check_76cfd516c917_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十六条（节选）　违反本条例第二十条第二款规定，擅自占用原古树名木保护范围内用地的，由古树名木行政主管部门责令限期恢复，
明示承办与办理环节
-/
def check_0b4e1c458090_26 : Rule :=
  ⟨"违反本条例第二十条第二款规定，擅自占用原古树名木保护范围内用地的，", false, .department, "古树名木行政主管部门", .order, "责令限期恢复"⟩
theorem rule_0b4e1c458090_26 (e : Evidence) :
    review check_0b4e1c458090_26 e = .matched ↔ confirmed check_0b4e1c458090_26 e :=
  matched_iff check_0b4e1c458090_26 e
example : tests check_0b4e1c458090_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十条（节选）　城市供热的具体收费办法由市人民政府制定，
明示承办与办理环节
-/
def check_0d7fe684ef23_30 : Rule :=
  ⟨"城市供热的具体收费办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_0d7fe684ef23_30 (e : Evidence) :
    review check_0d7fe684ef23_30 e = .matched ↔ confirmed check_0d7fe684ef23_30 e :=
  matched_iff check_0d7fe684ef23_30 e
example : tests check_0d7fe684ef23_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十三条（节选）　城市排水设施的设计、施工及监理应当由具有相应资质等级的单位承担。
明示承办与办理环节
-/
def check_67c417e9b154_13 : Rule :=
  ⟨"城市排水设施的设计、施工及监理应当", false, .unit, "具有相应资质等级的单位", .operation, "承担"⟩
theorem rule_67c417e9b154_13 (e : Evidence) :
    review check_67c417e9b154_13 e = .matched ↔ confirmed check_67c417e9b154_13 e :=
  matched_iff check_67c417e9b154_13 e
example : tests check_67c417e9b154_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第九条（节选）　城市总体规划中各专业规划，由规划主管部门组织各专业单位和部门编制，
明示承办与办理环节
-/
def check_177735afc76c_9 : Rule :=
  ⟨"城市总体规划中各专业规划，", false, .department, "规划主管部门", .operation, "组织各专业单位和部门编制"⟩
theorem rule_177735afc76c_9 (e : Evidence) :
    review check_177735afc76c_9 e = .matched ↔ confirmed check_177735afc76c_9 e :=
  matched_iff check_177735afc76c_9 e
example : tests check_177735afc76c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十八条（节选）　建设工程竣工后，由规划主管部门组织进行规划验收。
明示承办与办理环节
-/
def check_177735afc76c_38 : Rule :=
  ⟨"建设工程竣工后，", false, .department, "规划主管部门", .operation, "组织进行规划验收"⟩
theorem rule_177735afc76c_38 (e : Evidence) :
    review check_177735afc76c_38 e = .matched ↔ confirmed check_177735afc76c_38 e :=
  matched_iff check_177735afc76c_38 e
example : tests check_177735afc76c_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十八条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_66330a78c297_28 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_66330a78c297_28 (e : Evidence) :
    review check_66330a78c297_28 e = .matched ↔ confirmed check_66330a78c297_28 e :=
  matched_iff check_66330a78c297_28 e
example : tests check_66330a78c297_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第二十三条（节选）　本条例具体应用中的问题由太原市人民政府负责解释。
明示承办与办理环节
-/
def check_86a89776543f_23 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "太原市人民政府", .response, "负责解释"⟩
theorem rule_86a89776543f_23 (e : Evidence) :
    review check_86a89776543f_23 e = .matched ↔ confirmed check_86a89776543f_23 e :=
  matched_iff check_86a89776543f_23 e
example : tests check_86a89776543f_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十七条（节选）　违反本条例规定，学前教育机构的场所、设施不符合国家安全标准、卫生标准的，由教育行政部门责令限期整顿，
明示承办与办理环节
-/
def check_b700a3725558_37 : Rule :=
  ⟨"违反本条例规定，学前教育机构的场所、设施不符合国家安全标准、卫生标准的，", false, .department, "教育行政部门", .order, "责令限期整顿"⟩
theorem rule_b700a3725558_37 (e : Evidence) :
    review check_b700a3725558_37 e = .matched ↔ confirmed check_b700a3725558_37 e :=
  matched_iff check_b700a3725558_37 e
example : tests check_b700a3725558_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十九条（节选）　违反本办法规定，在景区内的景物、设施上刻划、涂污或者在景区内乱倒乱扔垃圾的，由有关部门责令恢复原状或者采取其他补救措施。
明示承办与办理环节
-/
def check_bf479d4cf2c6_29 : Rule :=
  ⟨"违反本办法规定，在景区内的景物、设施上刻划、涂污或者在景区内乱倒乱扔垃圾的，", false, .department, "有关部门", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_bf479d4cf2c6_29 (e : Evidence) :
    review check_bf479d4cf2c6_29 e = .matched ↔ confirmed check_bf479d4cf2c6_29 e :=
  matched_iff check_bf479d4cf2c6_29 e
example : tests check_bf479d4cf2c6_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十条（节选）　拆除违法建筑产生的垃圾，由拆除单位组织清理，
明示承办与办理环节
-/
def check_978e1ca95937_40 : Rule :=
  ⟨"拆除违法建筑产生的垃圾，", false, .unit, "拆除单位", .operation, "组织清理"⟩
theorem rule_978e1ca95937_40 (e : Evidence) :
    review check_978e1ca95937_40 e = .matched ↔ confirmed check_978e1ca95937_40 e :=
  matched_iff check_978e1ca95937_40 e
example : tests check_978e1ca95937_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第四条（节选）　利用交通工具外部设置、绘制、张贴广告的行为应当纳入本市户外广告设施设置的范围，实行统一管理，具体办法由市人民政府另行规定。
明示承办与办理环节
-/
def check_ade98f2ce3fb_4 : Rule :=
  ⟨"利用交通工具外部设置、绘制、张贴广告的行为应当纳入本市户外广告设施设置的范围，实行统一管理，具体办法", false, .government, "市人民政府", .decision, "另行规定"⟩
theorem rule_ade98f2ce3fb_4 (e : Evidence) :
    review check_ade98f2ce3fb_4 e = .matched ↔ confirmed check_ade98f2ce3fb_4 e :=
  matched_iff check_ade98f2ce3fb_4 e
example : tests check_ade98f2ce3fb_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十条（节选）　违反本办法规定，户外广告设施阵地超过批准期限不拆除又不办理延期手续的，由规划行政部门责令限期拆除。
明示承办与办理环节
-/
def check_ade98f2ce3fb_30 : Rule :=
  ⟨"违反本办法规定，户外广告设施阵地超过批准期限不拆除又不办理延期手续的，", false, .department, "规划行政部门", .order, "责令限期拆除"⟩
theorem rule_ade98f2ce3fb_30 (e : Evidence) :
    review check_ade98f2ce3fb_30 e = .matched ↔ confirmed check_ade98f2ce3fb_30 e :=
  matched_iff check_ade98f2ce3fb_30 e
example : tests check_ade98f2ce3fb_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第二十一条（节选）　违反本条例第十四条第二款、第十七条、第十八条规定的，由市文物行政管理部门责令停止违法行为、采取补救措施、限期治理、赔偿损失，
明示承办与办理环节
-/
def check_b1be7eda5f05_21 : Rule :=
  ⟨"违反本条例第十四条第二款、第十七条、第十八条规定的，", false, .department, "市文物行政管理部门", .order, "责令停止违法行为、采取补救措施、限期治理、赔偿损失"⟩
theorem rule_b1be7eda5f05_21 (e : Evidence) :
    review check_b1be7eda5f05_21 e = .matched ↔ confirmed check_b1be7eda5f05_21 e :=
  matched_iff check_b1be7eda5f05_21 e
example : tests check_b1be7eda5f05_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十一条（节选）　晋祠泉域水资源保护规划，由市水行政主管部门组织编制，
明示承办与办理环节
-/
def check_5289593fbb88_11 : Rule :=
  ⟨"晋祠泉域水资源保护规划，", false, .department, "市水行政主管部门", .operation, "组织编制"⟩
theorem rule_5289593fbb88_11 (e : Evidence) :
    review check_5289593fbb88_11 e = .matched ↔ confirmed check_5289593fbb88_11 e :=
  matched_iff check_5289593fbb88_11 e
example : tests check_5289593fbb88_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十六条（节选）　违反本条例规定，擅自开山采石、排放工业废渣以及其他废弃物等违法行为，由相关行政主管部门依法处理。
明示承办与办理环节
-/
def check_5289593fbb88_26 : Rule :=
  ⟨"违反本条例规定，擅自开山采石、排放工业废渣以及其他废弃物等违法行为，", false, .department, "相关行政主管部门", .response, "依法处理"⟩
theorem rule_5289593fbb88_26 (e : Evidence) :
    review check_5289593fbb88_26 e = .matched ↔ confirmed check_5289593fbb88_26 e :=
  matched_iff check_5289593fbb88_26 e
example : tests check_5289593fbb88_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二十四条（节选）　违反本办法，将应当火化的遗体土葬或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的，由民政部门责令限期改正，
明示承办与办理环节
-/
def check_da2ff37411b1_24 : Rule :=
  ⟨"违反本办法，将应当火化的遗体土葬或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的，", false, .department, "民政部门", .order, "责令限期改正"⟩
theorem rule_da2ff37411b1_24 (e : Evidence) :
    review check_da2ff37411b1_24 e = .matched ↔ confirmed check_da2ff37411b1_24 e :=
  matched_iff check_da2ff37411b1_24 e
example : tests check_da2ff37411b1_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十九条（节选）　县（市、区）法律援助机构之间因受理法律援助事项发生争议的，由市法律援助机构指定受理。
明示承办与办理环节
-/
def check_7b021c09fea8_19 : Rule :=
  ⟨"县（市、区）法律援助机构之间因受理法律援助事项发生争议的，", false, .agency, "市法律援助机构", .decision, "指定受理"⟩
theorem rule_7b021c09fea8_19 (e : Evidence) :
    review check_7b021c09fea8_19 e = .matched ↔ confirmed check_7b021c09fea8_19 e :=
  matched_iff check_7b021c09fea8_19 e
example : tests check_7b021c09fea8_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四十三条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
明示承办与办理环节
-/
def check_7aa0757f96b2_43 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_7aa0757f96b2_43 (e : Evidence) :
    review check_7aa0757f96b2_43 e = .matched ↔ confirmed check_7aa0757f96b2_43 e :=
  matched_iff check_7aa0757f96b2_43 e
example : tests check_7aa0757f96b2_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第四十三条（节选）　违反本条例规定，对采取弄虚作假行为骗取专项资金支持的，由市科技行政管理部门责令其退回。
明示承办与办理环节
-/
def check_4bca7d91571b_43 : Rule :=
  ⟨"违反本条例规定，对采取弄虚作假行为骗取专项资金支持的，", false, .department, "市科技行政管理部门", .order, "责令其退回"⟩
theorem rule_4bca7d91571b_43 (e : Evidence) :
    review check_4bca7d91571b_43 e = .matched ↔ confirmed check_4bca7d91571b_43 e :=
  matched_iff check_4bca7d91571b_43 e
example : tests check_4bca7d91571b_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十九条（节选）　市人民政府规章的制定、修改、废止的具体程序，根据《中华人民共和国立法法》、国务院《规章制定程序条例》和本条例的规定，由市人民政府规定。
明示承办与办理环节
-/
def check_ed9f88aacf0d_59 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止的具体程序，根据《中华人民共和国立法法》、国务院《规章制定程序条例》和本条例的规定，", false, .government, "市人民政府", .decision, "规定"⟩
theorem rule_ed9f88aacf0d_59 (e : Evidence) :
    review check_ed9f88aacf0d_59 e = .matched ↔ confirmed check_ed9f88aacf0d_59 e :=
  matched_iff check_ed9f88aacf0d_59 e
example : tests check_ed9f88aacf0d_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十四条（节选）　行政机关违反本条例规定，未制定绿色转型规划和年度计划的，由同级人民政府责令限期制定，
明示承办与办理环节
-/
def check_85861e3d6f3a_54 : Rule :=
  ⟨"行政机关违反本条例规定，未制定绿色转型规划和年度计划的，", false, .government, "同级人民政府", .order, "责令限期制定"⟩
theorem rule_85861e3d6f3a_54 (e : Evidence) :
    review check_85861e3d6f3a_54 e = .matched ↔ confirmed check_85861e3d6f3a_54 e :=
  matched_iff check_85861e3d6f3a_54 e
example : tests check_85861e3d6f3a_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第十三条（节选）　项目主管部门或者建设单位对评审结论有异议的，由市人民政府协调处理。
明示承办与办理环节
-/
def check_e3a1147da111_13 : Rule :=
  ⟨"项目主管部门或者建设单位对评审结论有异议的，", false, .government, "市人民政府", .response, "协调处理"⟩
theorem rule_e3a1147da111_13 (e : Evidence) :
    review check_e3a1147da111_13 e = .matched ↔ confirmed check_e3a1147da111_13 e :=
  matched_iff check_e3a1147da111_13 e
example : tests check_e3a1147da111_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
