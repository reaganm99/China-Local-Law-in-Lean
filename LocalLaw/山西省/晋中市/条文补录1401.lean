import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第四条（节选）　医疗废物处理应当遵循政府统筹、属地管理、分级收运、集中无害化处置的原则。
并列原则核对
-/
def check_d9b4fb1db304_4 : Rule := ⟨.principles, "医疗废物处理", "遵循", "政府统筹", ["属地管理", "分级收运", "集中无害化处置"]⟩
theorem rule_d9b4fb1db304_4 (e : Evidence) :
    review check_d9b4fb1db304_4 e = .unmet ↔ gap check_d9b4fb1db304_4 e :=
  gap_iff check_d9b4fb1db304_4 e
example : tests check_d9b4fb1db304_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第三条（节选）　国家湿地公园保护应当坚持保护优先、科学修复、合理利用、持续发展的原则。
并列原则核对
-/
def check_fab9b548bbe1_3 : Rule := ⟨.principles, "国家湿地公园保护", "坚持", "保护优先", ["科学修复", "合理利用", "持续发展"]⟩
theorem rule_fab9b548bbe1_3 (e : Evidence) :
    review check_fab9b548bbe1_3 e = .unmet ↔ gap check_fab9b548bbe1_3 e :=
  gap_iff check_fab9b548bbe1_3 e
example : tests check_fab9b548bbe1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三条（节选）　城市集中供热应当遵循政府主导、科学规划、节能环保、安全稳定的原则。
并列原则核对
-/
def check_68e3f826fcbd_3 : Rule := ⟨.principles, "城市集中供热", "遵循", "政府主导", ["科学规划", "节能环保", "安全稳定"]⟩
theorem rule_68e3f826fcbd_3 (e : Evidence) :
    review check_68e3f826fcbd_3 e = .unmet ↔ gap check_68e3f826fcbd_3 e :=
  gap_iff check_68e3f826fcbd_3 e
example : tests check_68e3f826fcbd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第九条（节选）　新建、改建、扩建集中供热工程，应当符合集中供热专项规划的要求，
规划方案核对
-/
def check_68e3f826fcbd_9 : Rule := ⟨.planning, "新建、改建、扩建集中供热工程，", "符合", "集中供热专项规划的要求", []⟩
theorem rule_68e3f826fcbd_9 (e : Evidence) :
    review check_68e3f826fcbd_9 e = .unmet ↔ gap check_68e3f826fcbd_9 e :=
  gap_iff check_68e3f826fcbd_9 e
example : tests check_68e3f826fcbd_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第四条（节选）　红色文化遗址的保护利用工作应当遵循科学规划、保护第一、合理利用的原则，
并列原则核对
-/
def check_833689853cc3_4 : Rule := ⟨.principles, "红色文化遗址的保护利用工作", "遵循", "科学规划", ["保护第一", "合理利用"]⟩
theorem rule_833689853cc3_4 (e : Evidence) :
    review check_833689853cc3_4 e = .unmet ↔ gap check_833689853cc3_4 e :=
  gap_iff check_833689853cc3_4 e
example : tests check_833689853cc3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第八条（节选）　本市行政区域内销售的电动自行车应当符合强制性国家标准，
标准规范核对
-/
def check_3bd5ade0056f_8 : Rule := ⟨.technical, "本市行政区域内销售的电动自行车", "符合", "强制性国家标准", []⟩
theorem rule_3bd5ade0056f_8 (e : Evidence) :
    review check_3bd5ade0056f_8 e = .unmet ↔ gap check_3bd5ade0056f_8 e :=
  gap_iff check_3bd5ade0056f_8 e
example : tests check_3bd5ade0056f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十一条（节选）　电梯机房、井道、底坑等土建工程质量和电梯依附设施设置应当符合电梯安全技术规范以及相关标准，
标准规范核对
-/
def check_8d97717d95e4_11 : Rule := ⟨.technical, "电梯机房、井道、底坑等土建工程质量和电梯依附设施设置", "符合", "电梯安全技术规范以及相关标准", []⟩
theorem rule_8d97717d95e4_11 (e : Evidence) :
    review check_8d97717d95e4_11 e = .unmet ↔ gap check_8d97717d95e4_11 e :=
  gap_iff check_8d97717d95e4_11 e
example : tests check_8d97717d95e4_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十五条（节选）　既有住宅加装电梯应当符合建筑结构安全和消防安全等技术规范以及相关规定。
规定要求核对
-/
def check_8d97717d95e4_15 : Rule := ⟨.provisions, "既有住宅加装电梯", "符合", "建筑结构安全和消防安全等技术规范以及相关规定", []⟩
theorem rule_8d97717d95e4_15 (e : Evidence) :
    review check_8d97717d95e4_15 e = .unmet ↔ gap check_8d97717d95e4_15 e :=
  gap_iff check_8d97717d95e4_15 e
example : tests check_8d97717d95e4_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
