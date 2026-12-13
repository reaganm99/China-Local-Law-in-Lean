import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二条（节选）　本自治区行政区域内的专利工作以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_eff5ff5e8164_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "专利工作以及相关活动"⟩
theorem rule_eff5ff5e8164_2 (e : Evidence) :
    route check_eff5ff5e8164_2 e = .matches ↔ e.sameVersion = true ∧ gate check_eff5ff5e8164_2 e = .yes ∧
      e.matter check_eff5ff5e8164_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_eff5ff5e8164_2 e
example : tests check_eff5ff5e8164_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二条（节选）　本自治区行政区域内中小企业促进工作适用本条例。
地域边界与适用事项比对
-/
def check_1d5c2d7c2c8b_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "中小企业促进工作"⟩
theorem rule_1d5c2d7c2c8b_2 (e : Evidence) :
    route check_1d5c2d7c2c8b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1d5c2d7c2c8b_2 e = .yes ∧
      e.matter check_1d5c2d7c2c8b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1d5c2d7c2c8b_2 e
example : tests check_1d5c2d7c2c8b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二条（节选）　本条例适用于本自治区行政区域内实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡统筹和融合发展等活动。
地域边界与适用事项比对
-/
def check_0abd633ae6c7_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡统筹和融合发展等活动"⟩
theorem rule_0abd633ae6c7_2 (e : Evidence) :
    route check_0abd633ae6c7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0abd633ae6c7_2 e = .yes ∧
      e.matter check_0abd633ae6c7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0abd633ae6c7_2 e
example : tests check_0abd633ae6c7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二条（节选）　本条例适用于本自治区行政区域内乡村规划、建设和管理活动。
地域边界与适用事项比对
-/
def check_0506156c8070_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "乡村规划、建设和管理活动"⟩
theorem rule_0506156c8070_2 (e : Evidence) :
    route check_0506156c8070_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0506156c8070_2 e = .yes ∧
      e.matter check_0506156c8070_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0506156c8070_2 e
example : tests check_0506156c8070_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二条（节选）　本自治区行政区域内通过人力资源市场求职、招聘和开展人力资源服务，以及对人力资源市场的培育、服务、规范和监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_9384ca51bc0b_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "通过人力资源市场求职、招聘和开展人力资源服务，以及对人力资源市场的培育、服务、规范和监督管理"⟩
theorem rule_9384ca51bc0b_2 (e : Evidence) :
    route check_9384ca51bc0b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9384ca51bc0b_2 e = .yes ∧
      e.matter check_9384ca51bc0b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9384ca51bc0b_2 e
example : tests check_9384ca51bc0b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二条（节选）　本自治区行政区域内的企业与职工开展工资集体协商，适用本条例。
地域边界与适用事项比对
-/
def check_666f3d3ea3ae_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "企业与职工开展工资集体协商"⟩
theorem rule_666f3d3ea3ae_2 (e : Evidence) :
    route check_666f3d3ea3ae_2 e = .matches ↔ e.sameVersion = true ∧ gate check_666f3d3ea3ae_2 e = .yes ∧
      e.matter check_666f3d3ea3ae_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_666f3d3ea3ae_2 e
example : tests check_666f3d3ea3ae_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第二条（节选）　本规定适用于本自治区行政区域内企业投资项目承诺制的实施及其服务、管理活动。
地域边界与适用事项比对
-/
def check_971ee6c30b3c_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "企业投资项目承诺制的实施及其服务、管理活动"⟩
theorem rule_971ee6c30b3c_2 (e : Evidence) :
    route check_971ee6c30b3c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_971ee6c30b3c_2 e = .yes ∧
      e.matter check_971ee6c30b3c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_971ee6c30b3c_2 e
example : tests check_971ee6c30b3c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第二条（节选）　自治区行政区域内的公共体育场地及机关、团体、学校和企业、事业单位的专用体育场地的建设和管理，适用本条例。
地域边界与适用事项比对
-/
def check_ad8573023733_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "公共体育场地及机关、团体、学校和企业、事业单位的专用体育场地的建设和管理"⟩
theorem rule_ad8573023733_2 (e : Evidence) :
    route check_ad8573023733_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ad8573023733_2 e = .yes ∧
      e.matter check_ad8573023733_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ad8573023733_2 e
