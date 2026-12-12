import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十三条（节选）　立法后评估应当遵循客观真实、公开透明、公众参与和科学规范的原则。
并列原则核对
-/
def check_90be3d8a3bbb_63 : Rule := ⟨.principles, "立法后评估", "遵循", "客观真实", ["公开透明", "公众参与和科学规范"]⟩
theorem rule_90be3d8a3bbb_63 (e : Evidence) :
    review check_90be3d8a3bbb_63 e = .unmet ↔ gap check_90be3d8a3bbb_63 e :=
  gap_iff check_90be3d8a3bbb_63 e
example : tests check_90be3d8a3bbb_63 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用和协同保护的原则，
并列原则核对
-/
def check_238ce48a37bd_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用和协同保护"]⟩
theorem rule_238ce48a37bd_3 (e : Evidence) :
    review check_238ce48a37bd_3 e = .unmet ↔ gap check_238ce48a37bd_3 e :=
  gap_iff check_238ce48a37bd_3 e
example : tests check_238ce48a37bd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十三条（节选）　公共厕所设施及卫生条件应当符合国家标准。
标准规范核对
-/
def check_a084b2183d8e_33 : Rule := ⟨.technical, "公共厕所设施及卫生条件", "符合", "国家标准", []⟩
theorem rule_a084b2183d8e_33 (e : Evidence) :
    review check_a084b2183d8e_33 e = .unmet ↔ gap check_a084b2183d8e_33 e :=
  gap_iff check_a084b2183d8e_33 e
example : tests check_a084b2183d8e_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五十二条（节选）　住宅专项维修资金的管理，应当遵循业主所有、统一交存、专户存储、业主决策、专款专用、政府监管的原则，
并列原则核对
-/
def check_1e496df3e292_52 : Rule := ⟨.principles, "住宅专项维修资金的管理，", "遵循", "业主所有", ["统一交存", "专户存储", "业主决策", "专款专用", "政府监管"]⟩
theorem rule_1e496df3e292_52 (e : Evidence) :
    review check_1e496df3e292_52 e = .unmet ↔ gap check_1e496df3e292_52 e :=
  gap_iff check_1e496df3e292_52 e
example : tests check_1e496df3e292_52 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十一条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_1215724c5a0a_21 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_1215724c5a0a_21 (e : Evidence) :
    review check_1215724c5a0a_21 e = .unmet ↔ gap check_1215724c5a0a_21 e :=
  gap_iff check_1215724c5a0a_21 e
example : tests check_1215724c5a0a_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
