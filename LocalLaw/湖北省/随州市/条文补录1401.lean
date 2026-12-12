import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十九条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建(构)筑物时，应当符合历史文化街区保护规划，
规划方案核对
-/
def check_9c8f83b0b965_19 : Rule := ⟨.planning, "在历史文化街区建设控制地带内新建、扩建、改建建(构)筑物时，", "符合", "历史文化街区保护规划", []⟩
theorem rule_9c8f83b0b965_19 (e : Evidence) :
    review check_9c8f83b0b965_19 e = .unmet ↔ gap check_9c8f83b0b965_19 e :=
  gap_iff check_9c8f83b0b965_19 e
example : tests check_9c8f83b0b965_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十八条（节选）　利用古银杏树资源应当符合古银杏树保护规划，
规划方案核对
-/
def check_c530c4d65959_18 : Rule := ⟨.planning, "利用古银杏树资源", "符合", "古银杏树保护规划", []⟩
theorem rule_c530c4d65959_18 (e : Evidence) :
    review check_c530c4d65959_18 e = .unmet ↔ gap check_c530c4d65959_18 e :=
  gap_iff check_c530c4d65959_18 e
example : tests check_c530c4d65959_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、保护优先、综合治理、强化监管、权责统一、确保安全的原则，
并列原则核对
-/
def check_2700e951775a_3 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "科学规划", ["保护优先", "综合治理", "强化监管", "权责统一", "确保安全"]⟩
theorem rule_2700e951775a_3 (e : Evidence) :
    review check_2700e951775a_3 e = .unmet ↔ gap check_2700e951775a_3 e :=
  gap_iff check_2700e951775a_3 e
example : tests check_2700e951775a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三条（节选）　府澴河流域保护应当坚持生态优先、绿色发展、统筹协调、科学规划、系统治理的原则。
并列原则核对
-/
def check_df40b98d88bb_3 : Rule := ⟨.principles, "府澴河流域保护", "坚持", "生态优先", ["绿色发展", "统筹协调", "科学规划", "系统治理"]⟩
theorem rule_df40b98d88bb_3 (e : Evidence) :
    review check_df40b98d88bb_3 e = .unmet ↔ gap check_df40b98d88bb_3 e :=
  gap_iff check_df40b98d88bb_3 e
example : tests check_df40b98d88bb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十三条（节选）　利用非常规水源应当符合相应用途的水质标准。
标准规范核对
-/
def check_df40b98d88bb_23 : Rule := ⟨.technical, "利用非常规水源", "符合", "相应用途的水质标准", []⟩
theorem rule_df40b98d88bb_23 (e : Evidence) :
    review check_df40b98d88bb_23 e = .unmet ↔ gap check_df40b98d88bb_23 e :=
  gap_iff check_df40b98d88bb_23 e
example : tests check_df40b98d88bb_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十一条（节选）　在曾随文化遗址建设控制地带内进行工程建设的，其高度、体量、外观、色调应当符合遗址保护规划有关规定。
规定要求核对
-/
def check_8fa10b9555eb_11 : Rule := ⟨.provisions, "在曾随文化遗址建设控制地带内进行工程建设的，其高度、体量、外观、色调", "符合", "遗址保护规划有关规定", []⟩
theorem rule_8fa10b9555eb_11 (e : Evidence) :
    review check_8fa10b9555eb_11 e = .unmet ↔ gap check_8fa10b9555eb_11 e :=
  gap_iff check_8fa10b9555eb_11 e
example : tests check_8fa10b9555eb_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十五条（节选）　曾随文化遗址的利用应当符合曾随文化遗址保护规划，
规划方案核对
-/
def check_8fa10b9555eb_15 : Rule := ⟨.planning, "曾随文化遗址的利用", "符合", "曾随文化遗址保护规划", []⟩
theorem rule_8fa10b9555eb_15 (e : Evidence) :
    review check_8fa10b9555eb_15 e = .unmet ↔ gap check_8fa10b9555eb_15 e :=
  gap_iff check_8fa10b9555eb_15 e
example : tests check_8fa10b9555eb_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第四条（节选）　机动车停车管理应当坚持科学规划、合理供给、智能引导、有效使用、方便公众的原则，
并列原则核对
-/
def check_daadd49ada24_4 : Rule := ⟨.principles, "机动车停车管理", "坚持", "科学规划", ["合理供给", "智能引导", "有效使用", "方便公众"]⟩
theorem rule_daadd49ada24_4 (e : Evidence) :
    review check_daadd49ada24_4 e = .unmet ↔ gap check_daadd49ada24_4 e :=
  gap_iff check_daadd49ada24_4 e
example : tests check_daadd49ada24_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三条（节选）　电动自行车管理应当遵循依法规范、保障安全、方便群众、源头管理、协同共治的原则。
并列原则核对
-/
def check_fb02ac69ccf7_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法规范", ["保障安全", "方便群众", "源头管理", "协同共治"]⟩
theorem rule_fb02ac69ccf7_3 (e : Evidence) :
    review check_fb02ac69ccf7_3 e = .unmet ↔ gap check_fb02ac69ccf7_3 e :=
  gap_iff check_fb02ac69ccf7_3 e
example : tests check_fb02ac69ccf7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第八条（节选）　生产、销售和维修更换的电动自行车充电器、蓄电池、电动机等零部件，应当符合相关国家标准和行业标准。
标准规范核对
-/
def check_fb02ac69ccf7_8 : Rule := ⟨.technical, "生产、销售和维修更换的电动自行车充电器、蓄电池、电动机等零部件，", "符合", "相关国家标准和行业标准", []⟩
theorem rule_fb02ac69ccf7_8 (e : Evidence) :
    review check_fb02ac69ccf7_8 e = .unmet ↔ gap check_fb02ac69ccf7_8 e :=
  gap_iff check_fb02ac69ccf7_8 e
example : tests check_fb02ac69ccf7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十三条（节选）　电动自行车集中停放场所和集中充电设施的规划建设应当符合消防安全规定。
规定要求核对
-/
def check_fb02ac69ccf7_23 : Rule := ⟨.provisions, "电动自行车集中停放场所和集中充电设施的规划建设", "符合", "消防安全规定", []⟩
theorem rule_fb02ac69ccf7_23 (e : Evidence) :
    review check_fb02ac69ccf7_23 e = .unmet ↔ gap check_fb02ac69ccf7_23 e :=
  gap_iff check_fb02ac69ccf7_23 e
example : tests check_fb02ac69ccf7_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
