import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第三条（节选）　建筑垃圾管理应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_7d02ce5c07da_3 : Rule := ⟨.principles, "建筑垃圾管理", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_7d02ce5c07da_3 (e : Evidence) :
    review check_7d02ce5c07da_3 e = .unmet ↔ gap check_7d02ce5c07da_3 e :=
  gap_iff check_7d02ce5c07da_3 e
example : tests check_7d02ce5c07da_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十三条（节选）　农贸市场的建设应当符合商业网点布局规划，
规划方案核对
-/
def check_0369012b6af4_23 : Rule := ⟨.planning, "农贸市场的建设", "符合", "商业网点布局规划", []⟩
theorem rule_0369012b6af4_23 (e : Evidence) :
    review check_0369012b6af4_23 e = .unmet ↔ gap check_0369012b6af4_23 e :=
  gap_iff check_0369012b6af4_23 e
example : tests check_0369012b6af4_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十五条（节选）　屈家岭遗址建设控制地带内的建设工程，应当符合屈家岭遗址保护规划要求，
规划方案核对
-/
def check_7f8ef39a9961_15 : Rule := ⟨.planning, "屈家岭遗址建设控制地带内的建设工程，", "符合", "屈家岭遗址保护规划要求", []⟩
theorem rule_7f8ef39a9961_15 (e : Evidence) :
    review check_7f8ef39a9961_15 e = .unmet ↔ gap check_7f8ef39a9961_15 e :=
  gap_iff check_7f8ef39a9961_15 e
example : tests check_7f8ef39a9961_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十七条（节选）　屈家岭遗址保护区划内的建筑物、构筑物，其高度、体量、外观、色调等应当符合屈家岭遗址保护规划要求，
规划方案核对
-/
def check_7f8ef39a9961_17 : Rule := ⟨.planning, "屈家岭遗址保护区划内的建筑物、构筑物，其高度、体量、外观、色调等", "符合", "屈家岭遗址保护规划要求", []⟩
theorem rule_7f8ef39a9961_17 (e : Evidence) :
    review check_7f8ef39a9961_17 e = .unmet ↔ gap check_7f8ef39a9961_17 e :=
  gap_iff check_7f8ef39a9961_17 e
example : tests check_7f8ef39a9961_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第二十一条（节选）　屈家岭遗址利用，应当遵循不改变屈家岭遗址原状、不破坏屈家岭遗址历史风貌的原则，
并列原则核对
-/
def check_7f8ef39a9961_21 : Rule := ⟨.principles, "屈家岭遗址利用，", "遵循", "不改变屈家岭遗址原状", ["不破坏屈家岭遗址历史风貌"]⟩
theorem rule_7f8ef39a9961_21 (e : Evidence) :
    review check_7f8ef39a9961_21 e = .unmet ↔ gap check_7f8ef39a9961_21 e :=
  gap_iff check_7f8ef39a9961_21 e
example : tests check_7f8ef39a9961_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十四条（节选）　既有住宅加装电梯应当符合建筑工程质量和消防安全、应急安全等要求，
规定要求核对
-/
def check_4f107cc1857d_14 : Rule := ⟨.provisions, "既有住宅加装电梯", "符合", "建筑工程质量和消防安全、应急安全等要求", []⟩
theorem rule_4f107cc1857d_14 (e : Evidence) :
    review check_4f107cc1857d_14 e = .unmet ↔ gap check_4f107cc1857d_14 e :=
  gap_iff check_4f107cc1857d_14 e
example : tests check_4f107cc1857d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十条（节选）　临街民用建筑外立面装饰装修应当符合城市风貌规划和城市容貌标准。
标准规范核对
-/
def check_b688ea95188a_10 : Rule := ⟨.technical, "临街民用建筑外立面装饰装修", "符合", "城市风貌规划和城市容貌标准", []⟩
theorem rule_b688ea95188a_10 (e : Evidence) :
    review check_b688ea95188a_10 e = .unmet ↔ gap check_b688ea95188a_10 e :=
  gap_iff check_b688ea95188a_10 e
example : tests check_b688ea95188a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第十三条（节选）　苏家垄遗址保护区域内的建筑物、构筑物，其高度、体量、外观、色调、风格等应当符合苏家垄遗址保护规划要求，
规划方案核对
-/
def check_4fc121543f21_13 : Rule := ⟨.planning, "苏家垄遗址保护区域内的建筑物、构筑物，其高度、体量、外观、色调、风格等", "符合", "苏家垄遗址保护规划要求", []⟩
theorem rule_4fc121543f21_13 (e : Evidence) :
    review check_4fc121543f21_13 e = .unmet ↔ gap check_4fc121543f21_13 e :=
  gap_iff check_4fc121543f21_13 e
example : tests check_4fc121543f21_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十八条（节选）　在长湖保护范围和长湖主要入湖河道管理范围内的建设项目，应当符合相关规划要求，
规划方案核对
-/
def check_855748727ad2_18 : Rule := ⟨.planning, "在长湖保护范围和长湖主要入湖河道管理范围内的建设项目，", "符合", "相关规划要求", []⟩
theorem rule_855748727ad2_18 (e : Evidence) :
    review check_855748727ad2_18 e = .unmet ↔ gap check_855748727ad2_18 e :=
  gap_iff check_855748727ad2_18 e
example : tests check_855748727ad2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
