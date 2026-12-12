import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三条（节选）　东海水晶产业促进发展相关措施，应当符合建设全国统一大市场和公平竞争的有关规定。
规定要求核对
-/
def check_8bf48785989b_3 : Rule := ⟨.provisions, "东海水晶产业促进发展相关措施，", "符合", "建设全国统一大市场和公平竞争的有关规定", []⟩
theorem rule_8bf48785989b_3 (e : Evidence) :
    review check_8bf48785989b_3 e = .unmet ↔ gap check_8bf48785989b_3 e :=
  gap_iff check_8bf48785989b_3 e
example : tests check_8bf48785989b_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十一条（节选）　经批准设置的城市供水、排水、供气、供热、供电、通讯等架空管线，应当符合城市规划要求和容貌标准。
标准规范核对
-/
def check_0159163edfa0_21 : Rule := ⟨.technical, "经批准设置的城市供水、排水、供气、供热、供电、通讯等架空管线，", "符合", "城市规划要求和容貌标准", []⟩
theorem rule_0159163edfa0_21 (e : Evidence) :
    review check_0159163edfa0_21 e = .unmet ↔ gap check_0159163edfa0_21 e :=
  gap_iff check_0159163edfa0_21 e
example : tests check_0159163edfa0_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十四条（节选）　经营者应当遵守摊点疏导点的市容和环境卫生管理要求。
规定要求核对
-/
def check_0159163edfa0_24 : Rule := ⟨.provisions, "经营者", "遵守", "摊点疏导点的市容和环境卫生管理要求", []⟩
theorem rule_0159163edfa0_24 (e : Evidence) :
    review check_0159163edfa0_24 e = .unmet ↔ gap check_0159163edfa0_24 e :=
  gap_iff check_0159163edfa0_24 e
example : tests check_0159163edfa0_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十八条（节选）　设置户外招牌设施以及路名牌、交通指示牌等标识，应当符合国家和省相关标准，
标准规范核对
-/
def check_0159163edfa0_28 : Rule := ⟨.technical, "设置户外招牌设施以及路名牌、交通指示牌等标识，", "符合", "国家和省相关标准", []⟩
theorem rule_0159163edfa0_28 (e : Evidence) :
    review check_0159163edfa0_28 e = .unmet ↔ gap check_0159163edfa0_28 e :=
  gap_iff check_0159163edfa0_28 e
example : tests check_0159163edfa0_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十一条（节选）　车辆停放应当遵守机关、团体、企业事业单位、居住区的管理制度。
规定要求核对
-/
def check_0159163edfa0_31 : Rule := ⟨.provisions, "车辆停放", "遵守", "机关、团体、企业事业单位、居住区的管理制度", []⟩
theorem rule_0159163edfa0_31 (e : Evidence) :
    review check_0159163edfa0_31 e = .unmet ↔ gap check_0159163edfa0_31 e :=
  gap_iff check_0159163edfa0_31 e
example : tests check_0159163edfa0_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十六条（节选）　无障碍设施的建设应当遵循安全便利、实用易行、广泛受益的原则，
并列原则核对
-/
def check_7040f54ed273_36 : Rule := ⟨.principles, "无障碍设施的建设", "遵循", "安全便利", ["实用易行", "广泛受益"]⟩
theorem rule_7040f54ed273_36 (e : Evidence) :
    review check_7040f54ed273_36 e = .unmet ↔ gap check_7040f54ed273_36 e :=
  gap_iff check_7040f54ed273_36 e
example : tests check_7040f54ed273_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第三条（节选）　海岛保护应当遵循科学规划、保护优先、分类管理、合理开发的原则。
并列原则核对
-/
def check_6cff3ba4926c_3 : Rule := ⟨.principles, "海岛保护", "遵循", "科学规划", ["保护优先", "分类管理", "合理开发"]⟩
theorem rule_6cff3ba4926c_3 (e : Evidence) :
    review check_6cff3ba4926c_3 e = .unmet ↔ gap check_6cff3ba4926c_3 e :=
  gap_iff check_6cff3ba4926c_3 e
