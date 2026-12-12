import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第三条（节选）　中小学校、幼儿园的规划和建设，应当坚持政府主导、科学规划、合理布局、统筹建设的原则，
并列原则核对
-/
def check_ac034c418a84_3 : Rule := ⟨.principles, "中小学校、幼儿园的规划和建设，", "坚持", "政府主导", ["科学规划", "合理布局", "统筹建设"]⟩
theorem rule_ac034c418a84_3 (e : Evidence) :
    review check_ac034c418a84_3 e = .unmet ↔ gap check_ac034c418a84_3 e :=
  gap_iff check_ac034c418a84_3 e
example : tests check_ac034c418a84_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十四条（节选）　开发利用旅游资源应当符合全域旅游发展规划，
规划方案核对
-/
def check_0c77b42616b3_14 : Rule := ⟨.planning, "开发利用旅游资源", "符合", "全域旅游发展规划", []⟩
theorem rule_0c77b42616b3_14 (e : Evidence) :
    review check_0c77b42616b3_14 e = .unmet ↔ gap check_0c77b42616b3_14 e :=
  gap_iff check_0c77b42616b3_14 e
example : tests check_0c77b42616b3_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十四条（节选）　新建、改建、扩建公园应当符合公园建设与保护专项规划。
规划方案核对
-/
def check_d5c8356ed507_14 : Rule := ⟨.planning, "新建、改建、扩建公园", "符合", "公园建设与保护专项规划", []⟩
theorem rule_d5c8356ed507_14 (e : Evidence) :
    review check_d5c8356ed507_14 e = .unmet ↔ gap check_d5c8356ed507_14 e :=
  gap_iff check_d5c8356ed507_14 e
example : tests check_d5c8356ed507_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十六条（节选）　公园内设置水、电、热、燃气、通信等管线和其他市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_d5c8356ed507_16 : Rule := ⟨.provisions, "公园内设置水、电、热、燃气、通信等管线和其他市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_d5c8356ed507_16 (e : Evidence) :
    review check_d5c8356ed507_16 e = .unmet ↔ gap check_d5c8356ed507_16 e :=
  gap_iff check_d5c8356ed507_16 e
example : tests check_d5c8356ed507_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十七条（节选）　公园内各类设施应当符合有关技术标准和设计规范，
标准规范核对
-/
def check_d5c8356ed507_17 : Rule := ⟨.technical, "公园内各类设施", "符合", "有关技术标准和设计规范", []⟩
theorem rule_d5c8356ed507_17 (e : Evidence) :
    review check_d5c8356ed507_17 e = .unmet ↔ gap check_d5c8356ed507_17 e :=
  gap_iff check_d5c8356ed507_17 e
example : tests check_d5c8356ed507_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十八条（节选）　公园内的经营者应当遵守公园管理制度，
规定要求核对
-/
def check_d5c8356ed507_28 : Rule := ⟨.provisions, "公园内的经营者", "遵守", "公园管理制度", []⟩
theorem rule_d5c8356ed507_28 (e : Evidence) :
    review check_d5c8356ed507_28 e = .unmet ↔ gap check_d5c8356ed507_28 e :=
  gap_iff check_d5c8356ed507_28 e
example : tests check_d5c8356ed507_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第三条（节选）　农村公路交通安全设施的建设管理应当遵循合理布局、科学设置、安全便民、配套建设、分级管理的原则。
并列原则核对
-/
def check_80e786fd73f1_3 : Rule := ⟨.principles, "农村公路交通安全设施的建设管理", "遵循", "合理布局", ["科学设置", "安全便民", "配套建设", "分级管理"]⟩
theorem rule_80e786fd73f1_3 (e : Evidence) :
    review check_80e786fd73f1_3 e = .unmet ↔ gap check_80e786fd73f1_3 e :=
  gap_iff check_80e786fd73f1_3 e
example : tests check_80e786fd73f1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第七条（节选）　农村公路交通安全设施的设计、施工应当符合国家技术标准和规范，
规定要求核对
-/
def check_80e786fd73f1_7 : Rule := ⟨.provisions, "农村公路交通安全设施的设计、施工", "符合", "国家技术标准和规范", []⟩
theorem rule_80e786fd73f1_7 (e : Evidence) :
    review check_80e786fd73f1_7 e = .unmet ↔ gap check_80e786fd73f1_7 e :=
  gap_iff check_80e786fd73f1_7 e
