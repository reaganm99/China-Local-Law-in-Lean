import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第八条（节选）　城市建设应当符合城市总体规划和专项规划。
规划方案核对
-/
def check_44fc5c5e9d0f_8 : Rule := ⟨.planning, "城市建设", "符合", "城市总体规划和专项规划", []⟩
theorem rule_44fc5c5e9d0f_8 (e : Evidence) :
    review check_44fc5c5e9d0f_8 e = .unmet ↔ gap check_44fc5c5e9d0f_8 e :=
  gap_iff check_44fc5c5e9d0f_8 e
example : tests check_44fc5c5e9d0f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十二条（节选）　第三方评估机构应当遵循公平、公正、诚实信用的原则，
并列原则核对
-/
def check_aaa98b92eee5_22 : Rule := ⟨.principles, "第三方评估机构", "遵循", "公平", ["公正", "诚实信用"]⟩
theorem rule_aaa98b92eee5_22 (e : Evidence) :
    review check_aaa98b92eee5_22 e = .unmet ↔ gap check_aaa98b92eee5_22 e :=
  gap_iff check_aaa98b92eee5_22 e
example : tests check_aaa98b92eee5_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
