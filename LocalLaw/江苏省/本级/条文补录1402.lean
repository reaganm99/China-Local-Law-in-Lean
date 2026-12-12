import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第七条（节选）　设立非税收入项目，应当坚持公开、公平、公正、效率的原则，
并列原则核对
-/
def check_77baf3d05e85_7 : Rule := ⟨.principles, "设立非税收入项目，", "坚持", "公开", ["公平", "公正", "效率"]⟩
theorem rule_77baf3d05e85_7 (e : Evidence) :
    review check_77baf3d05e85_7 e = .unmet ↔ gap check_77baf3d05e85_7 e :=
  gap_iff check_77baf3d05e85_7 e
example : tests check_77baf3d05e85_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十六条（节选）　在风景名胜区保护地带内的工业项目（包括乡镇村办企业）、公共设施和居民住宅的建设，应当符合风景名胜区规划的要求。
规划方案核对
-/
def check_2f536304f663_16 : Rule := ⟨.planning, "在风景名胜区保护地带内的工业项目（包括乡镇村办企业）、公共设施和居民住宅的建设，", "符合", "风景名胜区规划的要求", []⟩
theorem rule_2f536304f663_16 (e : Evidence) :
    review check_2f536304f663_16 e = .unmet ↔ gap check_2f536304f663_16 e :=
  gap_iff check_2f536304f663_16 e
example : tests check_2f536304f663_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第六十八条（节选）　预制菜的生产经营应当符合法律、法规、规章和食品安全标准的要求。
规定要求核对
-/
def check_62d68ff1a1b0_68 : Rule := ⟨.provisions, "预制菜的生产经营", "符合", "法律、法规、规章和食品安全标准的要求", []⟩
theorem rule_62d68ff1a1b0_68 (e : Evidence) :
    review check_62d68ff1a1b0_68 e = .unmet ↔ gap check_62d68ff1a1b0_68 e :=
  gap_iff check_62d68ff1a1b0_68 e
example : tests check_62d68ff1a1b0_68 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第三十三条（节选）　食品小作坊和食品摊贩生产经营的食品应当符合食品安全标准。
标准规范核对
-/
def check_2a254412145f_33 : Rule := ⟨.technical, "食品小作坊和食品摊贩生产经营的食品", "符合", "食品安全标准", []⟩
theorem rule_2a254412145f_33 (e : Evidence) :
    review check_2a254412145f_33 e = .unmet ↔ gap check_2a254412145f_33 e :=
  gap_iff check_2a254412145f_33 e
example : tests check_2a254412145f_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十三条（节选）　示范区的建设应当符合城乡规划和土地利用总体规划。
规划方案核对
-/
def check_b469cd6bb122_13 : Rule := ⟨.planning, "示范区的建设", "符合", "城乡规划和土地利用总体规划", []⟩
theorem rule_b469cd6bb122_13 (e : Evidence) :
    review check_b469cd6bb122_13 e = .unmet ↔ gap check_b469cd6bb122_13 e :=
  gap_iff check_b469cd6bb122_13 e
example : tests check_b469cd6bb122_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
