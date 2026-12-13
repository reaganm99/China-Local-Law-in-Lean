import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第三条（节选）　凡在本省行政区域内的体育场所建设、使用和管理，均适用本条例。
地域边界与适用事项比对
-/
def check_c19d20ccd193_3 : Rule :=
  ⟨.area, "凡在本省行政区域内的", "体育场所建设、使用和管理"⟩
theorem rule_c19d20ccd193_3 (e : Evidence) :
    route check_c19d20ccd193_3 e = .matches ↔ e.sameVersion = true ∧ gate check_c19d20ccd193_3 e = .yes ∧
      e.matter check_c19d20ccd193_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c19d20ccd193_3 e
example : tests check_c19d20ccd193_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第二条（节选）　在本省行政区域内对企业、个体经济组织、民办非企业单位、劳务派遣单位等用人单位（以下简称用人单位）实施劳动保障监察，适用本条例。
地域边界与适用事项比对
-/
def check_87247e0a3ac6_2 : Rule :=
  ⟨.area, "在本省行政区域内", "对企业、个体经济组织、民办非企业单位、劳务派遣单位等用人单位（以下简称用人单位）实施劳动保障监察"⟩
theorem rule_87247e0a3ac6_2 (e : Evidence) :
    route check_87247e0a3ac6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_87247e0a3ac6_2 e = .yes ∧
      e.matter check_87247e0a3ac6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_87247e0a3ac6_2 e
example : tests check_87247e0a3ac6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三条（节选）　本条例适用于本省辖区内城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）和与之形成劳动关系的劳动者以及社会团体的专职人员（以下简称个人）。
地域边界与适用事项比对
-/
def check_fe251720b6fc_3 : Rule :=
  ⟨.area, "本省辖区内", "城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）和与之形成劳动关系的劳动者以及社会团体的专职人员（以下简称个人）"⟩
theorem rule_fe251720b6fc_3 (e : Evidence) :
    route check_fe251720b6fc_3 e = .matches ↔ e.sameVersion = true ∧ gate check_fe251720b6fc_3 e = .yes ∧
      e.matter check_fe251720b6fc_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fe251720b6fc_3 e
example : tests check_fe251720b6fc_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二条（节选）　在本省行政区域内从事奶牛饲养与基地建设，生牛奶销售、收购与加工，奶业管理与监督等活动，适用本条例。
地域边界与适用事项比对
-/
def check_0256bb63654b_2 : Rule :=
  ⟨.area, "在本省行政区域内", "从事奶牛饲养与基地建设，生牛奶销售、收购与加工，奶业管理与监督等活动"⟩
theorem rule_0256bb63654b_2 (e : Evidence) :
    route check_0256bb63654b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0256bb63654b_2 e = .yes ∧
      e.matter check_0256bb63654b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0256bb63654b_2 e
example : tests check_0256bb63654b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二条（节选）　本条例适用于本省行政区域内的遗体和眼角膜的捐献登记、接受、利用、处理及其相关的管理活动。
地域边界与适用事项比对
-/
def check_2890d68474e8_2 : Rule :=
  ⟨.area, "本省行政区域内的", "遗体和眼角膜的捐献登记、接受、利用、处理及其相关的管理活动"⟩
theorem rule_2890d68474e8_2 (e : Evidence) :
    route check_2890d68474e8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2890d68474e8_2 e = .yes ∧
      e.matter check_2890d68474e8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2890d68474e8_2 e
example : tests check_2890d68474e8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