example : tests check_ad8573023733_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二条（节选）　本自治区行政区域内水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_bb61ac1fccbc_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其监督管理"⟩
theorem rule_bb61ac1fccbc_2 (e : Evidence) :
    route check_bb61ac1fccbc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bb61ac1fccbc_2 e = .yes ∧
      e.matter check_bb61ac1fccbc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bb61ac1fccbc_2 e
example : tests check_bb61ac1fccbc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二条（节选）　本自治区行政区域内六堡茶的茶树种植、茶叶加工、标准制定、品牌建设、营销推广、产业发展等活动，适用本条例。
地域边界与适用事项比对
-/
def check_8100787380ef_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "六堡茶的茶树种植、茶叶加工、标准制定、品牌建设、营销推广、产业发展等活动"⟩
theorem rule_8100787380ef_2 (e : Evidence) :
    route check_8100787380ef_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8100787380ef_2 e = .yes ∧
      e.matter check_8100787380ef_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8100787380ef_2 e
example : tests check_8100787380ef_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二条（节选）　本自治区行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_9d2660b36a4d_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "养老服务及其扶持保障、监督管理等活动"⟩
theorem rule_9d2660b36a4d_2 (e : Evidence) :
    route check_9d2660b36a4d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9d2660b36a4d_2 e = .yes ∧
      e.matter check_9d2660b36a4d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9d2660b36a4d_2 e
example : tests check_9d2660b36a4d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二条（节选）　在本自治区行政区域内从事农业机械推广使用、社会化服务、科研开发、质量保障等活动，适用本条例。
地域边界与适用事项比对
-/
def check_b059cde410f3_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事农业机械推广使用、社会化服务、科研开发、质量保障等活动"⟩
theorem rule_b059cde410f3_2 (e : Evidence) :
    route check_b059cde410f3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b059cde410f3_2 e = .yes ∧
      e.matter check_b059cde410f3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b059cde410f3_2 e
example : tests check_b059cde410f3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二条（节选）　在本自治区行政区域内从事农村供水用水及其相关监督管理活动,适用本条例。
地域边界与适用事项比对
-/
def check_a762b80d8c52_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事农村供水用水及其相关监督管理活动,"⟩
theorem rule_a762b80d8c52_2 (e : Evidence) :
    route check_a762b80d8c52_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a762b80d8c52_2 e = .yes ∧
      e.matter check_a762b80d8c52_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a762b80d8c52_2 e
example : tests check_a762b80d8c52_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二条（节选）　本自治区行政区域内农村公路的规划、建设、养护、运营和管理及其相关工作，适用本条例。
地域边界与适用事项比对
-/
def check_b794883fe0ab_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "农村公路的规划、建设、养护、运营和管理及其相关工作"⟩
theorem rule_b794883fe0ab_2 (e : Evidence) :
    route check_b794883fe0ab_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b794883fe0ab_2 e = .yes ∧
      e.matter check_b794883fe0ab_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b794883fe0ab_2 e
example : tests check_b794883fe0ab_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二条（节选）　本自治区行政区域内古树名木的保护和管理，适用本条例。
地域边界与适用事项比对
-/
def check_84cb87b14cc1_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "古树名木的保护和管理"⟩
theorem rule_84cb87b14cc1_2 (e : Evidence) :
    route check_84cb87b14cc1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_84cb87b14cc1_2 e = .yes ∧
      e.matter check_84cb87b14cc1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_84cb87b14cc1_2 e
example : tests check_84cb87b14cc1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二条（节选）　本自治区行政区域内个人之间、个人与单位之间、单位之间发生的土地山林水利的所有权或者使用权纠纷（以下简称土地山林水利权属纠纷）的调解、处理适用本条例。
地域边界与适用事项比对
-/
def check_edea94233596_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "个人之间、个人与单位之间、单位之间发生的土地山林水利的所有权或者使用权纠纷（以下简称土地山林水利权属纠纷）的调解、处理"⟩
theorem rule_edea94233596_2 (e : Evidence) :
    route check_edea94233596_2 e = .matches ↔ e.sameVersion = true ∧ gate check_edea94233596_2 e = .yes ∧
      e.matter check_edea94233596_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_edea94233596_2 e
