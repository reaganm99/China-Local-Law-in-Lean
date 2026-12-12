import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十八条（节选）　古城范围内的供水、排水、燃气、热力、供电、通讯、消防、监控等依附于城市道路的各种管线、杆线设施的建设，应当符合古城保护规划，
规划方案核对
-/
def check_be6abbd573cf_28 : Rule := ⟨.planning, "古城范围内的供水、排水、燃气、热力、供电、通讯、消防、监控等依附于城市道路的各种管线、杆线设施的建设，", "符合", "古城保护规划", []⟩
theorem rule_be6abbd573cf_28 (e : Evidence) :
    review check_be6abbd573cf_28 e = .unmet ↔ gap check_be6abbd573cf_28 e :=
  gap_iff check_be6abbd573cf_28 e
example : tests check_be6abbd573cf_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第四条（节选）　机动车停车设施的建设和管理应当坚持科学规划、共建共享、智能服务、方便群众的原则。
并列原则核对
-/
def check_e7e4a3396f0b_4 : Rule := ⟨.principles, "机动车停车设施的建设和管理", "坚持", "科学规划", ["共建共享", "智能服务", "方便群众"]⟩
theorem rule_e7e4a3396f0b_4 (e : Evidence) :
    review check_e7e4a3396f0b_4 e = .unmet ↔ gap check_e7e4a3396f0b_4 e :=
  gap_iff check_e7e4a3396f0b_4 e
example : tests check_e7e4a3396f0b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五条（节选）　制定地方性法规，应当坚持不抵触、有特色、可操作的原则，
并列原则核对
-/
def check_76a43f957cc2_5 : Rule := ⟨.principles, "制定地方性法规，", "坚持", "不抵触", ["有特色", "可操作"]⟩
theorem rule_76a43f957cc2_5 (e : Evidence) :
    review check_76a43f957cc2_5 e = .unmet ↔ gap check_76a43f957cc2_5 e :=
  gap_iff check_76a43f957cc2_5 e
example : tests check_76a43f957cc2_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第四条（节选）　革命遗存保护应当遵循科学规划、属地管理、有效保护、合理利用的原则，
并列原则核对
-/
def check_cf7f1cc76ff7_4 : Rule := ⟨.principles, "革命遗存保护", "遵循", "科学规划", ["属地管理", "有效保护", "合理利用"]⟩
theorem rule_cf7f1cc76ff7_4 (e : Evidence) :
    review check_cf7f1cc76ff7_4 e = .unmet ↔ gap check_cf7f1cc76ff7_4 e :=
  gap_iff check_cf7f1cc76ff7_4 e
example : tests check_cf7f1cc76ff7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第四条（节选）　电动自行车管理应当遵循依法管理、协同共治、方便群众、保障安全的原则。
并列原则核对
-/
def check_158a42322335_4 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法管理", ["协同共治", "方便群众", "保障安全"]⟩
theorem rule_158a42322335_4 (e : Evidence) :
    review check_158a42322335_4 e = .unmet ↔ gap check_158a42322335_4 e :=
  gap_iff check_158a42322335_4 e
example : tests check_158a42322335_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十条（节选）　在本市生产、销售的电动自行车应当符合国家安全技术标准，
标准规范核对
-/
def check_158a42322335_10 : Rule := ⟨.technical, "在本市生产、销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_158a42322335_10 (e : Evidence) :
    review check_158a42322335_10 e = .unmet ↔ gap check_158a42322335_10 e :=
  gap_iff check_158a42322335_10 e
example : tests check_158a42322335_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第十八条（节选）　在长湖保护范围和长湖主要入湖河道管理范围内的建设项目和活动，应当符合相关规划要求，
规划方案核对
-/
def check_da85bf6c716e_18 : Rule := ⟨.planning, "在长湖保护范围和长湖主要入湖河道管理范围内的建设项目和活动，", "符合", "相关规划要求", []⟩
theorem rule_da85bf6c716e_18 (e : Evidence) :
    review check_da85bf6c716e_18 e = .unmet ↔ gap check_da85bf6c716e_18 e :=
  gap_iff check_da85bf6c716e_18 e
example : tests check_da85bf6c716e_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十七条（节选）　水产养殖尾水排放应当符合污染物排放标准，
标准规范核对
-/
def check_da85bf6c716e_27 : Rule := ⟨.technical, "水产养殖尾水排放", "符合", "污染物排放标准", []⟩
theorem rule_da85bf6c716e_27 (e : Evidence) :
    review check_da85bf6c716e_27 e = .unmet ↔ gap check_da85bf6c716e_27 e :=
  gap_iff check_da85bf6c716e_27 e
example : tests check_da85bf6c716e_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第五条（节选）　餐饮服务业经营者是餐饮服务业油烟污染防治的责任主体，应当遵守相关法律、法规、规章的规定，
规定要求核对
-/
def check_de020c3de45f_5 : Rule := ⟨.provisions, "餐饮服务业经营者是餐饮服务业油烟污染防治的责任主体，", "遵守", "相关法律、法规、规章的规定", []⟩
theorem rule_de020c3de45f_5 (e : Evidence) :
    review check_de020c3de45f_5 e = .unmet ↔ gap check_de020c3de45f_5 e :=
  gap_iff check_de020c3de45f_5 e
example : tests check_de020c3de45f_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
