import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三条（节选）　停车管理应当遵循政府主导、社会共治、科学规划、便民高效的原则，
并列原则核对
-/
def check_03b784ddc9c4_3 : Rule := ⟨.principles, "停车管理", "遵循", "政府主导", ["社会共治", "科学规划", "便民高效"]⟩
theorem rule_03b784ddc9c4_3 (e : Evidence) :
    review check_03b784ddc9c4_3 e = .unmet ↔ gap check_03b784ddc9c4_3 e :=
  gap_iff check_03b784ddc9c4_3 e
example : tests check_03b784ddc9c4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十五条（节选）　养老服务设施布局专项规划应当符合国民经济和社会发展规划、国土空间规划以及基本公共服务体系建设规划，
规划方案核对
-/
def check_b2f8fe3a0bd9_15 : Rule := ⟨.planning, "养老服务设施布局专项规划", "符合", "国民经济和社会发展规划、国土空间规划以及基本公共服务体系建设规划", []⟩
theorem rule_b2f8fe3a0bd9_15 (e : Evidence) :
    review check_b2f8fe3a0bd9_15 e = .unmet ↔ gap check_b2f8fe3a0bd9_15 e :=
  gap_iff check_b2f8fe3a0bd9_15 e
example : tests check_b2f8fe3a0bd9_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十九条（节选）　鼓励开展城市设计，城市设计应当符合省人民政府城乡规划主管部门制定的城市设计技术规范。
标准规范核对
-/
def check_28c886dec12c_19 : Rule := ⟨.technical, "鼓励开展城市设计，城市设计", "符合", "省人民政府城乡规划主管部门制定的城市设计技术规范", []⟩
theorem rule_28c886dec12c_19 (e : Evidence) :
    review check_28c886dec12c_19 e = .unmet ↔ gap check_28c886dec12c_19 e :=
  gap_iff check_28c886dec12c_19 e
example : tests check_28c886dec12c_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十二条（节选）　各类开发区和城市新区的开发和建设应当符合城市、镇总体规划，
规划方案核对
-/
def check_28c886dec12c_22 : Rule := ⟨.planning, "各类开发区和城市新区的开发和建设", "符合", "城市、镇总体规划", []⟩
theorem rule_28c886dec12c_22 (e : Evidence) :
    review check_28c886dec12c_22 e = .unmet ↔ gap check_28c886dec12c_22 e :=
  gap_iff check_28c886dec12c_22 e
example : tests check_28c886dec12c_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第九条（节选）　旅游发展规划应当符合上一级旅游发展规划，
规划方案核对
-/
def check_823df23ae0bf_9 : Rule := ⟨.planning, "旅游发展规划", "符合", "上一级旅游发展规划", []⟩
theorem rule_823df23ae0bf_9 (e : Evidence) :
    review check_823df23ae0bf_9 e = .unmet ↔ gap check_823df23ae0bf_9 e :=
  gap_iff check_823df23ae0bf_9 e
example : tests check_823df23ae0bf_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十二条（节选）　编制旅游发展规划和专项规划，应当遵循统一规划、整体布局、优化利用、分步实施的原则，
并列原则核对
-/
def check_823df23ae0bf_12 : Rule := ⟨.principles, "编制旅游发展规划和专项规划，", "遵循", "统一规划", ["整体布局", "优化利用", "分步实施"]⟩
theorem rule_823df23ae0bf_12 (e : Evidence) :
    review check_823df23ae0bf_12 e = .unmet ↔ gap check_823df23ae0bf_12 e :=
  gap_iff check_823df23ae0bf_12 e
example : tests check_823df23ae0bf_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十四条（节选）　开发旅游项目应当符合旅游发展规划，
规划方案核对
-/
def check_823df23ae0bf_14 : Rule := ⟨.planning, "开发旅游项目", "符合", "旅游发展规划", []⟩
theorem rule_823df23ae0bf_14 (e : Evidence) :
    review check_823df23ae0bf_14 e = .unmet ↔ gap check_823df23ae0bf_14 e :=
  gap_iff check_823df23ae0bf_14 e
