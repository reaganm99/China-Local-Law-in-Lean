import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四条（节选）　停车场的规划、建设、经营、使用以及相关管理活动应当遵循政府主导、统筹规划、配套建设、合法经营、依法管理、方便群众的原则。
并列原则核对
-/
def check_3a606ca755fe_4 : Rule := ⟨.principles, "停车场的规划、建设、经营、使用以及相关管理活动", "遵循", "政府主导", ["统筹规划", "配套建设", "合法经营", "依法管理", "方便群众"]⟩
theorem rule_3a606ca755fe_4 (e : Evidence) :
    review check_3a606ca755fe_4 e = .unmet ↔ gap check_3a606ca755fe_4 e :=
  gap_iff check_3a606ca755fe_4 e
example : tests check_3a606ca755fe_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三条（节选）　国际一流旅游城市建设应当遵循世界眼光、国际标准、生态优先、绿色发展、旅游先导、全域统筹的原则，
并列原则核对
-/
def check_c2c9a1e27bee_3 : Rule := ⟨.principles, "国际一流旅游城市建设", "遵循", "世界眼光", ["国际标准", "生态优先", "绿色发展", "旅游先导", "全域统筹"]⟩
theorem rule_c2c9a1e27bee_3 (e : Evidence) :
    review check_c2c9a1e27bee_3 e = .unmet ↔ gap check_c2c9a1e27bee_3 e :=
  gap_iff check_c2c9a1e27bee_3 e
example : tests check_c2c9a1e27bee_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十八条（节选）　入库重点旅游项目应当符合国际一流旅游城市发展规划要求，
规划方案核对
-/
def check_c2c9a1e27bee_38 : Rule := ⟨.planning, "入库重点旅游项目", "符合", "国际一流旅游城市发展规划要求", []⟩
theorem rule_c2c9a1e27bee_38 (e : Evidence) :
    review check_c2c9a1e27bee_38 e = .unmet ↔ gap check_c2c9a1e27bee_38 e :=
  gap_iff check_c2c9a1e27bee_38 e
example : tests check_c2c9a1e27bee_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十五条（节选）　排水管网窨井的设置与建设应当符合国家有关技术规范和安全标准。
标准规范核对
-/
def check_fad214dbd945_15 : Rule := ⟨.technical, "排水管网窨井的设置与建设", "符合", "国家有关技术规范和安全标准", []⟩
theorem rule_fad214dbd945_15 (e : Evidence) :
    review check_fad214dbd945_15 e = .unmet ↔ gap check_fad214dbd945_15 e :=
  gap_iff check_fad214dbd945_15 e
example : tests check_fad214dbd945_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第十八条（节选）　在山海关古城从事建设活动，应当符合保护规划和保护图则的要求，
规定要求核对
-/
def check_0dc296fb761a_18 : Rule := ⟨.provisions, "在山海关古城从事建设活动，", "符合", "保护规划和保护图则的要求", []⟩
theorem rule_0dc296fb761a_18 (e : Evidence) :
    review check_0dc296fb761a_18 e = .unmet ↔ gap check_0dc296fb761a_18 e :=
  gap_iff check_0dc296fb761a_18 e
example : tests check_0dc296fb761a_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三条（节选）　市容管理应当坚持统筹规划、分级负责、条块结合、属地管理、公众参与和社会监督的原则，
并列原则核对
-/
def check_8187ee855d7d_3 : Rule := ⟨.principles, "市容管理", "坚持", "统筹规划", ["分级负责", "条块结合", "属地管理", "公众参与和社会监督"]⟩
theorem rule_8187ee855d7d_3 (e : Evidence) :
    review check_8187ee855d7d_3 e = .unmet ↔ gap check_8187ee855d7d_3 e :=
  gap_iff check_8187ee855d7d_3 e
example : tests check_8187ee855d7d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十六条（节选）　市民应当遵守市、县（区）人民政府关于文明祭祀的有关规定，
规定要求核对
-/
def check_8187ee855d7d_36 : Rule := ⟨.provisions, "市民", "遵守", "市、县（区）人民政府关于文明祭祀的有关规定", []⟩
theorem rule_8187ee855d7d_36 (e : Evidence) :
    review check_8187ee855d7d_36 e = .unmet ↔ gap check_8187ee855d7d_36 e :=
  gap_iff check_8187ee855d7d_36 e
