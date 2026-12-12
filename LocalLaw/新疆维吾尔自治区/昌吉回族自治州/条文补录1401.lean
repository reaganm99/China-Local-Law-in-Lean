import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三条（节选）　制定和实施城乡规划应当遵循区域协调、城乡统筹、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_da8b8b846083_3 : Rule := ⟨.principles, "制定和实施城乡规划", "遵循", "区域协调", ["城乡统筹", "集约发展和先规划后建设"]⟩
theorem rule_da8b8b846083_3 (e : Evidence) :
    review check_da8b8b846083_3 e = .unmet ↔ gap check_da8b8b846083_3 e :=
  gap_iff check_da8b8b846083_3 e
example : tests check_da8b8b846083_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第八条（节选）　天山天池风景名胜区的保护、建设、发展、利用和管理应当执行经国家批准的总体规划和依据总体规划编制的详细规划。
规划方案核对
-/
def check_0ca042374963_8 : Rule := ⟨.planning, "天山天池风景名胜区的保护、建设、发展、利用和管理", "执行", "经国家批准的总体规划和依据总体规划编制的详细规划", []⟩
theorem rule_0ca042374963_8 (e : Evidence) :
    review check_0ca042374963_8 e = .unmet ↔ gap check_0ca042374963_8 e :=
  gap_iff check_0ca042374963_8 e
example : tests check_0ca042374963_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十二条（节选）　天山天池风景名胜区内的建设项目应当符合总体规划和详细规划，
规划方案核对
-/
def check_0ca042374963_12 : Rule := ⟨.planning, "天山天池风景名胜区内的建设项目", "符合", "总体规划和详细规划", []⟩
theorem rule_0ca042374963_12 (e : Evidence) :
    review check_0ca042374963_12 e = .unmet ↔ gap check_0ca042374963_12 e :=
  gap_iff check_0ca042374963_12 e
example : tests check_0ca042374963_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
