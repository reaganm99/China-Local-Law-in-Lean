import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三条（节选）　农村房屋建设应当遵循规划先行、先批后建、节约土地、标准控制的原则。
并列原则核对
-/
def check_62e80ebdc2cd_3 : Rule := ⟨.principles, "农村房屋建设", "遵循", "规划先行", ["先批后建", "节约土地", "标准控制"]⟩
theorem rule_62e80ebdc2cd_3 (e : Evidence) :
    review check_62e80ebdc2cd_3 e = .unmet ↔ gap check_62e80ebdc2cd_3 e :=
  gap_iff check_62e80ebdc2cd_3 e
example : tests check_62e80ebdc2cd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第五条（节选）　农村房屋建设应当符合乡（镇）国土空间规划、村庄规划，
规划方案核对
-/
def check_62e80ebdc2cd_5 : Rule := ⟨.planning, "农村房屋建设", "符合", "乡（镇）国土空间规划、村庄规划", []⟩
theorem rule_62e80ebdc2cd_5 (e : Evidence) :
    review check_62e80ebdc2cd_5 e = .unmet ↔ gap check_62e80ebdc2cd_5 e :=
  gap_iff check_62e80ebdc2cd_5 e
example : tests check_62e80ebdc2cd_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第八条（节选）　开发、利用地下水，应当符合地下水利用与保护规划，
规划方案核对
-/
def check_869dfc596e89_8 : Rule := ⟨.planning, "开发、利用地下水，", "符合", "地下水利用与保护规划", []⟩
theorem rule_869dfc596e89_8 (e : Evidence) :
    review check_869dfc596e89_8 e = .unmet ↔ gap check_869dfc596e89_8 e :=
  gap_iff check_869dfc596e89_8 e
example : tests check_869dfc596e89_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第四条（节选）　畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理，应当符合国家有关畜禽养殖污染防治的要求，
规定要求核对
-/
def check_bbfb52fcf1b7_4 : Rule := ⟨.provisions, "畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理，", "符合", "国家有关畜禽养殖污染防治的要求", []⟩
theorem rule_bbfb52fcf1b7_4 (e : Evidence) :
    review check_bbfb52fcf1b7_4 e = .unmet ↔ gap check_bbfb52fcf1b7_4 e :=
  gap_iff check_bbfb52fcf1b7_4 e
example : tests check_bbfb52fcf1b7_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十二条（节选）　入家老年人应当遵守法律、法规以及颐养之家管理制度。
规定要求核对
-/
def check_0ea7872f2569_22 : Rule := ⟨.provisions, "入家老年人", "遵守", "法律、法规以及颐养之家管理制度", []⟩
theorem rule_0ea7872f2569_22 (e : Evidence) :
    review check_0ea7872f2569_22 e = .unmet ↔ gap check_0ea7872f2569_22 e :=
  gap_iff check_0ea7872f2569_22 e
example : tests check_0ea7872f2569_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第四条（节选）　森林公园的保护应当遵循严格保护、科学规划、统一管理的原则。
并列原则核对
-/
def check_cc1afb0255c4_4 : Rule := ⟨.principles, "森林公园的保护", "遵循", "严格保护", ["科学规划", "统一管理"]⟩
theorem rule_cc1afb0255c4_4 (e : Evidence) :
    review check_cc1afb0255c4_4 e = .unmet ↔ gap check_cc1afb0255c4_4 e :=
  gap_iff check_cc1afb0255c4_4 e
example : tests check_cc1afb0255c4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