example : tests check_8187ee855d7d_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三条（节选）　旅游市场监督管理应当坚持政府主导、属地管理、部门联动、行业自律的原则，
并列原则核对
-/
def check_c815a808ddc9_3 : Rule := ⟨.principles, "旅游市场监督管理", "坚持", "政府主导", ["属地管理", "部门联动", "行业自律"]⟩
theorem rule_c815a808ddc9_3 (e : Evidence) :
    review check_c815a808ddc9_3 e = .unmet ↔ gap check_c815a808ddc9_3 e :=
  gap_iff check_c815a808ddc9_3 e
example : tests check_c815a808ddc9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十二条（节选）　旅行社和其他旅游经营者的名称、标牌应当符合国家、省相关规定，
规定要求核对
-/
def check_c815a808ddc9_12 : Rule := ⟨.provisions, "旅行社和其他旅游经营者的名称、标牌", "符合", "国家、省相关规定", []⟩
theorem rule_c815a808ddc9_12 (e : Evidence) :
    review check_c815a808ddc9_12 e = .unmet ↔ gap check_c815a808ddc9_12 e :=
  gap_iff check_c815a808ddc9_12 e
example : tests check_c815a808ddc9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四十四条（节选）　旅游客运车辆、船舶应当符合安全运营要求，
规定要求核对
-/
def check_c815a808ddc9_44 : Rule := ⟨.provisions, "旅游客运车辆、船舶", "符合", "安全运营要求", []⟩
theorem rule_c815a808ddc9_44 (e : Evidence) :
    review check_c815a808ddc9_44 e = .unmet ↔ gap check_c815a808ddc9_44 e :=
  gap_iff check_c815a808ddc9_44 e
example : tests check_c815a808ddc9_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十三条（节选）　城市建成区各类厕所的设计和建设应当符合城市公共厕所设计标准，
标准规范核对
-/
def check_56ab34e53f30_23 : Rule := ⟨.technical, "城市建成区各类厕所的设计和建设", "符合", "城市公共厕所设计标准", []⟩
theorem rule_56ab34e53f30_23 (e : Evidence) :
    review check_56ab34e53f30_23 e = .unmet ↔ gap check_56ab34e53f30_23 e :=
  gap_iff check_56ab34e53f30_23 e
example : tests check_56ab34e53f30_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第三条（节选）　产区保护应当坚持政府主导、生态优先、科学规划、特色发展、精品高端的原则。
并列原则核对
-/
def check_f0eaa9326ff2_3 : Rule := ⟨.principles, "产区保护", "坚持", "政府主导", ["生态优先", "科学规划", "特色发展", "精品高端"]⟩
theorem rule_f0eaa9326ff2_3 (e : Evidence) :
    review check_f0eaa9326ff2_3 e = .unmet ↔ gap check_f0eaa9326ff2_3 e :=
  gap_iff check_f0eaa9326ff2_3 e
example : tests check_f0eaa9326ff2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十三条（节选）　在酿酒葡萄种植区内使用农药、农用薄膜等农业投入品应当符合法律、法规规定和相关技术标准。
标准规范核对
-/
def check_f0eaa9326ff2_13 : Rule := ⟨.technical, "在酿酒葡萄种植区内使用农药、农用薄膜等农业投入品", "符合", "法律、法规规定和相关技术标准", []⟩
theorem rule_f0eaa9326ff2_13 (e : Evidence) :
    review check_f0eaa9326ff2_13 e = .unmet ↔ gap check_f0eaa9326ff2_13 e :=
  gap_iff check_f0eaa9326ff2_13 e
example : tests check_f0eaa9326ff2_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第三条（节选）　饮用水水源地保护应当坚持保护优先、科学规划、系统治理、稳定提高的原则，
并列原则核对
-/
def check_52659eff2075_3 : Rule := ⟨.principles, "饮用水水源地保护", "坚持", "保护优先", ["科学规划", "系统治理", "稳定提高"]⟩
theorem rule_52659eff2075_3 (e : Evidence) :
    review check_52659eff2075_3 e = .unmet ↔ gap check_52659eff2075_3 e :=
  gap_iff check_52659eff2075_3 e
example : tests check_52659eff2075_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十三条（节选）　开采地下水饮用水水源，应当遵守国家和本省有关地下水资源保护和开采的规定，
规定要求核对
-/
def check_52659eff2075_23 : Rule := ⟨.provisions, "开采地下水饮用水水源，", "遵守", "国家和本省有关地下水资源保护和开采的规定", []⟩
theorem rule_52659eff2075_23 (e : Evidence) :
    review check_52659eff2075_23 e = .unmet ↔ gap check_52659eff2075_23 e :=
  gap_iff check_52659eff2075_23 e
example : tests check_52659eff2075_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
