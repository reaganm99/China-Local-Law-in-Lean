import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十二条（节选）　单位、家庭和个人应当遵守国家、省和本市生活垃圾管理规定，
规定要求核对
-/
def check_8aaffd0a314c_32 : Rule := ⟨.provisions, "单位、家庭和个人", "遵守", "国家、省和本市生活垃圾管理规定", []⟩
theorem rule_8aaffd0a314c_32 (e : Evidence) :
    review check_8aaffd0a314c_32 e = .unmet ↔ gap check_8aaffd0a314c_32 e :=
  gap_iff check_8aaffd0a314c_32 e
example : tests check_8aaffd0a314c_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十二条（节选）　现场搅拌混凝土应当符合国家有关标准和要求，
规定要求核对
-/
def check_66e083786c55_12 : Rule := ⟨.provisions, "现场搅拌混凝土", "符合", "国家有关标准和要求", []⟩
theorem rule_66e083786c55_12 (e : Evidence) :
    review check_66e083786c55_12 e = .unmet ↔ gap check_66e083786c55_12 e :=
  gap_iff check_66e083786c55_12 e
example : tests check_66e083786c55_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三条（节选）　旅游业发展应当遵循科学规划、合理利用、严格监管、协调发展的原则，
并列原则核对
-/
def check_d62a4ddcdbe3_3 : Rule := ⟨.principles, "旅游业发展", "遵循", "科学规划", ["合理利用", "严格监管", "协调发展"]⟩
theorem rule_d62a4ddcdbe3_3 (e : Evidence) :
    review check_d62a4ddcdbe3_3 e = .unmet ↔ gap check_d62a4ddcdbe3_3 e :=
  gap_iff check_d62a4ddcdbe3_3 e
example : tests check_d62a4ddcdbe3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十九条（节选）　旅游者在旅游活动中应当遵守法律法规、社会公德和旅游景区（点）的管理规定，
规定要求核对
-/
def check_d62a4ddcdbe3_29 : Rule := ⟨.provisions, "旅游者在旅游活动中", "遵守", "法律法规、社会公德和旅游景区（点）的管理规定", []⟩
theorem rule_d62a4ddcdbe3_29 (e : Evidence) :
    review check_d62a4ddcdbe3_29 e = .unmet ↔ gap check_d62a4ddcdbe3_29 e :=
  gap_iff check_d62a4ddcdbe3_29 e
example : tests check_d62a4ddcdbe3_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十一条（节选）　在地下水集中式饮用水水源保护区内，人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准；
标准规范核对
-/
def check_c3ea6ddcb00c_21 : Rule := ⟨.technical, "在地下水集中式饮用水水源保护区内，人工回灌补给地下水的水质、农田灌溉的水质", "符合", "国家规定的标准", []⟩
theorem rule_c3ea6ddcb00c_21 (e : Evidence) :
    review check_c3ea6ddcb00c_21 e = .unmet ↔ gap check_c3ea6ddcb00c_21 e :=
  gap_iff check_c3ea6ddcb00c_21 e
example : tests check_c3ea6ddcb00c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
