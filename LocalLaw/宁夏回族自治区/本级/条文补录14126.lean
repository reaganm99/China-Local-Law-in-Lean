import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十二条（节选）　对预防接种异常反应的调查诊断、鉴定、处理应当遵循公开、公正的原则，
并列原则核对
-/
def check_e7c441122edf_22 : Rule := ⟨.principles, "对预防接种异常反应的调查诊断、鉴定、处理", "遵循", "公开", ["公正"]⟩
theorem rule_e7c441122edf_22 (e : Evidence) :
    review check_e7c441122edf_22 e = .unmet ↔ gap check_e7c441122edf_22 e :=
  gap_iff check_e7c441122edf_22 e
example : tests check_e7c441122edf_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