example : tests check_edea94233596_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的土壤污染防治及相关活动。
地域边界与适用事项比对
-/
def check_47c7ed41ecfb_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "土壤污染防治及相关活动"⟩
theorem rule_47c7ed41ecfb_2 (e : Evidence) :
    route check_47c7ed41ecfb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_47c7ed41ecfb_2 e = .yes ∧
      e.matter check_47c7ed41ecfb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_47c7ed41ecfb_2 e
example : tests check_47c7ed41ecfb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二条（节选）　本自治区行政区域内的城市建成区以及设区的市、县（市、区）人民政府确定实行城镇化管理的其他区域的城市管理综合执法以及监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_168518b7c9d2_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "城市建成区以及设区的市、县（市、区）人民政府确定实行城镇化管理的其他区域的城市管理综合执法以及监督管理活动"⟩
theorem rule_168518b7c9d2_2 (e : Evidence) :
    route check_168518b7c9d2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_168518b7c9d2_2 e = .yes ∧
      e.matter check_168518b7c9d2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_168518b7c9d2_2 e
example : tests check_168518b7c9d2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二条（节选）　本自治区行政区域内开展多元化解矛盾纠纷工作和有关活动适用本条例。
地域边界与适用事项比对
-/
def check_e482dc81a3c5_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "开展多元化解矛盾纠纷工作和有关活动"⟩
theorem rule_e482dc81a3c5_2 (e : Evidence) :
    route check_e482dc81a3c5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e482dc81a3c5_2 e = .yes ∧
      e.matter check_e482dc81a3c5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e482dc81a3c5_2 e
example : tests check_e482dc81a3c5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二条（节选）　本自治区行政区域内大数据发展及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_78b8edc354ce_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "大数据发展及其相关活动"⟩
theorem rule_78b8edc354ce_2 (e : Evidence) :
    route check_78b8edc354ce_2 e = .matches ↔ e.sameVersion = true ∧ gate check_78b8edc354ce_2 e = .yes ∧
      e.matter check_78b8edc354ce_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_78b8edc354ce_2 e
example : tests check_78b8edc354ce_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二条（节选）　在本自治区行政区域内进行招标投标活动,适用本办法。
地域边界与适用事项比对
-/
def check_a840c81e489b_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "进行招标投标活动,"⟩
theorem rule_a840c81e489b_2 (e : Evidence) :
    route check_a840c81e489b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a840c81e489b_2 e = .yes ∧
      e.matter check_a840c81e489b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a840c81e489b_2 e
example : tests check_a840c81e489b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二条（节选）　本办法适用于本自治区行政区域内在各级各类学校和其他教育机构中专门从事教育教学工作的教师。
地域边界与适用事项比对
-/
def check_dc5ccb12a94a_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "在各级各类学校和其他教育机构中专门从事教育教学工作的教师"⟩
theorem rule_dc5ccb12a94a_2 (e : Evidence) :
    route check_dc5ccb12a94a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dc5ccb12a94a_2 e = .yes ∧
      e.matter check_dc5ccb12a94a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dc5ccb12a94a_2 e
example : tests check_dc5ccb12a94a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二条（节选）　本自治区行政区域内老年人权益保障及其相关工作，适用本办法。
地域边界与适用事项比对
-/
def check_d3d3cafba063_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "老年人权益保障及其相关工作"⟩
theorem rule_d3d3cafba063_2 (e : Evidence) :
    route check_d3d3cafba063_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d3d3cafba063_2 e = .yes ∧
      e.matter check_d3d3cafba063_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d3d3cafba063_2 e
