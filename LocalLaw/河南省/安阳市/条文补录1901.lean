import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十六条（节选）　鼓励社会资本依托卫河文化遗产资源，投资开发卫河旅游，创建旅游品牌。
政策表述与事项
-/
def check_47cf90c40795_36 : Rule := ⟨"", [.encourage], .none, "社会资本依托卫河文化遗产资源，投资开发卫河旅游，创建旅游品牌"⟩
theorem rule_47cf90c40795_36 (e : Evidence) (cs : List Claim) :
    review check_47cf90c40795_36 e cs = .matchesText ↔ applies check_47cf90c40795_36 e cs :=
  matches_iff check_47cf90c40795_36 e cs
example : tests check_47cf90c40795_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十条（节选）　支持有能力的城中村，统筹自身资源、综合利用土地，完善基础设施、优化公共服务，实现与城市整体的协调共同发展。
政策表述与事项
-/
def check_5c2b80da91fe_20 : Rule := ⟨"", [.support], .none, "有能力的城中村，统筹自身资源、综合利用土地，完善基础设施、优化公共服务，实现与城市整体的协调共同发展"⟩
theorem rule_5c2b80da91fe_20 (e : Evidence) (cs : List Claim) :
    review check_5c2b80da91fe_20 e cs = .matchesText ↔ applies check_5c2b80da91fe_20 e cs :=
  matches_iff check_5c2b80da91fe_20 e cs
example : tests check_5c2b80da91fe_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十一条（节选）　支持老旧住房自主更新，原拆原建。
政策表述与事项
-/
def check_5c2b80da91fe_21 : Rule := ⟨"", [.support], .none, "老旧住房自主更新，原拆原建"⟩
theorem rule_5c2b80da91fe_21 (e : Evidence) (cs : List Claim) :
    review check_5c2b80da91fe_21 e cs = .matchesText ↔ applies check_5c2b80da91fe_21 e cs :=
  matches_iff check_5c2b80da91fe_21 e cs
example : tests check_5c2b80da91fe_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第七条（节选）　鼓励单位和个人以投资、捐资、认建、认养等方式，参与城市园林绿化建设和养护。
政策表述与事项
-/
def check_8fc54c951ed8_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认建、认养等方式，参与城市园林绿化建设和养护"⟩
theorem rule_8fc54c951ed8_7 (e : Evidence) (cs : List Claim) :
    review check_8fc54c951ed8_7 e cs = .matchesText ↔ applies check_8fc54c951ed8_7 e cs :=
  matches_iff check_8fc54c951ed8_7 e cs
example : tests check_8fc54c951ed8_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第八条（节选）　鼓励和支持城市园林绿化的科学研究，促进园林绿化科技成果的转化，提高城市园林绿化的科学技术和艺术水平。
政策表述与事项
-/
def check_8fc54c951ed8_8 : Rule := ⟨"", [.encourage, .support], .none, "城市园林绿化的科学研究，促进园林绿化科技成果的转化，提高城市园林绿化的科学技术和艺术水平"⟩
theorem rule_8fc54c951ed8_8 (e : Evidence) (cs : List Claim) :
    review check_8fc54c951ed8_8 e cs = .matchesText ↔ applies check_8fc54c951ed8_8 e cs :=
  matches_iff check_8fc54c951ed8_8 e cs
example : tests check_8fc54c951ed8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第六条（节选）　倡导成年子女与老年父母共同生活或者就近居住，履行赡养义务、承担照料责任。
政策表述与事项
-/
def check_0f3e22b9d0dd_6 : Rule := ⟨"", [.advocate], .none, "成年子女与老年父母共同生活或者就近居住，履行赡养义务、承担照料责任"⟩
theorem rule_0f3e22b9d0dd_6 (e : Evidence) (cs : List Claim) :
    review check_0f3e22b9d0dd_6 e cs = .matchesText ↔ applies check_0f3e22b9d0dd_6 e cs :=
  matches_iff check_0f3e22b9d0dd_6 e cs
