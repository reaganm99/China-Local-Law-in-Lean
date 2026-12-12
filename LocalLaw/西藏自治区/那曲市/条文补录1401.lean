import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十七条（节选）　照明亮化设施的设置应当符合城市容貌标准，
标准规范核对
-/
def check_758078a36296_27 : Rule := ⟨.technical, "照明亮化设施的设置", "符合", "城市容貌标准", []⟩
theorem rule_758078a36296_27 (e : Evidence) :
    review check_758078a36296_27 e = .unmet ↔ gap check_758078a36296_27 e :=
  gap_iff check_758078a36296_27 e
example : tests check_758078a36296_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