example : tests check_d3d3cafba063_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二条（节选）　本自治区行政区域内广播电视节目的采编、制作、播放、传输，广播电视运营服务以及互联网视听节目服务、公共视听载体播放视听节目服务等活动适用本条例。
地域边界与适用事项比对
-/
def check_8980488282e3_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "广播电视节目的采编、制作、播放、传输，广播电视运营服务以及互联网视听节目服务、公共视听载体播放视听节目服务等活动"⟩
theorem rule_8980488282e3_2 (e : Evidence) :
    route check_8980488282e3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8980488282e3_2 e = .yes ∧
      e.matter check_8980488282e3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8980488282e3_2 e
example : tests check_8980488282e3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二条（节选）　在本自治区行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。
地域边界与适用事项比对
-/
def check_36cb7aec25a5_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "开展志愿服务以及与志愿服务有关的活动"⟩
theorem rule_36cb7aec25a5_2 (e : Evidence) :
    route check_36cb7aec25a5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_36cb7aec25a5_2 e = .yes ∧
      e.matter check_36cb7aec25a5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_36cb7aec25a5_2 e
example : tests check_36cb7aec25a5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二条（节选）　本自治区行政区域内的投资引导、服务、保障、监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_589507efeda6_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "投资引导、服务、保障、监督管理等活动"⟩
theorem rule_589507efeda6_2 (e : Evidence) :
    route check_589507efeda6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_589507efeda6_2 e = .yes ∧
      e.matter check_589507efeda6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_589507efeda6_2 e
example : tests check_589507efeda6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二条（节选）　本自治区行政区域内文明行为促进及其相关工作，适用本条例。
地域边界与适用事项比对
-/
def check_641e3d33b94c_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "文明行为促进及其相关工作"⟩
theorem rule_641e3d33b94c_2 (e : Evidence) :
    route check_641e3d33b94c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_641e3d33b94c_2 e = .yes ∧
      e.matter check_641e3d33b94c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_641e3d33b94c_2 e
example : tests check_641e3d33b94c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二条（节选）　本办法适用于本自治区行政区域内村民委员会的选举工作。
地域边界与适用事项比对
-/
def check_94fa0fd9c1e6_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "村民委员会的选举工作"⟩
theorem rule_94fa0fd9c1e6_2 (e : Evidence) :
    route check_94fa0fd9c1e6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_94fa0fd9c1e6_2 e = .yes ∧
      e.matter check_94fa0fd9c1e6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_94fa0fd9c1e6_2 e
example : tests check_94fa0fd9c1e6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第二条（节选）　在本自治区行政区域内从事档案收集、整理、保护、利用及其监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_067042761f6a_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事档案收集、整理、保护、利用及其监督管理等活动"⟩
theorem rule_067042761f6a_2 (e : Evidence) :
    route check_067042761f6a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_067042761f6a_2 e = .yes ∧
      e.matter check_067042761f6a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_067042761f6a_2 e
example : tests check_067042761f6a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的殡葬活动及其管理。
地域边界与适用事项比对
-/
def check_357a4e09601b_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "殡葬活动及其管理"⟩
theorem rule_357a4e09601b_2 (e : Evidence) :
    route check_357a4e09601b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_357a4e09601b_2 e = .yes ∧
      e.matter check_357a4e09601b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_357a4e09601b_2 e
example : tests check_357a4e09601b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二条（节选）　在本自治区行政区域内从事民用建筑节能规划、设计、施工、监理、使用和监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_bc71b5b9cbe7_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事民用建筑节能规划、设计、施工、监理、使用和监督管理活动"⟩
theorem rule_bc71b5b9cbe7_2 (e : Evidence) :
    route check_bc71b5b9cbe7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bc71b5b9cbe7_2 e = .yes ∧
      e.matter check_bc71b5b9cbe7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bc71b5b9cbe7_2 e
example : tests check_bc71b5b9cbe7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二条（节选）　本自治区行政区域内的水利工程建设、运行、管理和保护，适用本条例。
地域边界与适用事项比对
-/
def check_2a70b631d5a6_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "水利工程建设、运行、管理和保护"⟩
theorem rule_2a70b631d5a6_2 (e : Evidence) :
    route check_2a70b631d5a6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2a70b631d5a6_2 e = .yes ∧
      e.matter check_2a70b631d5a6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2a70b631d5a6_2 e