example : tests check_0f3e22b9d0dd_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十八条（节选）　支持养老服务机构和医养结合机构在有需求的老年人家中设置家庭养老床位，提供专业化、标准化、智慧化养老服务。
政策表述与事项
-/
def check_0f3e22b9d0dd_18 : Rule := ⟨"", [.support], .none, "养老服务机构和医养结合机构在有需求的老年人家中设置家庭养老床位，提供专业化、标准化、智慧化养老服务"⟩
theorem rule_0f3e22b9d0dd_18 (e : Evidence) (cs : List Claim) :
    review check_0f3e22b9d0dd_18 e cs = .matchesText ↔ applies check_0f3e22b9d0dd_18 e cs :=
  matches_iff check_0f3e22b9d0dd_18 e cs
example : tests check_0f3e22b9d0dd_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十二条（节选）　鼓励物业服务企业、家政服务企业等社会力量，通过内设养老服务部门、成立社区养老服务机构、与社区养老服务机构合作等方式为居家老年人提供专业照护、日间照料、康复护理、上门服务、关爱巡访、代购代缴等服务。
政策表述与事项
-/
def check_0f3e22b9d0dd_22 : Rule := ⟨"", [.encourage], .none, "物业服务企业、家政服务企业等社会力量，通过内设养老服务部门、成立社区养老服务机构、与社区养老服务机构合作等方式为居家老年人提供专业照护、日间照料、康复护理、上门服务、关爱巡访、代购代缴等服务"⟩
theorem rule_0f3e22b9d0dd_22 (e : Evidence) (cs : List Claim) :
    review check_0f3e22b9d0dd_22 e cs = .matchesText ↔ applies check_0f3e22b9d0dd_22 e cs :=
  matches_iff check_0f3e22b9d0dd_22 e cs
example : tests check_0f3e22b9d0dd_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十三条（节选）　鼓励和支持社会力量依托本市生态、旅游、地热等自然资源以及红旗渠、殷墟甲骨文等人文资源，开发旅居休闲、田园康养、中医保健、医疗康复、文化养老等地方特色品牌项目，满足老年人多样化养老服务需求。
政策表述与事项
-/
def check_0f3e22b9d0dd_23 : Rule := ⟨"", [.encourage, .support], .none, "社会力量依托本市生态、旅游、地热等自然资源以及红旗渠、殷墟甲骨文等人文资源，开发旅居休闲、田园康养、中医保健、医疗康复、文化养老等地方特色品牌项目，满足老年人多样化养老服务需求"⟩
theorem rule_0f3e22b9d0dd_23 (e : Evidence) (cs : List Claim) :
    review check_0f3e22b9d0dd_23 e cs = .matchesText ↔ applies check_0f3e22b9d0dd_23 e cs :=
  matches_iff check_0f3e22b9d0dd_23 e cs
example : tests check_0f3e22b9d0dd_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十八条（节选）　鼓励和支持普通高等学校、职业院校和具有资质的培训机构开设居家社区养老服务相关专业或者课程，在养老服务机构设立实习、实训基地，培养、培训养老服务相关专业人才。
政策表述与事项
-/
def check_0f3e22b9d0dd_28 : Rule := ⟨"", [.encourage, .support], .none, "普通高等学校、职业院校和具有资质的培训机构开设居家社区养老服务相关专业或者课程，在养老服务机构设立实习、实训基地，培养、培训养老服务相关专业人才"⟩
theorem rule_0f3e22b9d0dd_28 (e : Evidence) (cs : List Claim) :
    review check_0f3e22b9d0dd_28 e cs = .matchesText ↔ applies check_0f3e22b9d0dd_28 e cs :=
  matches_iff check_0f3e22b9d0dd_28 e cs
example : tests check_0f3e22b9d0dd_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
