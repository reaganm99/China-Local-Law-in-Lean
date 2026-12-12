import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_e661935c6fa3_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_e661935c6fa3_3 (e : Evidence) :
    review check_e661935c6fa3_3 e = .unmet ↔ gap check_e661935c6fa3_3 e :=
  gap_iff check_e661935c6fa3_3 e
example : tests check_e661935c6fa3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第三条（节选）　废弃食用菌包污染环境防治，应当坚持减量化、资源化、无害化和污染担责的原则，
并列原则核对
-/
def check_104cfee60a20_3 : Rule := ⟨.principles, "废弃食用菌包污染环境防治，", "坚持", "减量化", ["资源化", "无害化和污染担责"]⟩
theorem rule_104cfee60a20_3 (e : Evidence) :
    review check_104cfee60a20_3 e = .unmet ↔ gap check_104cfee60a20_3 e :=
  gap_iff check_104cfee60a20_3 e
example : tests check_104cfee60a20_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十五条（节选）　建设废弃食用菌包集中堆放场应当遵守国家有关建设项目环境保护管理的规定，
规定要求核对
-/
def check_104cfee60a20_15 : Rule := ⟨.provisions, "建设废弃食用菌包集中堆放场", "遵守", "国家有关建设项目环境保护管理的规定", []⟩
theorem rule_104cfee60a20_15 (e : Evidence) :
    review check_104cfee60a20_15 e = .unmet ↔ gap check_104cfee60a20_15 e :=
  gap_iff check_104cfee60a20_15 e
example : tests check_104cfee60a20_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
