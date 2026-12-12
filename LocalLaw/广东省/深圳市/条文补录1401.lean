import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第四条（节选）　义工服务活动应当遵循自愿、合法、诚信、节俭和非营利性的原则。
并列原则核对
-/
def check_859ead5dff3e_4 : Rule := ⟨.principles, "义工服务活动", "遵循", "自愿", ["合法", "诚信", "节俭和非营利性"]⟩
theorem rule_859ead5dff3e_4 (e : Evidence) :
    review check_859ead5dff3e_4 e = .unmet ↔ gap check_859ead5dff3e_4 e :=
  gap_iff check_859ead5dff3e_4 e
example : tests check_859ead5dff3e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三条（节选）　市人民代表大会及其常务委员会审查国民经济及社会发展计划、政府投资项目计划、预算应当坚持科学性、真实性、合法性、效益性、预测性和体现公共财政的原则。
并列原则核对
-/
def check_4900fe93bf39_3 : Rule := ⟨.principles, "市人民代表大会及其常务委员会审查国民经济及社会发展计划、政府投资项目计划、预算", "坚持", "科学性", ["真实性", "合法性", "效益性", "预测性和体现公共财政"]⟩
theorem rule_4900fe93bf39_3 (e : Evidence) :
    review check_4900fe93bf39_3 e = .unmet ↔ gap check_4900fe93bf39_3 e :=
  gap_iff check_4900fe93bf39_3 e
example : tests check_4900fe93bf39_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第四条（节选）　听证活动应当遵循公正、公平、客观的原则。
并列原则核对
-/
def check_4c4d338f2d56_4 : Rule := ⟨.principles, "听证活动", "遵循", "公正", ["公平", "客观"]⟩
theorem rule_4c4d338f2d56_4 (e : Evidence) :
    review check_4c4d338f2d56_4 e = .unmet ↔ gap check_4c4d338f2d56_4 e :=
  gap_iff check_4c4d338f2d56_4 e
example : tests check_4c4d338f2d56_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第四条（节选）　价格鉴证应当遵循合法、客观、科学、公正的原则。
并列原则核对
-/
def check_ea2de79a9e9e_4 : Rule := ⟨.principles, "价格鉴证", "遵循", "合法", ["客观", "科学", "公正"]⟩
theorem rule_ea2de79a9e9e_4 (e : Evidence) :
    review check_ea2de79a9e9e_4 e = .unmet ↔ gap check_ea2de79a9e9e_4 e :=
  gap_iff check_ea2de79a9e9e_4 e
example : tests check_ea2de79a9e9e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第三条（节选）　茅洲河流域协同保护应当坚持生态优先、绿色发展、统筹协调、区域协同、科学规划、综合施策的原则，
并列原则核对
-/
def check_2a2904070819_3 : Rule := ⟨.principles, "茅洲河流域协同保护", "坚持", "生态优先", ["绿色发展", "统筹协调", "区域协同", "科学规划", "综合施策"]⟩
theorem rule_2a2904070819_3 (e : Evidence) :
    review check_2a2904070819_3 e = .unmet ↔ gap check_2a2904070819_3 e :=
  gap_iff check_2a2904070819_3 e
example : tests check_2a2904070819_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
