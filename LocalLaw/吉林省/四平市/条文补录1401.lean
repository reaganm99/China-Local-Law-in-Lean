import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第四条（节选）　城乡规划监察工作应当遵循依法、公正、公开、高效、权责一致的原则。
并列原则核对
-/
def check_238cbec332b4_4 : Rule := ⟨.principles, "城乡规划监察工作", "遵循", "依法", ["公正", "公开", "高效", "权责一致"]⟩
theorem rule_238cbec332b4_4 (e : Evidence) :
    review check_238cbec332b4_4 e = .unmet ↔ gap check_238cbec332b4_4 e :=
  gap_iff check_238cbec332b4_4 e
example : tests check_238cbec332b4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第八条（节选）　新建、改建、扩建供热工程和设施，应当符合城市供热专项规划，
规划方案核对
-/
def check_efd72403a056_8 : Rule := ⟨.planning, "新建、改建、扩建供热工程和设施，", "符合", "城市供热专项规划", []⟩
theorem rule_efd72403a056_8 (e : Evidence) :
    review check_efd72403a056_8 e = .unmet ↔ gap check_efd72403a056_8 e :=
  gap_iff check_efd72403a056_8 e
example : tests check_efd72403a056_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第三条（节选）　黑土地保护应当坚持统筹规划、因地制宜、用养结合、近期目标与远期目标结合、突出重点、综合施策的原则，
并列原则核对
-/
def check_fb7463be5e37_3 : Rule := ⟨.principles, "黑土地保护", "坚持", "统筹规划", ["因地制宜", "用养结合", "近期目标与远期目标结合", "突出重点", "综合施策"]⟩
theorem rule_fb7463be5e37_3 (e : Evidence) :
    review check_fb7463be5e37_3 e = .unmet ↔ gap check_fb7463be5e37_3 e :=
  gap_iff check_fb7463be5e37_3 e
example : tests check_fb7463be5e37_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
