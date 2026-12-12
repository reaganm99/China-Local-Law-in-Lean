import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十条（节选）　通信设施建设应当遵循统筹规划、优化配置、资源共享、破除垄断的原则，
并列原则核对
-/
def check_3afcb192b6e7_10 : Rule := ⟨.principles, "通信设施建设", "遵循", "统筹规划", ["优化配置", "资源共享", "破除垄断"]⟩
theorem rule_3afcb192b6e7_10 (e : Evidence) :
    review check_3afcb192b6e7_10 e = .unmet ↔ gap check_3afcb192b6e7_10 e :=
  gap_iff check_3afcb192b6e7_10 e
example : tests check_3afcb192b6e7_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十八条（节选）　开发区产业发展应当坚持创新引领、开放合作、绿色发展的原则，
并列原则核对
-/
def check_8dbf4e1cf7ea_28 : Rule := ⟨.principles, "开发区产业发展", "坚持", "创新引领", ["开放合作", "绿色发展"]⟩
theorem rule_8dbf4e1cf7ea_28 (e : Evidence) :
    review check_8dbf4e1cf7ea_28 e = .unmet ↔ gap check_8dbf4e1cf7ea_28 e :=
  gap_iff check_8dbf4e1cf7ea_28 e
example : tests check_8dbf4e1cf7ea_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
