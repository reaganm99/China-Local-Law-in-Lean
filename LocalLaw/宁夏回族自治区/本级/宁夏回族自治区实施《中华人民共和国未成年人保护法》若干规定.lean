import Std

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定»

/- 原文
第十二条　学校、幼儿园应当建立健全以主要负责人为第一责任人的未成年人保护工作制度，确定一名负责人分管未成年人保护工作，明确未成年人保护工作机构或者人员。
学校、幼儿园应当畅通家校沟通渠道，建立健全家庭教育指导制度，通过教师家访、学校开放日、家长接待日、召开家长会或者设立家长学校等形式，加强与未成年人的父母或者其他监护人的交流联系，及时反映和了解未成年人情况，共同做好未成年人教育和保护。
-/

/- 第一款保护工作制度。学校、幼儿园须建立主要负责人负首责的制度，确定一名分管负责人，明确机构或人员 -/
def protectionGovernanceCompliant (headResponsible : Bool) (leads : Nat)
    (officeAssigned staffAssigned : Bool) : Bool :=
  headResponsible && decide (leads = 1) && (officeAssigned || staffAssigned)

theorem designatedOfficeSuffices :
    protectionGovernanceCompliant true 1 true false = true := by decide

example : protectionGovernanceCompliant true 1 false true = true := by decide
example : protectionGovernanceCompliant true 2 true true = false := by decide
example : protectionGovernanceCompliant true 1 false false = false := by decide

/- 原文
第二十四条　任何组织或者个人不得违法披露未成年人的姓名、住所、照片、图像以及其他可能识别未成年人身份的信息。对于合法披露的信息可能产生负面影响的，应当采取技术处理，确保未成年人身份无法识别。
任何组织或者个人发布、转载、传播涉及未成年人的新闻报道等信息，应当客观、审慎、适度，不得虚构、夸大或者歪曲。
-/

/- 第一款身份信息披露。披露须合法，合法披露可能产生负面影响时须以技术处理确保身份无法识别 -/
def disclosureCompliant (lawful adverseImpact technicalTreatment unidentifiable : Bool) : Bool :=
  lawful && (!adverseImpact || (technicalTreatment && unidentifiable))

theorem lawfulAdverseDisclosureRequiresBoth (treated hidden : Bool) :
    disclosureCompliant true true treated hidden = (treated && hidden) := by rfl

example : disclosureCompliant true true true true = true := by decide
example : disclosureCompliant true true true false = false := by decide
example : disclosureCompliant false false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定»
