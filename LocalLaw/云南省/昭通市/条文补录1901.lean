import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十二条（节选）　支持利用闲置企业厂房、办公用房、商业设施和其他社会资源，建设符合标准的养老服务设施。
政策表述与事项
-/
def check_0acd04453aeb_12 : Rule := ⟨"", [.support], .none, "利用闲置企业厂房、办公用房、商业设施和其他社会资源，建设符合标准的养老服务设施"⟩
theorem rule_0acd04453aeb_12 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_12 e cs = .matchesText ↔ applies check_0acd04453aeb_12 e cs :=
  matches_iff check_0acd04453aeb_12 e cs
example : tests check_0acd04453aeb_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第二十二条（节选）　鼓励和支持养老服务机构按照相关服务内容和标准，在失能老年人家中设置家庭养老床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_0acd04453aeb_22 : Rule := ⟨"", [.encourage, .support], .none, "养老服务机构按照相关服务内容和标准，在失能老年人家中设置家庭养老床位，提供规范化、专业化养老服务"⟩
theorem rule_0acd04453aeb_22 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_22 e cs = .matchesText ↔ applies check_0acd04453aeb_22 e cs :=
  matches_iff check_0acd04453aeb_22 e cs
example : tests check_0acd04453aeb_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第二十四条（节选）　鼓励和支持社会力量兴办养老机构，或者以委托管理、租赁经营等方式，承接运营政府投资兴办的养老机构。
政策表述与事项
-/
def check_0acd04453aeb_24 : Rule := ⟨"", [.encourage, .support], .none, "社会力量兴办养老机构，或者以委托管理、租赁经营等方式，承接运营政府投资兴办的养老机构"⟩
theorem rule_0acd04453aeb_24 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_24 e cs = .matchesText ↔ applies check_0acd04453aeb_24 e cs :=
  matches_iff check_0acd04453aeb_24 e cs
example : tests check_0acd04453aeb_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十四条（节选）　鼓励和支持养老机构与医疗机构开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、医疗巡诊、预约就医、双向转诊、急诊急救以及远程会诊等医疗服务绿色通道。
政策表述与事项
-/
def check_0acd04453aeb_34 : Rule := ⟨"", [.encourage, .support], .none, "养老机构与医疗机构开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、医疗巡诊、预约就医、双向转诊、急诊急救以及远程会诊等医疗服务绿色通道"⟩
theorem rule_0acd04453aeb_34 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_34 e cs = .matchesText ↔ applies check_0acd04453aeb_34 e cs :=
  matches_iff check_0acd04453aeb_34 e cs
example : tests check_0acd04453aeb_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十六条（节选）　鼓励和支持符合条件的医务人员，按照国家和省的有关规定，到养老机构内设的医疗机构多点执业。
政策表述与资格
-/
def check_0acd04453aeb_36 : Rule := ⟨"", [.encourage, .support], .qualification "符合条件的", "医务人员，按照国家和省的有关规定，到养老机构内设的医疗机构多点执业"⟩
theorem rule_0acd04453aeb_36 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_36 e cs = .matchesText ↔ applies check_0acd04453aeb_36 e cs :=
  matches_iff check_0acd04453aeb_36 e cs
example : tests check_0acd04453aeb_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十七条（节选）　鼓励和支持有条件的村通过法定程序，将集体经济收益按照一定比例用于解决本村老年人的养老服务需求。
政策表述与资格
-/
def check_0acd04453aeb_37 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "村通过法定程序，将集体经济收益按照一定比例用于解决本村老年人的养老服务需求"⟩
theorem rule_0acd04453aeb_37 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_37 e cs = .matchesText ↔ applies check_0acd04453aeb_37 e cs :=
  matches_iff check_0acd04453aeb_37 e cs
example : tests check_0acd04453aeb_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十八条（节选）　鼓励保险机构积极参与养老保障体系建设，开发和推广适老商业保险。
政策表述与事项
-/
def check_0acd04453aeb_38 : Rule := ⟨"", [.encourage], .none, "保险机构积极参与养老保障体系建设，开发和推广适老商业保险"⟩
theorem rule_0acd04453aeb_38 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_38 e cs = .matchesText ↔ applies check_0acd04453aeb_38 e cs :=
  matches_iff check_0acd04453aeb_38 e cs
example : tests check_0acd04453aeb_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十二条（节选）　鼓励养老服务机构引入专业社会工作者，或者与社会工作服务机构建立协作机制，为老年人提供精神慰藉、心理疏导、权益维护等专业服务。
政策表述与事项
-/
def check_0acd04453aeb_42 : Rule := ⟨"", [.encourage], .none, "养老服务机构引入专业社会工作者，或者与社会工作服务机构建立协作机制，为老年人提供精神慰藉、心理疏导、权益维护等专业服务"⟩
theorem rule_0acd04453aeb_42 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_42 e cs = .matchesText ↔ applies check_0acd04453aeb_42 e cs :=
  matches_iff check_0acd04453aeb_42 e cs
example : tests check_0acd04453aeb_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十五条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
政策表述与事项
-/
def check_0acd04453aeb_45 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住，承担照料责任"⟩
theorem rule_0acd04453aeb_45 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_45 e cs = .matchesText ↔ applies check_0acd04453aeb_45 e cs :=
  matches_iff check_0acd04453aeb_45 e cs
example : tests check_0acd04453aeb_45 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十六条（节选）　鼓励和支持社会力量依托本地自然生态、红色文化、民族文化等特色资源，发展避暑避寒、康养旅居、中医保健等地方特色品牌的养老服务。
政策表述与事项
-/
def check_0acd04453aeb_46 : Rule := ⟨"", [.encourage, .support], .none, "社会力量依托本地自然生态、红色文化、民族文化等特色资源，发展避暑避寒、康养旅居、中医保健等地方特色品牌的养老服务"⟩
theorem rule_0acd04453aeb_46 (e : Evidence) (cs : List Claim) :
    review check_0acd04453aeb_46 e cs = .matchesText ↔ applies check_0acd04453aeb_46 e cs :=
  matches_iff check_0acd04453aeb_46 e cs
example : tests check_0acd04453aeb_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
