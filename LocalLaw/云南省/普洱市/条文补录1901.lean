import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十条（节选）　鼓励和支持引入社会资本，将农村特困人员供养机构通过改建、扩建等方式，建设成为区域性养老服务中心，向社会提供养老服务。
政策表述与事项
-/
def check_0e62bd00764a_20 : Rule := ⟨"", [.encourage, .support], .none, "引入社会资本，将农村特困人员供养机构通过改建、扩建等方式，建设成为区域性养老服务中心，向社会提供养老服务"⟩
theorem rule_0e62bd00764a_20 (e : Evidence) (cs : List Claim) :
    review check_0e62bd00764a_20 e cs = .matchesText ↔ applies check_0e62bd00764a_20 e cs :=
  matches_iff check_0e62bd00764a_20 e cs
example : tests check_0e62bd00764a_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十七条（节选）　鼓励和支持建立乡（镇）、街道医养机构，以基层医疗机构和康复护理机构为主体，联合养老服务中心，为老年人提供个性化、专业化医养服务。
政策表述与事项
-/
def check_0e62bd00764a_27 : Rule := ⟨"", [.encourage, .support], .none, "建立乡（镇）、街道医养机构，以基层医疗机构和康复护理机构为主体，联合养老服务中心，为老年人提供个性化、专业化医养服务"⟩
theorem rule_0e62bd00764a_27 (e : Evidence) (cs : List Claim) :
    review check_0e62bd00764a_27 e cs = .matchesText ↔ applies check_0e62bd00764a_27 e cs :=
  matches_iff check_0e62bd00764a_27 e cs
example : tests check_0e62bd00764a_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第八条（节选）　鼓励公民、法人和其他组织参加普洱茶节节庆活动，开展古茶树资源保护宣传、茶产品交易、茶文化交流和相关学术研讨活动。
政策表述与事项
-/
def check_c20b556d0919_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参加普洱茶节节庆活动，开展古茶树资源保护宣传、茶产品交易、茶文化交流和相关学术研讨活动"⟩
theorem rule_c20b556d0919_8 (e : Evidence) (cs : List Claim) :
    review check_c20b556d0919_8 e cs = .matchesText ↔ applies check_c20b556d0919_8 e cs :=
  matches_iff check_c20b556d0919_8 e cs
example : tests check_c20b556d0919_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十八条（节选）　鼓励和支持茶叶生产企业强化产业融合，打造古茶树产品品牌，争创各级各类名牌产品；
政策表述与事项
-/
def check_c20b556d0919_18 : Rule := ⟨"", [.encourage, .support], .none, "茶叶生产企业强化产业融合，打造古茶树产品品牌，争创各级各类名牌产品"⟩
theorem rule_c20b556d0919_18 (e : Evidence) (cs : List Claim) :
    review check_c20b556d0919_18 e cs = .matchesText ↔ applies check_c20b556d0919_18 e cs :=
  matches_iff check_c20b556d0919_18 e cs
example : tests check_c20b556d0919_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十三条（节选）　鼓励业主大会采用招投标方式，公开、公平、公正选聘物业服务人。
政策表述与事项
-/
def check_445492ab2ce7_23 : Rule := ⟨"", [.encourage], .none, "业主大会采用招投标方式，公开、公平、公正选聘物业服务人"⟩
theorem rule_445492ab2ce7_23 (e : Evidence) (cs : List Claim) :
    review check_445492ab2ce7_23 e cs = .matchesText ↔ applies check_445492ab2ce7_23 e cs :=
  matches_iff check_445492ab2ce7_23 e cs
example : tests check_445492ab2ce7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
