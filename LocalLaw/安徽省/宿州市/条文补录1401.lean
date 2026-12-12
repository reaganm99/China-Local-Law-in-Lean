import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第三条（节选）　优化营商环境应当坚持执法严明、公开公正、廉洁高效、守法诚信的原则，
并列原则核对
-/
def check_6504949c0f4e_3 : Rule := ⟨.principles, "优化营商环境", "坚持", "执法严明", ["公开公正", "廉洁高效", "守法诚信"]⟩
theorem rule_6504949c0f4e_3 (e : Evidence) :
    review check_6504949c0f4e_3 e = .unmet ↔ gap check_6504949c0f4e_3 e :=
  gap_iff check_6504949c0f4e_3 e
example : tests check_6504949c0f4e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文节选
第八条（节选）　个人应当遵守法律、法规、规章的规定，
规定要求核对
-/
def check_e0afbd5dfaa8_8 : Rule := ⟨.provisions, "个人", "遵守", "法律、法规、规章的规定", []⟩
theorem rule_e0afbd5dfaa8_8 (e : Evidence) :
    review check_e0afbd5dfaa8_8 e = .unmet ↔ gap check_e0afbd5dfaa8_8 e :=
  gap_iff check_e0afbd5dfaa8_8 e
example : tests check_e0afbd5dfaa8_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第十六条（节选）　新建、改建、扩建农村垃圾收集、转运、处置设施、场所应当符合农村垃圾治理专项规划。
规划方案核对
-/
def check_224267fe70b0_16 : Rule := ⟨.planning, "新建、改建、扩建农村垃圾收集、转运、处置设施、场所", "符合", "农村垃圾治理专项规划", []⟩
theorem rule_224267fe70b0_16 (e : Evidence) :
    review check_224267fe70b0_16 e = .unmet ↔ gap check_224267fe70b0_16 e :=
  gap_iff check_224267fe70b0_16 e
example : tests check_224267fe70b0_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十条（节选）　淮海战役不可移动红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_194f2de6a466_20 : Rule := ⟨.principles, "淮海战役不可移动红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_194f2de6a466_20 (e : Evidence) :
    review check_194f2de6a466_20 e = .unmet ↔ gap check_194f2de6a466_20 e :=
  gap_iff check_194f2de6a466_20 e
example : tests check_194f2de6a466_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第四条（节选）　饮用水水源地保护应当遵循科学规划、保护优先、综合治理、确保安全的原则。
并列原则核对
-/
def check_3287b0b949c7_4 : Rule := ⟨.principles, "饮用水水源地保护", "遵循", "科学规划", ["保护优先", "综合治理", "确保安全"]⟩
theorem rule_3287b0b949c7_4 (e : Evidence) :
    review check_3287b0b949c7_4 e = .unmet ↔ gap check_3287b0b949c7_4 e :=
  gap_iff check_3287b0b949c7_4 e
example : tests check_3287b0b949c7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
