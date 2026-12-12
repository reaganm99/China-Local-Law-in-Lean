import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第二十三条（节选）　城市景观照明设施应当符合国家城市容貌标准，
标准规范核对
-/
def check_8af785fc3947_23 : Rule := ⟨.technical, "城市景观照明设施", "符合", "国家城市容貌标准", []⟩
theorem rule_8af785fc3947_23 (e : Evidence) :
    review check_8af785fc3947_23 e = .unmet ↔ gap check_8af785fc3947_23 e :=
  gap_iff check_8af785fc3947_23 e
example : tests check_8af785fc3947_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四条（节选）　燃气工作应当遵循统筹规划、配套建设、安全高效、规范服务、节能环保的原则。
并列原则核对
-/
def check_481862debaf4_4 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["配套建设", "安全高效", "规范服务", "节能环保"]⟩
theorem rule_481862debaf4_4 (e : Evidence) :
    review check_481862debaf4_4 e = .unmet ↔ gap check_481862debaf4_4 e :=
  gap_iff check_481862debaf4_4 e
example : tests check_481862debaf4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第二十二条（节选）　燃气的运输应当遵守国家和省有关危险货物运输安全的规定，
规定要求核对
-/
def check_481862debaf4_22 : Rule := ⟨.provisions, "燃气的运输", "遵守", "国家和省有关危险货物运输安全的规定", []⟩
theorem rule_481862debaf4_22 (e : Evidence) :
    review check_481862debaf4_22 e = .unmet ↔ gap check_481862debaf4_22 e :=
  gap_iff check_481862debaf4_22 e
example : tests check_481862debaf4_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第二十八条（节选）　在本市销售的燃气燃烧器具、家用燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施，应当符合国家有关标准和规范。
规定要求核对
-/
def check_481862debaf4_28 : Rule := ⟨.provisions, "在本市销售的燃气燃烧器具、家用燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施，", "符合", "国家有关标准和规范", []⟩
theorem rule_481862debaf4_28 (e : Evidence) :
    review check_481862debaf4_28 e = .unmet ↔ gap check_481862debaf4_28 e :=
  gap_iff check_481862debaf4_28 e
example : tests check_481862debaf4_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
