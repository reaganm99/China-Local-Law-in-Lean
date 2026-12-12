import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十二条（节选）　在伍姓湖保护范围内的建设项目和活动，应当符合伍姓湖生态保护与修复规划，
规划方案核对
-/
def check_20af533136c1_12 : Rule := ⟨.planning, "在伍姓湖保护范围内的建设项目和活动，", "符合", "伍姓湖生态保护与修复规划", []⟩
theorem rule_20af533136c1_12 (e : Evidence) :
    review check_20af533136c1_12 e = .unmet ↔ gap check_20af533136c1_12 e :=
  gap_iff check_20af533136c1_12 e
example : tests check_20af533136c1_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第三条（节选）　国家湿地公园保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_e4ea228da7ef_3 : Rule := ⟨.principles, "国家湿地公园保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_e4ea228da7ef_3 (e : Evidence) :
    review check_e4ea228da7ef_3 e = .unmet ↔ gap check_e4ea228da7ef_3 e :=
  gap_iff check_e4ea228da7ef_3 e
example : tests check_e4ea228da7ef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十六条（节选）　国家湿地公园范围内的建设项目，应当符合有关法律、法规的规定和国家湿地公园总体规划的要求，
规划方案核对
-/
def check_e4ea228da7ef_16 : Rule := ⟨.planning, "国家湿地公园范围内的建设项目，", "符合", "有关法律、法规的规定和国家湿地公园总体规划的要求", []⟩
theorem rule_e4ea228da7ef_16 (e : Evidence) :
    review check_e4ea228da7ef_16 e = .unmet ↔ gap check_e4ea228da7ef_16 e :=
  gap_iff check_e4ea228da7ef_16 e
example : tests check_e4ea228da7ef_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第七条（节选）　排放大气污染物的，应当符合排放标准，
标准规范核对
-/
def check_d04c33921bfa_7 : Rule := ⟨.technical, "排放大气污染物的，", "符合", "排放标准", []⟩
theorem rule_d04c33921bfa_7 (e : Evidence) :
    review check_d04c33921bfa_7 e = .unmet ↔ gap check_d04c33921bfa_7 e :=
  gap_iff check_d04c33921bfa_7 e
example : tests check_d04c33921bfa_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第四条（节选）　涑水河流域生态修复与保护应当坚持统一规划、保护优先、因地制宜、科学修复的原则。
并列原则核对
-/
def check_9e1b5bf1216a_4 : Rule := ⟨.principles, "涑水河流域生态修复与保护", "坚持", "统一规划", ["保护优先", "因地制宜", "科学修复"]⟩
theorem rule_9e1b5bf1216a_4 (e : Evidence) :
    review check_9e1b5bf1216a_4 e = .unmet ↔ gap check_9e1b5bf1216a_4 e :=
  gap_iff check_9e1b5bf1216a_4 e
example : tests check_9e1b5bf1216a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三条（节选）　电动自行车管理应当遵循保障安全、方便群众、源头管理、协同共治的原则。
并列原则核对
-/
def check_d2a646298fb4_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "保障安全", ["方便群众", "源头管理", "协同共治"]⟩
theorem rule_d2a646298fb4_3 (e : Evidence) :
    review check_d2a646298fb4_3 e = .unmet ↔ gap check_d2a646298fb4_3 e :=
  gap_iff check_d2a646298fb4_3 e
example : tests check_d2a646298fb4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第七条（节选）　在本市生产、销售的电动自行车和安全头盔应当符合强制性国家标准，
标准规范核对
-/
def check_d2a646298fb4_7 : Rule := ⟨.technical, "在本市生产、销售的电动自行车和安全头盔", "符合", "强制性国家标准", []⟩
theorem rule_d2a646298fb4_7 (e : Evidence) :
    review check_d2a646298fb4_7 e = .unmet ↔ gap check_d2a646298fb4_7 e :=
  gap_iff check_d2a646298fb4_7 e
example : tests check_d2a646298fb4_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十五条（节选）　电动自行车集中停放场所和集中充电设施的规划建设应当符合消防安全规定。
规定要求核对
-/
def check_d2a646298fb4_25 : Rule := ⟨.provisions, "电动自行车集中停放场所和集中充电设施的规划建设", "符合", "消防安全规定", []⟩
theorem rule_d2a646298fb4_25 (e : Evidence) :
    review check_d2a646298fb4_25 e = .unmet ↔ gap check_d2a646298fb4_25 e :=
  gap_iff check_d2a646298fb4_25 e
example : tests check_d2a646298fb4_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第五条（节选）　电梯生产、使用、维护保养、检验、检测单位从事相应活动应当符合法律、法规以及安全技术规范、标准的要求。
规定要求核对
-/
def check_06d3b005f081_5 : Rule := ⟨.provisions, "电梯生产、使用、维护保养、检验、检测单位从事相应活动", "符合", "法律、法规以及安全技术规范、标准的要求", []⟩
theorem rule_06d3b005f081_5 (e : Evidence) :
    review check_06d3b005f081_5 e = .unmet ↔ gap check_06d3b005f081_5 e :=
  gap_iff check_06d3b005f081_5 e
example : tests check_06d3b005f081_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十七条（节选）　加装的电梯应当符合有关法律、法规和相关技术标准的规定，
规定要求核对
-/
def check_06d3b005f081_17 : Rule := ⟨.provisions, "加装的电梯", "符合", "有关法律、法规和相关技术标准的规定", []⟩
theorem rule_06d3b005f081_17 (e : Evidence) :
    review check_06d3b005f081_17 e = .unmet ↔ gap check_06d3b005f081_17 e :=
  gap_iff check_06d3b005f081_17 e
example : tests check_06d3b005f081_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第三条（节选）　盐湖保护应当遵循保护优先、统一规划、严格管理、合理利用的原则，
并列原则核对
-/
def check_4e761cd0c6ec_3 : Rule := ⟨.principles, "盐湖保护", "遵循", "保护优先", ["统一规划", "严格管理", "合理利用"]⟩
theorem rule_4e761cd0c6ec_3 (e : Evidence) :
    review check_4e761cd0c6ec_3 e = .unmet ↔ gap check_4e761cd0c6ec_3 e :=
  gap_iff check_4e761cd0c6ec_3 e
example : tests check_4e761cd0c6ec_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十二条（节选）　遗址建设控制地带内的建设工程，其形式、高度、体量、色调应当符合遗址保护规划要求，
规划方案核对
-/
def check_66cb47dcb11d_22 : Rule := ⟨.planning, "遗址建设控制地带内的建设工程，其形式、高度、体量、色调", "符合", "遗址保护规划要求", []⟩
theorem rule_66cb47dcb11d_22 (e : Evidence) :
    review check_66cb47dcb11d_22 e = .unmet ↔ gap check_66cb47dcb11d_22 e :=
  gap_iff check_66cb47dcb11d_22 e
example : tests check_66cb47dcb11d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
