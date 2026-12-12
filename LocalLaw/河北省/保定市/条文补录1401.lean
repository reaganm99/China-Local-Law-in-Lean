import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三条（节选）　中小学校、幼儿园的规划建设应当遵循政府主导、城乡统筹、优先安排、合理布局、配套建设的原则。
并列原则核对
-/
def check_8fee1b776d0f_3 : Rule := ⟨.principles, "中小学校、幼儿园的规划建设", "遵循", "政府主导", ["城乡统筹", "优先安排", "合理布局", "配套建设"]⟩
theorem rule_8fee1b776d0f_3 (e : Evidence) :
    review check_8fee1b776d0f_3 e = .unmet ↔ gap check_8fee1b776d0f_3 e :=
  gap_iff check_8fee1b776d0f_3 e
example : tests check_8fee1b776d0f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十五条（节选）　中小学校、幼儿园建设应当符合国家规定的选址要求和工程建设规定的设计、建设标准和规范，
规定要求核对
-/
def check_8fee1b776d0f_25 : Rule := ⟨.provisions, "中小学校、幼儿园建设", "符合", "国家规定的选址要求和工程建设规定的设计、建设标准和规范", []⟩
theorem rule_8fee1b776d0f_25 (e : Evidence) :
    review check_8fee1b776d0f_25 e = .unmet ↔ gap check_8fee1b776d0f_25 e :=
  gap_iff check_8fee1b776d0f_25 e
example : tests check_8fee1b776d0f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第三条（节选）　促进先进制造业发展，应当遵循创新驱动、质效优先、绿色转型、协同融合、开放合作的原则。
并列原则核对
-/
def check_d4e44bd3c51c_3 : Rule := ⟨.principles, "促进先进制造业发展，", "遵循", "创新驱动", ["质效优先", "绿色转型", "协同融合", "开放合作"]⟩
theorem rule_d4e44bd3c51c_3 (e : Evidence) :
    review check_d4e44bd3c51c_3 e = .unmet ↔ gap check_d4e44bd3c51c_3 e :=
  gap_iff check_d4e44bd3c51c_3 e
example : tests check_d4e44bd3c51c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十三条（节选）　公共体育场地设施的设计和建设应当符合国家无障碍环境建设要求，
规定要求核对
-/
def check_1191758c33a3_23 : Rule := ⟨.provisions, "公共体育场地设施的设计和建设", "符合", "国家无障碍环境建设要求", []⟩
theorem rule_1191758c33a3_23 (e : Evidence) :
    review check_1191758c33a3_23 e = .unmet ↔ gap check_1191758c33a3_23 e :=
  gap_iff check_1191758c33a3_23 e
example : tests check_1191758c33a3_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、分类管理、合理利用的原则，
并列原则核对
-/
def check_58cdca8ade8f_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "分类管理", "合理利用"]⟩
theorem rule_58cdca8ade8f_3 (e : Evidence) :
    review check_58cdca8ade8f_3 e = .unmet ↔ gap check_58cdca8ade8f_3 e :=
  gap_iff check_58cdca8ade8f_3 e
example : tests check_58cdca8ade8f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三条（节选）　城市公共汽车客运是城市公共交通的重要组成部分，具有社会公益性，应当坚持政府主导、优先发展、统筹规划、安全便捷、经济高效、节能环保、服务公众的原则。
并列原则核对
-/
def check_5d78b5f33c4b_3 : Rule := ⟨.principles, "城市公共汽车客运是城市公共交通的重要组成部分，具有社会公益性，", "坚持", "政府主导", ["优先发展", "统筹规划", "安全便捷", "经济高效", "节能环保", "服务公众"]⟩
theorem rule_5d78b5f33c4b_3 (e : Evidence) :
    review check_5d78b5f33c4b_3 e = .unmet ↔ gap check_5d78b5f33c4b_3 e :=
  gap_iff check_5d78b5f33c4b_3 e
example : tests check_5d78b5f33c4b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十条（节选）　城市更新规划应当符合国土空间总体规划，
规划方案核对
-/
def check_37a0abc9ece6_10 : Rule := ⟨.planning, "城市更新规划", "符合", "国土空间总体规划", []⟩
theorem rule_37a0abc9ece6_10 (e : Evidence) :
    review check_37a0abc9ece6_10 e = .unmet ↔ gap check_37a0abc9ece6_10 e :=
  gap_iff check_37a0abc9ece6_10 e
