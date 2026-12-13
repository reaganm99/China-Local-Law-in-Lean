import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十七条（节选）　农业生产用水和用作肥料的固体废物，应当符合国家规定的标准。
标准规范核对
-/
def check_45f2a7fda67e_17 : Rule := ⟨.technical, "农业生产用水和用作肥料的固体废物，", "符合", "国家规定的标准", []⟩
theorem rule_45f2a7fda67e_17 (e : Evidence) :
    review check_45f2a7fda67e_17 e = .unmet ↔ gap check_45f2a7fda67e_17 e :=
  gap_iff check_45f2a7fda67e_17 e
example : tests check_45f2a7fda67e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十四条（节选）　为了公共利益的需要，确需征收农民集体所有土地的，应当符合《土地管理法》相关规定，
规定要求核对
-/
def check_07312b78c923_24 : Rule := ⟨.provisions, "为了公共利益的需要，确需征收农民集体所有土地的，", "符合", "《土地管理法》相关规定", []⟩
theorem rule_07312b78c923_24 (e : Evidence) :
    review check_07312b78c923_24 e = .unmet ↔ gap check_07312b78c923_24 e :=
  gap_iff check_07312b78c923_24 e
example : tests check_07312b78c923_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第八条（节选）　采收棉花应当遵守采收标准和技术规范，
标准规范核对
-/
def check_f236b964ad48_8 : Rule := ⟨.technical, "采收棉花", "遵守", "采收标准和技术规范", []⟩
theorem rule_f236b964ad48_8 (e : Evidence) :
    review check_f236b964ad48_8 e = .unmet ↔ gap check_f236b964ad48_8 e :=
  gap_iff check_f236b964ad48_8 e
example : tests check_f236b964ad48_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十七条（节选）　公民、法人和其他组织应当遵守环境保护法律法规，
规定要求核对
-/
def check_b58c4cce1097_37 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "环境保护法律法规", []⟩
theorem rule_b58c4cce1097_37 (e : Evidence) :
    review check_b58c4cce1097_37 e = .unmet ↔ gap check_b58c4cce1097_37 e :=
  gap_iff check_b58c4cce1097_37 e
example : tests check_b58c4cce1097_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