example : tests check_2a70b631d5a6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二条（节选）　本自治区行政区域内水能资源的开发利用、管理和保护，适用本条例。
地域边界与适用事项比对
-/
def check_dcc5af0d7460_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "水能资源的开发利用、管理和保护"⟩
theorem rule_dcc5af0d7460_2 (e : Evidence) :
    route check_dcc5af0d7460_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dcc5af0d7460_2 e = .yes ∧
      e.matter check_dcc5af0d7460_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dcc5af0d7460_2 e
example : tests check_dcc5af0d7460_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二条（节选）　本规定适用于自治区行政区域内河道（包括湖泊、洼淀、人工水道、河道沟叉、行洪区、蓄滞洪区、感潮区、入海河口等）的整治、利用、保护等有关的管理活动。
地域边界与适用事项比对
-/
def check_43bbf5a33ccd_2 : Rule :=
  ⟨.area, "自治区行政区域内", "河道（包括湖泊、洼淀、人工水道、河道沟叉、行洪区、蓄滞洪区、感潮区、入海河口等）的整治、利用、保护等有关的管理活动"⟩
theorem rule_43bbf5a33ccd_2 (e : Evidence) :
    route check_43bbf5a33ccd_2 e = .matches ↔ e.sameVersion = true ∧ gate check_43bbf5a33ccd_2 e = .yes ∧
      e.matter check_43bbf5a33ccd_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_43bbf5a33ccd_2 e
example : tests check_43bbf5a33ccd_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二条（节选）　在本自治区行政区域内从事河道采砂及其管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_ef0837f3a3ad_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事河道采砂及其管理活动"⟩
theorem rule_ef0837f3a3ad_2 (e : Evidence) :
    route check_ef0837f3a3ad_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ef0837f3a3ad_2 e = .yes ∧
      e.matter check_ef0837f3a3ad_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ef0837f3a3ad_2 e
example : tests check_ef0837f3a3ad_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二条（节选）　本自治区行政区域内的法治宣传教育，适用本条例。
地域边界与适用事项比对
-/
def check_577d70d66d58_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "法治宣传教育"⟩
theorem rule_577d70d66d58_2 (e : Evidence) :
    route check_577d70d66d58_2 e = .matches ↔ e.sameVersion = true ∧ gate check_577d70d66d58_2 e = .yes ∧
      e.matter check_577d70d66d58_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_577d70d66d58_2 e
example : tests check_577d70d66d58_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二条（节选）　本自治区行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_e68db408a5d3_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "从事港口规划、建设、维护、经营、管理及其相关活动"⟩
theorem rule_e68db408a5d3_2 (e : Evidence) :
    route check_e68db408a5d3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e68db408a5d3_2 e = .yes ∧
      e.matter check_e68db408a5d3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e68db408a5d3_2 e
example : tests check_e68db408a5d3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二条（节选）　在本自治区行政区域内从事湿地保护、管理和利用等活动，适用本条例。
地域边界与适用事项比对
-/
def check_36065208b626_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事湿地保护、管理和利用等活动"⟩
theorem rule_36065208b626_2 (e : Evidence) :
    route check_36065208b626_2 e = .matches ↔ e.sameVersion = true ∧ gate check_36065208b626_2 e = .yes ∧
      e.matter check_36065208b626_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_36065208b626_2 e
example : tests check_36065208b626_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二条（节选）　本自治区行政区域内开展的爱国卫生运动适用本条例。
地域边界与适用事项比对
-/
def check_ffdad61ffdf1_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "开展的爱国卫生运动"⟩
theorem rule_ffdad61ffdf1_2 (e : Evidence) :
    route check_ffdad61ffdf1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ffdad61ffdf1_2 e = .yes ∧
      e.matter check_ffdad61ffdf1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ffdad61ffdf1_2 e
example : tests check_ffdad61ffdf1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二条（节选）　本自治区行政区域内保护和改善环境、防治污染和其他公害以及相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_bb557d6e4999_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "保护和改善环境、防治污染和其他公害以及相关监督管理活动"⟩
theorem rule_bb557d6e4999_2 (e : Evidence) :
    route check_bb557d6e4999_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bb557d6e4999_2 e = .yes ∧
      e.matter check_bb557d6e4999_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bb557d6e4999_2 e