example : tests check_823df23ae0bf_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十四条（节选）　国家综合性消防救援队伍人员、政府专职消防救援队伍人员和单位专职消防队人员的职业健康保障，应当符合国家和省有关标准。
标准规范核对
-/
def check_95551916b0be_14 : Rule := ⟨.technical, "国家综合性消防救援队伍人员、政府专职消防救援队伍人员和单位专职消防队人员的职业健康保障，", "符合", "国家和省有关标准", []⟩
theorem rule_95551916b0be_14 (e : Evidence) :
    review check_95551916b0be_14 e = .unmet ↔ gap check_95551916b0be_14 e :=
  gap_iff check_95551916b0be_14 e
example : tests check_95551916b0be_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第十二条（节选）　新建、改建、扩建的居民建筑、公共建筑、公共场所、交通运输设施等安装电梯，应当符合无障碍设施工程建设标准，
标准规范核对
-/
def check_47ce0af61449_12 : Rule := ⟨.technical, "新建、改建、扩建的居民建筑、公共建筑、公共场所、交通运输设施等安装电梯，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_47ce0af61449_12 (e : Evidence) :
    review check_47ce0af61449_12 e = .unmet ↔ gap check_47ce0af61449_12 e :=
  gap_iff check_47ce0af61449_12 e
example : tests check_47ce0af61449_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十八条（节选）　禁养区、限养区之外新建、改建和扩建畜禽养殖场（小区），应当符合畜禽养殖业发展规划和畜禽养殖污染防治规划，
规划方案核对
-/
def check_7429da386683_18 : Rule := ⟨.planning, "禁养区、限养区之外新建、改建和扩建畜禽养殖场（小区），", "符合", "畜禽养殖业发展规划和畜禽养殖污染防治规划", []⟩
theorem rule_7429da386683_18 (e : Evidence) :
    review check_7429da386683_18 e = .unmet ↔ gap check_7429da386683_18 e :=
  gap_iff check_7429da386683_18 e
example : tests check_7429da386683_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十一条（节选）　饮用水工程项目应当符合城乡供水专项规划的要求，
规划方案核对
-/
def check_10e8fa9cbdc0_11 : Rule := ⟨.planning, "饮用水工程项目", "符合", "城乡供水专项规划的要求", []⟩
theorem rule_10e8fa9cbdc0_11 (e : Evidence) :
    review check_10e8fa9cbdc0_11 e = .unmet ↔ gap check_10e8fa9cbdc0_11 e :=
  gap_iff check_10e8fa9cbdc0_11 e
example : tests check_10e8fa9cbdc0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十八条（节选）　饮用水水质应当符合国家生活饮用水卫生标准；
标准规范核对
-/
def check_10e8fa9cbdc0_18 : Rule := ⟨.technical, "饮用水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_10e8fa9cbdc0_18 (e : Evidence) :
    review check_10e8fa9cbdc0_18 e = .unmet ↔ gap check_10e8fa9cbdc0_18 e :=
  gap_iff check_10e8fa9cbdc0_18 e
example : tests check_10e8fa9cbdc0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十二条（节选）　利用黄海湿地资源从事生态旅游、科普教育以及维护黄海湿地生态平衡的农业生产活动，应当符合黄海湿地保护规划的要求。
规划方案核对
-/
def check_621d53efe274_22 : Rule := ⟨.planning, "利用黄海湿地资源从事生态旅游、科普教育以及维护黄海湿地生态平衡的农业生产活动，", "符合", "黄海湿地保护规划的要求", []⟩
theorem rule_621d53efe274_22 (e : Evidence) :
    review check_621d53efe274_22 e = .unmet ↔ gap check_621d53efe274_22 e :=
  gap_iff check_621d53efe274_22 e
example : tests check_621d53efe274_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
