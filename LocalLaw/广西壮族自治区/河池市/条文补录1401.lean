import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十六条（节选）　设置架空管线应当符合城市容貌标准。
标准规范核对
-/
def check_95c5dd905a4d_16 : Rule := ⟨.technical, "设置架空管线", "符合", "城市容貌标准", []⟩
theorem rule_95c5dd905a4d_16 (e : Evidence) :
    review check_95c5dd905a4d_16 e = .unmet ↔ gap check_95c5dd905a4d_16 e :=
  gap_iff check_95c5dd905a4d_16 e
example : tests check_95c5dd905a4d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十九条（节选）　城市道路和其他公共场地上设置的窨井盖应当符合城市容貌标准，
标准规范核对
-/
def check_95c5dd905a4d_19 : Rule := ⟨.technical, "城市道路和其他公共场地上设置的窨井盖", "符合", "城市容貌标准", []⟩
theorem rule_95c5dd905a4d_19 (e : Evidence) :
    review check_95c5dd905a4d_19 e = .unmet ↔ gap check_95c5dd905a4d_19 e :=
  gap_iff check_95c5dd905a4d_19 e
example : tests check_95c5dd905a4d_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十四条（节选）　开发利用天然泉水，应当遵循总量控制、优化利用、分层取水的原则，
并列原则核对
-/
def check_74554da5cc20_14 : Rule := ⟨.principles, "开发利用天然泉水，", "遵循", "总量控制", ["优化利用", "分层取水"]⟩
theorem rule_74554da5cc20_14 (e : Evidence) :
    review check_74554da5cc20_14 e = .unmet ↔ gap check_74554da5cc20_14 e :=
  gap_iff check_74554da5cc20_14 e
example : tests check_74554da5cc20_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
