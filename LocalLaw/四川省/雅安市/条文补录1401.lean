import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十五条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_6a796ffe9ec2_25 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_6a796ffe9ec2_25 (e : Evidence) :
    review check_6a796ffe9ec2_25 e = .unmet ↔ gap check_6a796ffe9ec2_25 e :=
  gap_iff check_6a796ffe9ec2_25 e
example : tests check_6a796ffe9ec2_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第四条（节选）　新村聚居点管理应当坚持政府引导、居民主体、民主管理、自我服务的原则。
并列原则核对
-/
def check_4242d7f52e37_4 : Rule := ⟨.principles, "新村聚居点管理", "坚持", "政府引导", ["居民主体", "民主管理", "自我服务"]⟩
theorem rule_4242d7f52e37_4 (e : Evidence) :
    review check_4242d7f52e37_4 e = .unmet ↔ gap check_4242d7f52e37_4 e :=
  gap_iff check_4242d7f52e37_4 e
example : tests check_4242d7f52e37_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十七条（节选）　在新村聚居点内从事经营活动应当符合新村规划、容貌管理和环境保护要求，
规定要求核对
-/
def check_4242d7f52e37_27 : Rule := ⟨.provisions, "在新村聚居点内从事经营活动", "符合", "新村规划、容貌管理和环境保护要求", []⟩
theorem rule_4242d7f52e37_27 (e : Evidence) :
    review check_4242d7f52e37_27 e = .unmet ↔ gap check_4242d7f52e37_27 e :=
  gap_iff check_4242d7f52e37_27 e
example : tests check_4242d7f52e37_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
