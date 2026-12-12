import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第四条（节选）　山体保护应当遵循生态优先、科学规划、严格保护、合理利用、社会参与和损害担责的原则，
并列原则核对
-/
def check_a770aac2e55d_4 : Rule := ⟨.principles, "山体保护", "遵循", "生态优先", ["科学规划", "严格保护", "合理利用", "社会参与和损害担责"]⟩
theorem rule_a770aac2e55d_4 (e : Evidence) :
    review check_a770aac2e55d_4 e = .unmet ↔ gap check_a770aac2e55d_4 e :=
  gap_iff check_a770aac2e55d_4 e
example : tests check_a770aac2e55d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二十三条（节选）　在居住小区停车，应当遵守有关公约和停车管理制度；
规定要求核对
-/
def check_be2d2b58c510_23 : Rule := ⟨.provisions, "在居住小区停车，", "遵守", "有关公约和停车管理制度", []⟩
theorem rule_be2d2b58c510_23 (e : Evidence) :
    review check_be2d2b58c510_23 e = .unmet ↔ gap check_be2d2b58c510_23 e :=
  gap_iff check_be2d2b58c510_23 e
example : tests check_be2d2b58c510_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十九条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当符合执行的标准，
标准规范核对
-/
def check_575e05332953_29 : Rule := ⟨.technical, "企业事业单位和其他生产经营者向大气排放污染物的，", "符合", "执行的标准", []⟩
theorem rule_575e05332953_29 (e : Evidence) :
    review check_575e05332953_29 e = .unmet ↔ gap check_575e05332953_29 e :=
  gap_iff check_575e05332953_29 e
example : tests check_575e05332953_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三十三条（节选）　物业服务收费应当遵循合理、公平、公开、质价相符的原则，
并列原则核对
-/
def check_8a1feecfd901_33 : Rule := ⟨.principles, "物业服务收费", "遵循", "合理", ["公平", "公开", "质价相符"]⟩
theorem rule_8a1feecfd901_33 (e : Evidence) :
    review check_8a1feecfd901_33 e = .unmet ↔ gap check_8a1feecfd901_33 e :=
  gap_iff check_8a1feecfd901_33 e
example : tests check_8a1feecfd901_33 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
