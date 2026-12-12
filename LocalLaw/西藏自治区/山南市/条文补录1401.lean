import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十五条（节选）　新建、改建、扩建工程建设项目，其园林绿化用地面积占总用地面积比例应当符合国家生态园林城市标准。
标准规范核对
-/
def check_97f37fe3d4c7_15 : Rule := ⟨.technical, "新建、改建、扩建工程建设项目，其园林绿化用地面积占总用地面积比例", "符合", "国家生态园林城市标准", []⟩
theorem rule_97f37fe3d4c7_15 (e : Evidence) :
    review check_97f37fe3d4c7_15 e = .unmet ↔ gap check_97f37fe3d4c7_15 e :=
  gap_iff check_97f37fe3d4c7_15 e
example : tests check_97f37fe3d4c7_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十七条（节选）　造林绿化应当遵守造林技术规程，
标准规范核对
-/
def check_97f37fe3d4c7_17 : Rule := ⟨.technical, "造林绿化", "遵守", "造林技术规程", []⟩
theorem rule_97f37fe3d4c7_17 (e : Evidence) :
    review check_97f37fe3d4c7_17 e = .unmet ↔ gap check_97f37fe3d4c7_17 e :=
  gap_iff check_97f37fe3d4c7_17 e
example : tests check_97f37fe3d4c7_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十五条（节选）　绿化工程的设计、施工、监理，应当符合国家和本市有关设计、施工、监理的技术标准和规范，
规定要求核对
-/
def check_97f37fe3d4c7_35 : Rule := ⟨.provisions, "绿化工程的设计、施工、监理，", "符合", "国家和本市有关设计、施工、监理的技术标准和规范", []⟩
theorem rule_97f37fe3d4c7_35 (e : Evidence) :
    review check_97f37fe3d4c7_35 e = .unmet ↔ gap check_97f37fe3d4c7_35 e :=
  gap_iff check_97f37fe3d4c7_35 e
example : tests check_97f37fe3d4c7_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十九条（节选）　户外广告的设置，应当符合户外广告设施安全技术标准，
标准规范核对
-/
def check_45e070625b82_19 : Rule := ⟨.technical, "户外广告的设置，", "符合", "户外广告设施安全技术标准", []⟩
theorem rule_45e070625b82_19 (e : Evidence) :
    review check_45e070625b82_19 e = .unmet ↔ gap check_45e070625b82_19 e :=
  gap_iff check_45e070625b82_19 e
example : tests check_45e070625b82_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十条（节选）　建（构）筑物和其他设施应当符合国家规定的城市容貌标准，
标准规范核对
-/
def check_45e070625b82_20 : Rule := ⟨.technical, "建（构）筑物和其他设施", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_45e070625b82_20 (e : Evidence) :
    review check_45e070625b82_20 e = .unmet ↔ gap check_45e070625b82_20 e :=
  gap_iff check_45e070625b82_20 e
example : tests check_45e070625b82_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第五条（节选）　全市砂石料矿产资源开采、管理活动应当遵循可持续发展、科学规划、生态优先、绿色发展、规范开采、有效保护的原则。
并列原则核对
-/
def check_ad216f7c397d_5 : Rule := ⟨.principles, "全市砂石料矿产资源开采、管理活动", "遵循", "可持续发展", ["科学规划", "生态优先", "绿色发展", "规范开采", "有效保护"]⟩
theorem rule_ad216f7c397d_5 (e : Evidence) :
    review check_ad216f7c397d_5 e = .unmet ↔ gap check_ad216f7c397d_5 e :=
  gap_iff check_ad216f7c397d_5 e
example : tests check_ad216f7c397d_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第七条（节选）　砂石料矿产资源开采应当符合国土空间规划和矿产资源总体规划。
规划方案核对
-/
def check_ad216f7c397d_7 : Rule := ⟨.planning, "砂石料矿产资源开采", "符合", "国土空间规划和矿产资源总体规划", []⟩
theorem rule_ad216f7c397d_7 (e : Evidence) :
    review check_ad216f7c397d_7 e = .unmet ↔ gap check_ad216f7c397d_7 e :=
  gap_iff check_ad216f7c397d_7 e
example : tests check_ad216f7c397d_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第三条（节选）　羊卓雍错保护应当遵循保护优先、科学规划、严防严治的原则，
并列原则核对
-/
def check_0a781e34c219_3 : Rule := ⟨.principles, "羊卓雍错保护", "遵循", "保护优先", ["科学规划", "严防严治"]⟩
theorem rule_0a781e34c219_3 (e : Evidence) :
    review check_0a781e34c219_3 e = .unmet ↔ gap check_0a781e34c219_3 e :=
  gap_iff check_0a781e34c219_3 e
example : tests check_0a781e34c219_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十一条（节选）　雅鲁藏布江水资源开发利用应当符合水资源保护规划，
规划方案核对
-/
def check_c45053ce1cc2_11 : Rule := ⟨.planning, "雅鲁藏布江水资源开发利用", "符合", "水资源保护规划", []⟩
theorem rule_c45053ce1cc2_11 (e : Evidence) :
    review check_c45053ce1cc2_11 e = .unmet ↔ gap check_c45053ce1cc2_11 e :=
  gap_iff check_c45053ce1cc2_11 e
example : tests check_c45053ce1cc2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
