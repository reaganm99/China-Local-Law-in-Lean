import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第八条（节选）　城市建（构）筑物及其他设施应当符合城市容貌标准，
标准规范核对
-/
def check_4a8c5ce4c918_8 : Rule := ⟨.technical, "城市建（构）筑物及其他设施", "符合", "城市容貌标准", []⟩
theorem rule_4a8c5ce4c918_8 (e : Evidence) :
    review check_4a8c5ce4c918_8 e = .unmet ↔ gap check_4a8c5ce4c918_8 e :=
  gap_iff check_4a8c5ce4c918_8 e
example : tests check_4a8c5ce4c918_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十五条（节选）　在临街建（构）筑物和公共设施上设置景观灯光设施，应当符合市和县（市、区）人民政府的规定和节能、环保、安全要求，
规定要求核对
-/
def check_4a8c5ce4c918_15 : Rule := ⟨.provisions, "在临街建（构）筑物和公共设施上设置景观灯光设施，", "符合", "市和县（市、区）人民政府的规定和节能、环保、安全要求", []⟩
theorem rule_4a8c5ce4c918_15 (e : Evidence) :
    review check_4a8c5ce4c918_15 e = .unmet ↔ gap check_4a8c5ce4c918_15 e :=
  gap_iff check_4a8c5ce4c918_15 e
example : tests check_4a8c5ce4c918_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第四条（节选）　革命遗址遗迹保护应当遵循分级保护、属地管理、抢救第一、合理利用的原则，
并列原则核对
-/
def check_4b8fcd4debff_4 : Rule := ⟨.principles, "革命遗址遗迹保护", "遵循", "分级保护", ["属地管理", "抢救第一", "合理利用"]⟩
theorem rule_4b8fcd4debff_4 (e : Evidence) :
    review check_4b8fcd4debff_4 e = .unmet ↔ gap check_4b8fcd4debff_4 e :=
  gap_iff check_4b8fcd4debff_4 e
example : tests check_4b8fcd4debff_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