example : tests check_80e786fd73f1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十七条（节选）　北山范围内的开发建设项目，应当符合北山生态环境保护和利用规划，
规划方案核对
-/
def check_1083206f7556_17 : Rule := ⟨.planning, "北山范围内的开发建设项目，", "符合", "北山生态环境保护和利用规划", []⟩
theorem rule_1083206f7556_17 (e : Evidence) :
    review check_1083206f7556_17 e = .unmet ↔ gap check_1083206f7556_17 e :=
  gap_iff check_1083206f7556_17 e
example : tests check_1083206f7556_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十四条（节选）　新建的村（居）民住宅和乡村公共设施，应当符合规划要求，
规划方案核对
-/
def check_1083206f7556_24 : Rule := ⟨.planning, "新建的村（居）民住宅和乡村公共设施，", "符合", "规划要求", []⟩
theorem rule_1083206f7556_24 (e : Evidence) :
    review check_1083206f7556_24 e = .unmet ↔ gap check_1083206f7556_24 e :=
  gap_iff check_1083206f7556_24 e
example : tests check_1083206f7556_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十四条（节选）　对北山自然资源和人文资源进行旅游利用，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_1083206f7556_34 : Rule := ⟨.provisions, "对北山自然资源和人文资源进行旅游利用，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_1083206f7556_34 (e : Evidence) :
    review check_1083206f7556_34 e = .unmet ↔ gap check_1083206f7556_34 e :=
  gap_iff check_1083206f7556_34 e
example : tests check_1083206f7556_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十条（节选）　编制国土空间规划，应当符合法律、法规和国家相关规定，
规定要求核对
-/
def check_ad3f4c51018f_10 : Rule := ⟨.provisions, "编制国土空间规划，", "符合", "法律、法规和国家相关规定", []⟩
theorem rule_ad3f4c51018f_10 (e : Evidence) :
    review check_ad3f4c51018f_10 e = .unmet ↔ gap check_ad3f4c51018f_10 e :=
  gap_iff check_ad3f4c51018f_10 e
example : tests check_ad3f4c51018f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十一条（节选）　在城镇开发边界外的乡村区域进行建设，应当符合已批准的乡镇国土空间规划和村庄规划。
规划方案核对
-/
def check_ad3f4c51018f_21 : Rule := ⟨.planning, "在城镇开发边界外的乡村区域进行建设，", "符合", "已批准的乡镇国土空间规划和村庄规划", []⟩
theorem rule_ad3f4c51018f_21 (e : Evidence) :
    review check_ad3f4c51018f_21 e = .unmet ↔ gap check_ad3f4c51018f_21 e :=
  gap_iff check_ad3f4c51018f_21 e
example : tests check_ad3f4c51018f_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十一条（节选）　供水、排水、再生水、电力、通信、广播电视、热力、燃气、公共安全（含公共安全视频监控、交通安全技术设施）等管线及其附属设施应当遵循综合规划、统筹建设、信息共享、保障安全的原则，
并列原则核对
-/
def check_ad3f4c51018f_31 : Rule := ⟨.principles, "供水、排水、再生水、电力、通信、广播电视、热力、燃气、公共安全（含公共安全视频监控、交通安全技术设施）等管线及其附属设施", "遵循", "综合规划", ["统筹建设", "信息共享", "保障安全"]⟩
theorem rule_ad3f4c51018f_31 (e : Evidence) :
    review check_ad3f4c51018f_31 e = .unmet ↔ gap check_ad3f4c51018f_31 e :=
  gap_iff check_ad3f4c51018f_31 e
example : tests check_ad3f4c51018f_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十二条（节选）　城市建（构）筑物、道路、绿化、户外广告、夜景照明等的容貌建设与管理，应当符合国家规定的城市容貌标准。
标准规范核对
-/
def check_207f9aafe634_12 : Rule := ⟨.technical, "城市建（构）筑物、道路、绿化、户外广告、夜景照明等的容貌建设与管理，", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_207f9aafe634_12 (e : Evidence) :
    review check_207f9aafe634_12 e = .unmet ↔ gap check_207f9aafe634_12 e :=
  gap_iff check_207f9aafe634_12 e
example : tests check_207f9aafe634_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三条（节选）　大沙河保护应当坚持生态优先、绿色发展、科学规划、系统治理、保障安全的原则。
并列原则核对
-/
def check_dbc64dfbe1ad_3 : Rule := ⟨.principles, "大沙河保护", "坚持", "生态优先", ["绿色发展", "科学规划", "系统治理", "保障安全"]⟩
theorem rule_dbc64dfbe1ad_3 (e : Evidence) :
    review check_dbc64dfbe1ad_3 e = .unmet ↔ gap check_dbc64dfbe1ad_3 e :=
  gap_iff check_dbc64dfbe1ad_3 e
example : tests check_dbc64dfbe1ad_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