example : tests check_bb557d6e4999_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二条（节选）　本自治区行政区域内知识产权创造、运用、保护、服务、管理以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_ce6ed26cd901_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "知识产权创造、运用、保护、服务、管理以及相关活动"⟩
theorem rule_ce6ed26cd901_2 (e : Evidence) :
    route check_ce6ed26cd901_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ce6ed26cd901_2 e = .yes ∧
      e.matter check_ce6ed26cd901_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ce6ed26cd901_2 e
example : tests check_ce6ed26cd901_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二条（节选）　本自治区行政区域内开展社会科学普及活动，适用本条例。
地域边界与适用事项比对
-/
def check_9bac753f9712_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "开展社会科学普及活动"⟩
theorem rule_9bac753f9712_2 (e : Evidence) :
    route check_9bac753f9712_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9bac753f9712_2 e = .yes ∧
      e.matter check_9bac753f9712_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9bac753f9712_2 e
example : tests check_9bac753f9712_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二条（节选）　本自治区行政区域内私营企业生产、经营活动和有关行政机关对私营企业的监督管理适用本条例。
地域边界与适用事项比对
-/
def check_7a9b32ae00ee_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "私营企业生产、经营活动和有关行政机关对私营企业的监督管理"⟩
theorem rule_7a9b32ae00ee_2 (e : Evidence) :
    route check_7a9b32ae00ee_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7a9b32ae00ee_2 e = .yes ∧
      e.matter check_7a9b32ae00ee_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7a9b32ae00ee_2 e
example : tests check_7a9b32ae00ee_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二条（节选）　本自治区行政区域内的国家机关、社会团体、企业事业单位、农村基层组织、其他组织以及公民开展或者参与科学技术普及(以下简称科普)活动，适用本条例。
地域边界与适用事项比对
-/
def check_a2780e125de7_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "国家机关、社会团体、企业事业单位、农村基层组织、其他组织以及公民开展或者参与科学技术普及(以下简称科普)活动"⟩
theorem rule_a2780e125de7_2 (e : Evidence) :
    route check_a2780e125de7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a2780e125de7_2 e = .yes ∧
      e.matter check_a2780e125de7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a2780e125de7_2 e
example : tests check_a2780e125de7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二条（节选）　在本自治区行政区域内从事科技创新及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_54b7a84fb807_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "从事科技创新及其相关活动"⟩
theorem rule_54b7a84fb807_2 (e : Evidence) :
    route check_54b7a84fb807_2 e = .matches ↔ e.sameVersion = true ∧ gate check_54b7a84fb807_2 e = .yes ∧
      e.matter check_54b7a84fb807_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_54b7a84fb807_2 e
example : tests check_54b7a84fb807_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二条（节选）　在本自治区行政区域内进行税收管理、税收协助、税收服务、税收监督等税收保障活动，均适用本条例。
地域边界与适用事项比对
-/
def check_7fee84fa050b_2 : Rule :=
  ⟨.area, "在本自治区行政区域内", "进行税收管理、税收协助、税收服务、税收监督等税收保障活动"⟩
theorem rule_7fee84fa050b_2 (e : Evidence) :
    route check_7fee84fa050b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7fee84fa050b_2 e = .yes ∧
      e.matter check_7fee84fa050b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7fee84fa050b_2 e
example : tests check_7fee84fa050b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二条（节选）　本自治区行政区域内红树林资源的保护和管理，适用本条例。
地域边界与适用事项比对
-/
def check_22f85990662f_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "红树林资源的保护和管理"⟩
theorem rule_22f85990662f_2 (e : Evidence) :
    route check_22f85990662f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_22f85990662f_2 e = .yes ∧
      e.matter check_22f85990662f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_22f85990662f_2 e
