import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第六条（节选）　鼓励各类市场主体参与停车场投资建设、运营管理，推进停车服务专业化、市场化和规范化。
政策表述与事项
-/
def check_218ae6f58736_6 : Rule := ⟨"", [.encourage], .none, "各类市场主体参与停车场投资建设、运营管理，推进停车服务专业化、市场化和规范化"⟩
theorem rule_218ae6f58736_6 (e : Evidence) (cs : List Claim) :
    review check_218ae6f58736_6 e cs = .matchesText ↔ applies check_218ae6f58736_6 e cs :=
  matches_iff check_218ae6f58736_6 e cs
example : tests check_218ae6f58736_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第七条（节选）　鼓励和支持公共图书馆等全民阅读服务设施的管理单位，加强与高等院校、科研机构等单位的交流合作，推动各类阅读资源尤其是数字阅读资源的共建共享。
政策表述与事项
-/
def check_83cae6f57241_7 : Rule := ⟨"", [.encourage, .support], .none, "公共图书馆等全民阅读服务设施的管理单位，加强与高等院校、科研机构等单位的交流合作，推动各类阅读资源尤其是数字阅读资源的共建共享"⟩
theorem rule_83cae6f57241_7 (e : Evidence) (cs : List Claim) :
    review check_83cae6f57241_7 e cs = .matchesText ↔ applies check_83cae6f57241_7 e cs :=
  matches_iff check_83cae6f57241_7 e cs
example : tests check_83cae6f57241_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十一条（节选）　鼓励和支持在机场、车站、景区、养老机构、青少年活动中心、政务服务中心、银行、医院以及住宅小区等场所，设立书架、报刊栏、电子阅读屏、移动图书馆等自助阅读服务设施或者提供数字阅读服务，方便群众就近阅读。
政策表述与事项
-/
def check_83cae6f57241_11 : Rule := ⟨"", [.encourage, .support], .none, "在机场、车站、景区、养老机构、青少年活动中心、政务服务中心、银行、医院以及住宅小区等场所，设立书架、报刊栏、电子阅读屏、移动图书馆等自助阅读服务设施或者提供数字阅读服务，方便群众就近阅读"⟩
theorem rule_83cae6f57241_11 (e : Evidence) (cs : List Claim) :
    review check_83cae6f57241_11 e cs = .matchesText ↔ applies check_83cae6f57241_11 e cs :=
  matches_iff check_83cae6f57241_11 e cs
example : tests check_83cae6f57241_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十五条（节选）　鼓励具有阅读推广专业知识和实践经验的教育、文化、科技等行业从业人员，以及公务员、大学生、社会名人等加入阅读推广人队伍。
政策表述与事项
-/
def check_83cae6f57241_15 : Rule := ⟨"", [.encourage], .none, "具有阅读推广专业知识和实践经验的教育、文化、科技等行业从业人员，以及公务员、大学生、社会名人等加入阅读推广人队伍"⟩
theorem rule_83cae6f57241_15 (e : Evidence) (cs : List Claim) :
    review check_83cae6f57241_15 e cs = .matchesText ↔ applies check_83cae6f57241_15 e cs :=
  matches_iff check_83cae6f57241_15 e cs
example : tests check_83cae6f57241_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十七条（节选）　鼓励实体书店打造阅读空间，通过读书讲座、公益朗读、推荐优秀读物、培训阅读志愿者等途径，开展全民阅读推广服务活动。
政策表述与事项
-/
def check_83cae6f57241_17 : Rule := ⟨"", [.encourage], .none, "实体书店打造阅读空间，通过读书讲座、公益朗读、推荐优秀读物、培训阅读志愿者等途径，开展全民阅读推广服务活动"⟩
theorem rule_83cae6f57241_17 (e : Evidence) (cs : List Claim) :
    review check_83cae6f57241_17 e cs = .matchesText ↔ applies check_83cae6f57241_17 e cs :=
  matches_iff check_83cae6f57241_17 e cs
example : tests check_83cae6f57241_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织依法设立全民阅读公益基金，用于扶持公益性阅读组织、培育阅读推广人、开展阅读推广服务、帮助特殊和困难群体阅读等活动。
政策表述与事项
-/
def check_83cae6f57241_27 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法设立全民阅读公益基金，用于扶持公益性阅读组织、培育阅读推广人、开展阅读推广服务、帮助特殊和困难群体阅读等活动"⟩
theorem rule_83cae6f57241_27 (e : Evidence) (cs : List Claim) :
    review check_83cae6f57241_27 e cs = .matchesText ↔ applies check_83cae6f57241_27 e cs :=
  matches_iff check_83cae6f57241_27 e cs
example : tests check_83cae6f57241_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第九条（节选）　鼓励、支持、引导社会资本参与市容和环境卫生设施的建设和管理，推进市容管理服务市场化和社会化。
政策表述与事项
-/
def check_08d869833df1_9 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会资本参与市容和环境卫生设施的建设和管理，推进市容管理服务市场化和社会化"⟩
theorem rule_08d869833df1_9 (e : Evidence) (cs : List Claim) :
    review check_08d869833df1_9 e cs = .matchesText ↔ applies check_08d869833df1_9 e cs :=
  matches_iff check_08d869833df1_9 e cs
example : tests check_08d869833df1_9 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第七条（节选）　鼓励和支持传承传统美德，弘扬优良家风家训，发扬揭阳人民热情好客、重情重义、吃苦耐劳、开拓创新的优秀传统。
政策表述与事项
-/
def check_649e66a8f6c7_7 : Rule := ⟨"", [.encourage, .support], .none, "传承传统美德，弘扬优良家风家训，发扬揭阳人民热情好客、重情重义、吃苦耐劳、开拓创新的优秀传统"⟩
theorem rule_649e66a8f6c7_7 (e : Evidence) (cs : List Claim) :
    review check_649e66a8f6c7_7 e cs = .matchesText ↔ applies check_649e66a8f6c7_7 e cs :=
  matches_iff check_649e66a8f6c7_7 e cs
example : tests check_649e66a8f6c7_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
