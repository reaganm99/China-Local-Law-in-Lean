import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第八条（节选）　鼓励、支持开展地下管线科学技术研究和创新，推广应用新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平。
政策表述与事项
-/
def check_aff1c7d77bbf_8 : Rule := ⟨"", [.encourage, .support], .none, "开展地下管线科学技术研究和创新，推广应用新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平"⟩
theorem rule_aff1c7d77bbf_8 (e : Evidence) (cs : List Claim) :
    review check_aff1c7d77bbf_8 e cs = .matchesText ↔ applies check_aff1c7d77bbf_8 e cs :=
  matches_iff check_aff1c7d77bbf_8 e cs
example : tests check_aff1c7d77bbf_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十九条（节选）　鼓励和支持银行业金融机构积极发展碳酸钙产业供应链金融、科创金融和绿色金融，开发和创新适合碳酸钙产业发展的金融产品和服务。
政策表述与事项
-/
def check_611785c54e3e_19 : Rule := ⟨"", [.encourage, .support], .none, "银行业金融机构积极发展碳酸钙产业供应链金融、科创金融和绿色金融，开发和创新适合碳酸钙产业发展的金融产品和服务"⟩
theorem rule_611785c54e3e_19 (e : Evidence) (cs : List Claim) :
    review check_611785c54e3e_19 e cs = .matchesText ↔ applies check_611785c54e3e_19 e cs :=
  matches_iff check_611785c54e3e_19 e cs
example : tests check_611785c54e3e_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
