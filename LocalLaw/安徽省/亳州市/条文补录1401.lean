import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第十二条（节选）　支持符合条件的既有住宅加装电梯，既有住宅加装电梯应当遵循政府引导、业主自愿、保障安全的原则，
并列原则核对
-/
def check_d66c86b18850_12 : Rule := ⟨.principles, "支持符合条件的既有住宅加装电梯，既有住宅加装电梯", "遵循", "政府引导", ["业主自愿", "保障安全"]⟩
theorem rule_d66c86b18850_12 (e : Evidence) :
    review check_d66c86b18850_12 e = .unmet ↔ gap check_d66c86b18850_12 e :=
  gap_iff check_d66c86b18850_12 e
example : tests check_d66c86b18850_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第八条（节选）　县（区）人民政府的旅游发展规划应当符合市旅游发展规划，
规划方案核对
-/
def check_a488190405c7_8 : Rule := ⟨.planning, "县（区）人民政府的旅游发展规划", "符合", "市旅游发展规划", []⟩
theorem rule_a488190405c7_8 (e : Evidence) :
    review check_a488190405c7_8 e = .unmet ↔ gap check_a488190405c7_8 e :=
  gap_iff check_a488190405c7_8 e
example : tests check_a488190405c7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
