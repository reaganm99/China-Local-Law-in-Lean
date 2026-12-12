import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十二条（节选）　鼓励市场主体主动向社会作出信用承诺，接受社会监督。
政策表述与事项
-/
def check_3d593e3ad18e_22 : Rule := ⟨"", [.encourage], .none, "市场主体主动向社会作出信用承诺，接受社会监督"⟩
theorem rule_3d593e3ad18e_22 (e : Evidence) (cs : List Claim) :
    review check_3d593e3ad18e_22 e cs = .matchesText ↔ applies check_3d593e3ad18e_22 e cs :=
  matches_iff check_3d593e3ad18e_22 e cs
example : tests check_3d593e3ad18e_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第八条（节选）　鼓励开展农村人居环境治理科学适用技术研究，推广、应用先进技术，提高治理水平。
政策表述与事项
-/
def check_e94d9ca5beb4_8 : Rule := ⟨"", [.encourage], .none, "开展农村人居环境治理科学适用技术研究，推广、应用先进技术，提高治理水平"⟩
theorem rule_e94d9ca5beb4_8 (e : Evidence) (cs : List Claim) :
    review check_e94d9ca5beb4_8 e cs = .matchesText ↔ applies check_e94d9ca5beb4_8 e cs :=
  matches_iff check_e94d9ca5beb4_8 e cs
example : tests check_e94d9ca5beb4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十六条（节选）　鼓励村（居）民培养文明健康生活方式，共建平等和睦的家庭关系和友爱互助的邻里关系。
政策表述与事项
-/
def check_e94d9ca5beb4_56 : Rule := ⟨"", [.encourage], .none, "村（居）民培养文明健康生活方式，共建平等和睦的家庭关系和友爱互助的邻里关系"⟩
theorem rule_e94d9ca5beb4_56 (e : Evidence) (cs : List Claim) :
    review check_e94d9ca5beb4_56 e cs = .matchesText ↔ applies check_e94d9ca5beb4_56 e cs :=
  matches_iff check_e94d9ca5beb4_56 e cs
example : tests check_e94d9ca5beb4_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十三条（节选）　鼓励集中式饮用水水源二级保护区和准保护区内的企业，以及运输危险品的船舶、车辆投保有关环境污染责任保险。
政策表述与事项
-/
def check_004236776583_43 : Rule := ⟨"", [.encourage], .none, "集中式饮用水水源二级保护区和准保护区内的企业，以及运输危险品的船舶、车辆投保有关环境污染责任保险"⟩
theorem rule_004236776583_43 (e : Evidence) (cs : List Claim) :
    review check_004236776583_43 e cs = .matchesText ↔ applies check_004236776583_43 e cs :=
  matches_iff check_004236776583_43 e cs
example : tests check_004236776583_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