example : tests check_6cff3ba4926c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第三条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、合理利用和依法管理的原则。
并列原则核对
-/
def check_a6b684cc7f61_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "合理利用和依法管理"]⟩
theorem rule_a6b684cc7f61_3 (e : Evidence) :
    review check_a6b684cc7f61_3 e = .unmet ↔ gap check_a6b684cc7f61_3 e :=
  gap_iff check_a6b684cc7f61_3 e
example : tests check_a6b684cc7f61_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第八条（节选）　编制海洋牧场规划应当遵循统筹安排、科学布局、优化结构、完善功能的原则。
并列原则核对
-/
def check_a6b684cc7f61_8 : Rule := ⟨.principles, "编制海洋牧场规划", "遵循", "统筹安排", ["科学布局", "优化结构", "完善功能"]⟩
theorem rule_a6b684cc7f61_8 (e : Evidence) :
    review check_a6b684cc7f61_8 e = .unmet ↔ gap check_a6b684cc7f61_8 e :=
  gap_iff check_a6b684cc7f61_8 e
example : tests check_a6b684cc7f61_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十二条（节选）　市、县（区）人民政府应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_a6b684cc7f61_12 : Rule := ⟨.principles, "市、县（区）人民政府", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_a6b684cc7f61_12 (e : Evidence) :
    review check_a6b684cc7f61_12 e = .unmet ↔ gap check_a6b684cc7f61_12 e :=
  gap_iff check_a6b684cc7f61_12 e
example : tests check_a6b684cc7f61_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第三十二条（节选）　在海洋牧场开发、建设和经营过程中，从事可能影响航行和公共设施安全的水上水下活动，应当遵守相关法律、法规的规定。
规定要求核对
-/
def check_a6b684cc7f61_32 : Rule := ⟨.provisions, "在海洋牧场开发、建设和经营过程中，从事可能影响航行和公共设施安全的水上水下活动，", "遵守", "相关法律、法规的规定", []⟩
theorem rule_a6b684cc7f61_32 (e : Evidence) :
    review check_a6b684cc7f61_32 e = .unmet ↔ gap check_a6b684cc7f61_32 e :=
  gap_iff check_a6b684cc7f61_32 e
example : tests check_a6b684cc7f61_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十条（节选）　工棚、宿舍等临时建筑的设置应当符合消防安全规定。
规定要求核对
-/
def check_e341f0e8bb79_20 : Rule := ⟨.provisions, "工棚、宿舍等临时建筑的设置", "符合", "消防安全规定", []⟩
theorem rule_e341f0e8bb79_20 (e : Evidence) :
    review check_e341f0e8bb79_20 e = .unmet ↔ gap check_e341f0e8bb79_20 e :=
  gap_iff check_e341f0e8bb79_20 e
example : tests check_e341f0e8bb79_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十四条（节选）　新建住宅小区配建的停车位建设电动汽车充电设施，应当符合工程建设消防技术标准。
标准规范核对
-/
def check_e341f0e8bb79_24 : Rule := ⟨.technical, "新建住宅小区配建的停车位建设电动汽车充电设施，", "符合", "工程建设消防技术标准", []⟩
theorem rule_e341f0e8bb79_24 (e : Evidence) :
    review check_e341f0e8bb79_24 e = .unmet ↔ gap check_e341f0e8bb79_24 e :=
  gap_iff check_e341f0e8bb79_24 e
example : tests check_e341f0e8bb79_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十条（节选）　农村公路建设应当符合公路技术标准，
标准规范核对
-/
def check_e341f0e8bb79_30 : Rule := ⟨.technical, "农村公路建设", "符合", "公路技术标准", []⟩
theorem rule_e341f0e8bb79_30 (e : Evidence) :
    review check_e341f0e8bb79_30 e = .unmet ↔ gap check_e341f0e8bb79_30 e :=
  gap_iff check_e341f0e8bb79_30 e
