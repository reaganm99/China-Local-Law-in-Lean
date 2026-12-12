import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三条（节选）　房屋安全管理应当遵循限制拆改、防治结合、安全使用、权责统一的原则。
并列原则核对
-/
def check_2b4bde82e44b_3 : Rule := ⟨.principles, "房屋安全管理", "遵循", "限制拆改", ["防治结合", "安全使用", "权责统一"]⟩
theorem rule_2b4bde82e44b_3 (e : Evidence) :
    review check_2b4bde82e44b_3 e = .unmet ↔ gap check_2b4bde82e44b_3 e :=
  gap_iff check_2b4bde82e44b_3 e
example : tests check_2b4bde82e44b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十八条（节选）　城市排水应当遵循雨水污水分流、污水集中处理和保障防洪排涝的原则。
并列原则核对
-/
def check_0ecadfda04d0_38 : Rule := ⟨.principles, "城市排水", "遵循", "雨水污水分流", ["污水集中处理和保障防洪排涝"]⟩
theorem rule_0ecadfda04d0_38 (e : Evidence) :
    review check_0ecadfda04d0_38 e = .unmet ↔ gap check_0ecadfda04d0_38 e :=
  gap_iff check_0ecadfda04d0_38 e
example : tests check_0ecadfda04d0_38 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十条（节选）　旅游资源的开发、保护和利用，必须符合城市总体规划和旅游发展规划。
规划方案核对
-/
def check_ef06595ad1cd_20 : Rule := ⟨.planning, "旅游资源的开发、保护和利用，", "符合", "城市总体规划和旅游发展规划", []⟩
theorem rule_ef06595ad1cd_20 (e : Evidence) :
    review check_ef06595ad1cd_20 e = .unmet ↔ gap check_ef06595ad1cd_20 e :=
  gap_iff check_ef06595ad1cd_20 e
example : tests check_ef06595ad1cd_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三条（节选）　物业管理活动应当坚持业主自治、专业服务与政府监督的原则。
并列原则核对
-/
def check_eb7a7c354e0f_3 : Rule := ⟨.principles, "物业管理活动", "坚持", "业主自治", ["专业服务与政府监督"]⟩
theorem rule_eb7a7c354e0f_3 (e : Evidence) :
    review check_eb7a7c354e0f_3 e = .unmet ↔ gap check_eb7a7c354e0f_3 e :=
  gap_iff check_eb7a7c354e0f_3 e
example : tests check_eb7a7c354e0f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
