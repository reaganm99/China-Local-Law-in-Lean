import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十一条（节选）　住宅小区物业服务收费应当遵循诚实守信、公平合理、质价相符的原则，
并列原则核对
-/
def check_6e1c84881818_31 : Rule := ⟨.principles, "住宅小区物业服务收费", "遵循", "诚实守信", ["公平合理", "质价相符"]⟩
theorem rule_6e1c84881818_31 (e : Evidence) :
    review check_6e1c84881818_31 e = .unmet ↔ gap check_6e1c84881818_31 e :=
  gap_iff check_6e1c84881818_31 e
example : tests check_6e1c84881818_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第四条（节选）　汉江流域江河湖库水质应当符合水功能区划划定的水质标准，
标准规范核对
-/
def check_119ab8d99c60_4 : Rule := ⟨.technical, "汉江流域江河湖库水质", "符合", "水功能区划划定的水质标准", []⟩
theorem rule_119ab8d99c60_4 (e : Evidence) :
    review check_119ab8d99c60_4 e = .unmet ↔ gap check_119ab8d99c60_4 e :=
  gap_iff check_119ab8d99c60_4 e
example : tests check_119ab8d99c60_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第五条（节选）　在本市生产或销售的电动车应当符合强制性国家标准。
标准规范核对
-/
def check_9a52990f049d_5 : Rule := ⟨.technical, "在本市生产或销售的电动车", "符合", "强制性国家标准", []⟩
theorem rule_9a52990f049d_5 (e : Evidence) :
    review check_9a52990f049d_5 e = .unmet ↔ gap check_9a52990f049d_5 e :=
  gap_iff check_9a52990f049d_5 e
example : tests check_9a52990f049d_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