example : tests check_22f85990662f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的国家机关、社会团体、企业事业组织、其他经济组织、基层群众性自治组织、个体工商户和公民。
地域边界与适用事项比对
-/
def check_a95482820f0a_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "国家机关、社会团体、企业事业组织、其他经济组织、基层群众性自治组织、个体工商户和公民"⟩
theorem rule_a95482820f0a_2 (e : Evidence) :
    route check_a95482820f0a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a95482820f0a_2 e = .yes ∧
      e.matter check_a95482820f0a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a95482820f0a_2 e
example : tests check_a95482820f0a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二条（节选）　本自治区行政区域内各级各类职业学校教育和各种形式的职业培训以及相关管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_389391b7d573_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "各级各类职业学校教育和各种形式的职业培训以及相关管理活动"⟩
theorem rule_389391b7d573_2 (e : Evidence) :
    route check_389391b7d573_2 e = .matches ↔ e.sameVersion = true ∧ gate check_389391b7d573_2 e = .yes ∧
      e.matter check_389391b7d573_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_389391b7d573_2 e
example : tests check_389391b7d573_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二条（节选）　本自治区行政区域内开展艾滋病防治及其监督管理工作，适用本条例。
地域边界与适用事项比对
-/
def check_6bd0c9510954_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "开展艾滋病防治及其监督管理工作"⟩
theorem rule_6bd0c9510954_2 (e : Evidence) :
    route check_6bd0c9510954_2 e = .matches ↔ e.sameVersion = true ∧ gate check_6bd0c9510954_2 e = .yes ∧
      e.matter check_6bd0c9510954_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_6bd0c9510954_2 e
example : tests check_6bd0c9510954_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二条（节选）　本条例适用于自治区行政区域内的财政监督工作。
地域边界与适用事项比对
-/
def check_39c6fad0c7ba_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "财政监督工作"⟩
theorem rule_39c6fad0c7ba_2 (e : Evidence) :
    route check_39c6fad0c7ba_2 e = .matches ↔ e.sameVersion = true ∧ gate check_39c6fad0c7ba_2 e = .yes ∧
      e.matter check_39c6fad0c7ba_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_39c6fad0c7ba_2 e
example : tests check_39c6fad0c7ba_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的铁路安全管理活动。
地域边界与适用事项比对
-/
def check_2defe9659d0d_2 : Rule :=
  ⟨.area, "本自治区行政区域内的", "铁路安全管理活动"⟩
theorem rule_2defe9659d0d_2 (e : Evidence) :
    route check_2defe9659d0d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2defe9659d0d_2 e = .yes ∧
      e.matter check_2defe9659d0d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2defe9659d0d_2 e
example : tests check_2defe9659d0d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二条（节选）　本自治区行政区域内非物质文化遗产的保护、保存，适用本条例。
地域边界与适用事项比对
-/
def check_f7666d3403b1_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "非物质文化遗产的保护、保存"⟩
theorem rule_f7666d3403b1_2 (e : Evidence) :
    route check_f7666d3403b1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f7666d3403b1_2 e = .yes ∧
      e.matter check_f7666d3403b1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f7666d3403b1_2 e
example : tests check_f7666d3403b1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二条（节选）　本条例适用于本自治区行政区域内风景名胜区的设立、规划、建设、保护和管理。
地域边界与适用事项比对
-/
def check_ad85c9b891b0_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "风景名胜区的设立、规划、建设、保护和管理"⟩
theorem rule_ad85c9b891b0_2 (e : Evidence) :
    route check_ad85c9b891b0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ad85c9b891b0_2 e = .yes ∧
      e.matter check_ad85c9b891b0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ad85c9b891b0_2 e
example : tests check_ad85c9b891b0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二条（节选）　本自治区行政区域内高速公路的规划、建设、经营、服务、养护、使用和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_a940fc36abe8_2 : Rule :=
  ⟨.area, "本自治区行政区域内", "高速公路的规划、建设、经营、服务、养护、使用和管理等活动"⟩
theorem rule_a940fc36abe8_2 (e : Evidence) :
    route check_a940fc36abe8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a940fc36abe8_2 e = .yes ∧
      e.matter check_a940fc36abe8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a940fc36abe8_2 e
example : tests check_a940fc36abe8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