example : tests check_37a0abc9ece6_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十七条（节选）　排放恶臭气体应当符合国家排放标准。
标准规范核对
-/
def check_a1c784951de7_37 : Rule := ⟨.technical, "排放恶臭气体", "符合", "国家排放标准", []⟩
theorem rule_a1c784951de7_37 (e : Evidence) :
    review check_a1c784951de7_37 e = .unmet ↔ gap check_a1c784951de7_37 e :=
  gap_iff check_a1c784951de7_37 e
example : tests check_a1c784951de7_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十九条（节选）　矿产资源勘查、开采过程中，应当遵守《中华人民共和国生态环境法典》和有关生态环境法律法规的规定，
规定要求核对
-/
def check_a1c784951de7_39 : Rule := ⟨.provisions, "矿产资源勘查、开采过程中，", "遵守", "《中华人民共和国生态环境法典》和有关生态环境法律法规的规定", []⟩
theorem rule_a1c784951de7_39 (e : Evidence) :
    review check_a1c784951de7_39 e = .unmet ↔ gap check_a1c784951de7_39 e :=
  gap_iff check_a1c784951de7_39 e
example : tests check_a1c784951de7_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第四条（节选）　工业遗产的保护与利用，应当遵循科学规划、属地管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_0f896e9abd33_4 : Rule := ⟨.principles, "工业遗产的保护与利用，", "遵循", "科学规划", ["属地管理", "有效保护", "合理利用"]⟩
theorem rule_0f896e9abd33_4 (e : Evidence) :
    review check_0f896e9abd33_4 e = .unmet ↔ gap check_0f896e9abd33_4 e :=
  gap_iff check_0f896e9abd33_4 e
example : tests check_0f896e9abd33_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第九条（节选）　在河道管理范围内新建、扩建、改建跨河、穿河、穿堤、临河的桥梁、码头、道路、涵闸、渡口、管道、缆线、取水、排水等工程设施，应当符合国家和省规定的防洪标准、技术要求和相关规划，
规划方案核对
-/
def check_75e68386fdae_9 : Rule := ⟨.planning, "在河道管理范围内新建、扩建、改建跨河、穿河、穿堤、临河的桥梁、码头、道路、涵闸、渡口、管道、缆线、取水、排水等工程设施，", "符合", "国家和省规定的防洪标准、技术要求和相关规划", []⟩
theorem rule_75e68386fdae_9 (e : Evidence) :
    review check_75e68386fdae_9 e = .unmet ↔ gap check_75e68386fdae_9 e :=
  gap_iff check_75e68386fdae_9 e
example : tests check_75e68386fdae_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三十条（节选）　农业农村、自然资源和规划等部门在河道管理范围内划定的种植、养殖区域，应当符合河道规划和水功能区划的要求，
规定要求核对
-/
def check_75e68386fdae_30 : Rule := ⟨.provisions, "农业农村、自然资源和规划等部门在河道管理范围内划定的种植、养殖区域，", "符合", "河道规划和水功能区划的要求", []⟩
theorem rule_75e68386fdae_30 (e : Evidence) :
    review check_75e68386fdae_30 e = .unmet ↔ gap check_75e68386fdae_30 e :=
  gap_iff check_75e68386fdae_30 e
example : tests check_75e68386fdae_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第八条（节选）　白石山景区总体规划是景区保护、开发、建设和管理等各项活动的依据，白石山景区详细规划，应当符合景区总体规划，
规划方案核对
-/
def check_0fd1376cb0b7_8 : Rule := ⟨.planning, "白石山景区总体规划是景区保护、开发、建设和管理等各项活动的依据，白石山景区详细规划，", "符合", "景区总体规划", []⟩
theorem rule_0fd1376cb0b7_8 (e : Evidence) :
    review check_0fd1376cb0b7_8 e = .unmet ↔ gap check_0fd1376cb0b7_8 e :=
  gap_iff check_0fd1376cb0b7_8 e
example : tests check_0fd1376cb0b7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第十九条（节选）　旅游设备、设施应当符合国家有关安全标准。
标准规范核对
-/
def check_0fd1376cb0b7_19 : Rule := ⟨.technical, "旅游设备、设施", "符合", "国家有关安全标准", []⟩
theorem rule_0fd1376cb0b7_19 (e : Evidence) :
    review check_0fd1376cb0b7_19 e = .unmet ↔ gap check_0fd1376cb0b7_19 e :=
  gap_iff check_0fd1376cb0b7_19 e
example : tests check_0fd1376cb0b7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
