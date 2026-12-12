import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第四条（节选）　京族文化保护应当遵守法律、法规的规定，
规定要求核对
-/
def check_f631fac10cb9_4 : Rule := ⟨.provisions, "京族文化保护", "遵守", "法律、法规的规定", []⟩
theorem rule_f631fac10cb9_4 (e : Evidence) :
    review check_f631fac10cb9_4 e = .unmet ↔ gap check_f631fac10cb9_4 e :=
  gap_iff check_f631fac10cb9_4 e
example : tests check_f631fac10cb9_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十一条（节选）　设置公共汽车车身广告，应当遵守有关广告管理的法律法规，
规定要求核对
-/
def check_3ef4a50c3a1c_31 : Rule := ⟨.provisions, "设置公共汽车车身广告，", "遵守", "有关广告管理的法律法规", []⟩
theorem rule_3ef4a50c3a1c_31 (e : Evidence) :
    review check_3ef4a50c3a1c_31 e = .unmet ↔ gap check_3ef4a50c3a1c_31 e :=
  gap_iff check_3ef4a50c3a1c_31 e
example : tests check_3ef4a50c3a1c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十三条（节选）　农贸市场建设应当符合农贸市场专项规划和农贸市场建设规范。
标准规范核对
-/
def check_46ffe9ea3ee1_13 : Rule := ⟨.technical, "农贸市场建设", "符合", "农贸市场专项规划和农贸市场建设规范", []⟩
theorem rule_46ffe9ea3ee1_13 (e : Evidence) :
    review check_46ffe9ea3ee1_13 e = .unmet ↔ gap check_46ffe9ea3ee1_13 e :=
  gap_iff check_46ffe9ea3ee1_13 e
example : tests check_46ffe9ea3ee1_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十五条（节选）　临街建（构）筑物的外立面应当符合市容和环境卫生标准，
标准规范核对
-/
def check_4ea739918036_15 : Rule := ⟨.technical, "临街建（构）筑物的外立面", "符合", "市容和环境卫生标准", []⟩
theorem rule_4ea739918036_15 (e : Evidence) :
    review check_4ea739918036_15 e = .unmet ↔ gap check_4ea739918036_15 e :=
  gap_iff check_4ea739918036_15 e
example : tests check_4ea739918036_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十七条（节选）　城市景观照明应当符合市容和环境卫生标准。
标准规范核对
-/
def check_4ea739918036_17 : Rule := ⟨.technical, "城市景观照明", "符合", "市容和环境卫生标准", []⟩
theorem rule_4ea739918036_17 (e : Evidence) :
    review check_4ea739918036_17 e = .unmet ↔ gap check_4ea739918036_17 e :=
  gap_iff check_4ea739918036_17 e
example : tests check_4ea739918036_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十八条（节选）　户外广告的设置应当符合市容和环境卫生标准。
标准规范核对
-/
def check_4ea739918036_18 : Rule := ⟨.technical, "户外广告的设置", "符合", "市容和环境卫生标准", []⟩
theorem rule_4ea739918036_18 (e : Evidence) :
    review check_4ea739918036_18 e = .unmet ↔ gap check_4ea739918036_18 e :=
  gap_iff check_4ea739918036_18 e
example : tests check_4ea739918036_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第十条（节选）　编制城市规划管理技术规定应当符合国家、自治区有关建筑垃圾源头减量设计要求。
规定要求核对
-/
def check_896600d8b3fc_10 : Rule := ⟨.provisions, "编制城市规划管理技术规定", "符合", "国家、自治区有关建筑垃圾源头减量设计要求", []⟩
theorem rule_896600d8b3fc_10 (e : Evidence) :
    review check_896600d8b3fc_10 e = .unmet ↔ gap check_896600d8b3fc_10 e :=
  gap_iff check_896600d8b3fc_10 e
example : tests check_896600d8b3fc_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第十六条（节选）　道路停车泊位的设置应当遵循保障道路交通有序、安全、畅通的原则。
并列原则核对
-/
def check_834900aadf97_16 : Rule := ⟨.principles, "道路停车泊位的设置", "遵循", "保障道路交通有序", ["安全", "畅通"]⟩
theorem rule_834900aadf97_16 (e : Evidence) :
    review check_834900aadf97_16 e = .unmet ↔ gap check_834900aadf97_16 e :=
  gap_iff check_834900aadf97_16 e
example : tests check_834900aadf97_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第七条（节选）　养殖尾水排放应当符合国家、自治区排放标准。
标准规范核对
-/
def check_0afc9aad1b2a_7 : Rule := ⟨.technical, "养殖尾水排放", "符合", "国家、自治区排放标准", []⟩
theorem rule_0afc9aad1b2a_7 (e : Evidence) :
    review check_0afc9aad1b2a_7 e = .unmet ↔ gap check_0afc9aad1b2a_7 e :=
  gap_iff check_0afc9aad1b2a_7 e
example : tests check_0afc9aad1b2a_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三条（节选）　海岸带保护应当遵循陆海统筹、生态优先、科学规划、合理利用、强化监管、可持续发展的原则。
并列原则核对
-/
def check_dde4cba85065_3 : Rule := ⟨.principles, "海岸带保护", "遵循", "陆海统筹", ["生态优先", "科学规划", "合理利用", "强化监管", "可持续发展"]⟩
theorem rule_dde4cba85065_3 (e : Evidence) :
    review check_dde4cba85065_3 e = .unmet ↔ gap check_dde4cba85065_3 e :=
  gap_iff check_dde4cba85065_3 e
example : tests check_dde4cba85065_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第八条（节选）　海岸带保护专项规划是海岸带保护的基本依据，各种保护、利用与管理活动都应当符合规划的要求。
规划方案核对
-/
def check_dde4cba85065_8 : Rule := ⟨.planning, "海岸带保护专项规划是海岸带保护的基本依据，各种保护、利用与管理活动都", "符合", "规划的要求", []⟩
theorem rule_dde4cba85065_8 (e : Evidence) :
    review check_dde4cba85065_8 e = .unmet ↔ gap check_dde4cba85065_8 e :=
  gap_iff check_dde4cba85065_8 e
example : tests check_dde4cba85065_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
