import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十三条（节选）　徽州古城建设控制区、风貌协调区和环境协调区内新建、改建、扩建的建筑物、构筑物，应当符合保护规划确定的建设控制要求。
规定要求核对
-/
def check_e00c3f7fa86a_13 : Rule := ⟨.provisions, "徽州古城建设控制区、风貌协调区和环境协调区内新建、改建、扩建的建筑物、构筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_e00c3f7fa86a_13 (e : Evidence) :
    review check_e00c3f7fa86a_13 e = .unmet ↔ gap check_e00c3f7fa86a_13 e :=
  gap_iff check_e00c3f7fa86a_13 e
example : tests check_e00c3f7fa86a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第十二条（节选）　农药经营者、使用者在储存、运输、销售、使用、处置农药过程中，应当遵守国家有关规定，
规定要求核对
-/
def check_d8cbff785e51_12 : Rule := ⟨.provisions, "农药经营者、使用者在储存、运输、销售、使用、处置农药过程中，", "遵守", "国家有关规定", []⟩
theorem rule_d8cbff785e51_12 (e : Evidence) :
    review check_d8cbff785e51_12 e = .unmet ↔ gap check_d8cbff785e51_12 e :=
  gap_iff check_d8cbff785e51_12 e
example : tests check_d8cbff785e51_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第二十条（节选）　单位和个人自用非经营性船舶，应当符合安全和环境保护的要求，
规定要求核对
-/
def check_11481a4da9fc_20 : Rule := ⟨.provisions, "单位和个人自用非经营性船舶，", "符合", "安全和环境保护的要求", []⟩
theorem rule_11481a4da9fc_20 (e : Evidence) :
    review check_11481a4da9fc_20 e = .unmet ↔ gap check_11481a4da9fc_20 e :=
  gap_iff check_11481a4da9fc_20 e
example : tests check_11481a4da9fc_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第三条（节选）　屯溪老街的保护、管理和利用，应当遵循科学规划、严格保护、分类管理、合理利用的原则，
并列原则核对
-/
def check_0a4f9a15755d_3 : Rule := ⟨.principles, "屯溪老街的保护、管理和利用，", "遵循", "科学规划", ["严格保护", "分类管理", "合理利用"]⟩
theorem rule_0a4f9a15755d_3 (e : Evidence) :
    review check_0a4f9a15755d_3 e = .unmet ↔ gap check_0a4f9a15755d_3 e :=
  gap_iff check_0a4f9a15755d_3 e
example : tests check_0a4f9a15755d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十九条（节选）　徽州文书档案属于文物的，其保护和利用应当符合文物保护法律法规的相关规定。
规定要求核对
-/
def check_29a86f92f04e_29 : Rule := ⟨.provisions, "徽州文书档案属于文物的，其保护和利用", "符合", "文物保护法律法规的相关规定", []⟩
theorem rule_29a86f92f04e_29 (e : Evidence) :
    review check_29a86f92f04e_29 e = .unmet ↔ gap check_29a86f92f04e_29 e :=
  gap_iff check_29a86f92f04e_29 e
example : tests check_29a86f92f04e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十九条（节选）　民宿建筑应当符合国家有关房屋质量和结构安全的标准和要求。
规定要求核对
-/
def check_2b9aee0fd7bf_19 : Rule := ⟨.provisions, "民宿建筑", "符合", "国家有关房屋质量和结构安全的标准和要求", []⟩
theorem rule_2b9aee0fd7bf_19 (e : Evidence) :
    review check_2b9aee0fd7bf_19 e = .unmet ↔ gap check_2b9aee0fd7bf_19 e :=
  gap_iff check_2b9aee0fd7bf_19 e
example : tests check_2b9aee0fd7bf_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第二十条（节选）　利用其他建筑进行改造的民宿，其消防安全应当符合相应规范和标准。
标准规范核对
-/
def check_2b9aee0fd7bf_20 : Rule := ⟨.technical, "利用其他建筑进行改造的民宿，其消防安全", "符合", "相应规范和标准", []⟩
theorem rule_2b9aee0fd7bf_20 (e : Evidence) :
    review check_2b9aee0fd7bf_20 e = .unmet ↔ gap check_2b9aee0fd7bf_20 e :=
  gap_iff check_2b9aee0fd7bf_20 e
example : tests check_2b9aee0fd7bf_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第三条（节选）　风景区的保护和管理应当遵循科学规划、统一管理、严格保护、合理利用的原则。
并列原则核对
-/
def check_cd4986b2bce7_3 : Rule := ⟨.principles, "风景区的保护和管理", "遵循", "科学规划", ["统一管理", "严格保护", "合理利用"]⟩
theorem rule_cd4986b2bce7_3 (e : Evidence) :
    review check_cd4986b2bce7_3 e = .unmet ↔ gap check_cd4986b2bce7_3 e :=
  gap_iff check_cd4986b2bce7_3 e
example : tests check_cd4986b2bce7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第九条（节选）　风景区内的单位、居民、道士和游客都应当遵守风景区各项管理规定，
规定要求核对
-/
def check_cd4986b2bce7_9 : Rule := ⟨.provisions, "风景区内的单位、居民、道士和游客都", "遵守", "风景区各项管理规定", []⟩
theorem rule_cd4986b2bce7_9 (e : Evidence) :
    review check_cd4986b2bce7_9 e = .unmet ↔ gap check_cd4986b2bce7_9 e :=
  gap_iff check_cd4986b2bce7_9 e
example : tests check_cd4986b2bce7_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十四条（节选）　核心景区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳篷、遮雨篷、空调外机、油烟机、排气扇（管）等，应当符合管委会统一规范。
规定要求核对
-/
def check_cd4986b2bce7_14 : Rule := ⟨.provisions, "核心景区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳篷、遮雨篷、空调外机、油烟机、排气扇（管）等，", "符合", "管委会统一规范", []⟩
theorem rule_cd4986b2bce7_14 (e : Evidence) :
    review check_cd4986b2bce7_14 e = .unmet ↔ gap check_cd4986b2bce7_14 e :=
  gap_iff check_cd4986b2bce7_14 e
example : tests check_cd4986b2bce7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