example : tests check_e341f0e8bb79_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第二十八条（节选）　医疗机构应当遵循科学、合理的原则，
并列原则核对
-/
def check_2a7c3c549887_28 : Rule := ⟨.principles, "医疗机构", "遵循", "科学", ["合理"]⟩
theorem rule_2a7c3c549887_28 (e : Evidence) :
    review check_2a7c3c549887_28 e = .unmet ↔ gap check_2a7c3c549887_28 e :=
  gap_iff check_2a7c3c549887_28 e
example : tests check_2a7c3c549887_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十条（节选）　电梯机房、井道、底坑、层站等建设工程的设计与施工、电梯的选型和配置，应当符合法律、法规的规定和相关安全技术规范、标准，
标准规范核对
-/
def check_27f5de6fba15_10 : Rule := ⟨.technical, "电梯机房、井道、底坑、层站等建设工程的设计与施工、电梯的选型和配置，", "符合", "法律、法规的规定和相关安全技术规范、标准", []⟩
theorem rule_27f5de6fba15_10 (e : Evidence) :
    review check_27f5de6fba15_10 e = .unmet ↔ gap check_27f5de6fba15_10 e :=
  gap_iff check_27f5de6fba15_10 e
example : tests check_27f5de6fba15_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三条（节选）　知识产权保护和促进工作应当遵循质量优先、激励创造、有效运用、依法保护、科学管理、优化服务的要求。
规定要求核对
-/
def check_6a915530506b_3 : Rule := ⟨.provisions, "知识产权保护和促进工作", "遵循", "质量优先、激励创造、有效运用、依法保护、科学管理、优化服务的要求", []⟩
theorem rule_6a915530506b_3 (e : Evidence) :
    review check_6a915530506b_3 e = .unmet ↔ gap check_6a915530506b_3 e :=
  gap_iff check_6a915530506b_3 e
example : tests check_6a915530506b_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三条（节选）　集中式饮用水水源保护和监督管理应当遵循科学规划、保护优先、综合治理、确保安全的原则。
并列原则核对
-/
def check_52b7c05a78a8_3 : Rule := ⟨.principles, "集中式饮用水水源保护和监督管理", "遵循", "科学规划", ["保护优先", "综合治理", "确保安全"]⟩
theorem rule_52b7c05a78a8_3 (e : Evidence) :
    review check_52b7c05a78a8_3 e = .unmet ↔ gap check_52b7c05a78a8_3 e :=
  gap_iff check_52b7c05a78a8_3 e
example : tests check_52b7c05a78a8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十六条（节选）　建设项目配套的水污染防治设施的设计、施工、运行，应当符合法律法规、技术规范以及相关文件的要求，
规定要求核对
-/
def check_52b7c05a78a8_16 : Rule := ⟨.provisions, "建设项目配套的水污染防治设施的设计、施工、运行，", "符合", "法律法规、技术规范以及相关文件的要求", []⟩
theorem rule_52b7c05a78a8_16 (e : Evidence) :
    review check_52b7c05a78a8_16 e = .unmet ↔ gap check_52b7c05a78a8_16 e :=
  gap_iff check_52b7c05a78a8_16 e
example : tests check_52b7c05a78a8_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第八条（节选）　石化产业基地引进的产业项目应当符合产业项目标准与石化产业基地总体发展规划要求，
规划方案核对
-/
def check_b1fcfe8310a3_8 : Rule := ⟨.planning, "石化产业基地引进的产业项目", "符合", "产业项目标准与石化产业基地总体发展规划要求", []⟩
theorem rule_b1fcfe8310a3_8 (e : Evidence) :
    review check_b1fcfe8310a3_8 e = .unmet ↔ gap check_b1fcfe8310a3_8 e :=
  gap_iff check_b1fcfe8310a3_8 e
example : tests check_b1fcfe8310a3_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
