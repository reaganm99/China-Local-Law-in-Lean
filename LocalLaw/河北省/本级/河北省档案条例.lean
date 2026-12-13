import Std

/- 《河北省档案条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
-/

namespace LocalLaw.«河北省».«本级».«河北省档案条例»

/- 原文
第十七条　直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：
（一）反映机关、团体组织沿革和主要职能活动的；
（二）反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的；
（三）反映基层群众性自治组织治理、服务活动的；
（四）反映本省各时期社会历史面貌和革命、建设、改革发展过程的；
（五）反映本省重大活动、重大事件、重要人物的；
（六）法律、行政法规规定应当归档的。
非国有企业、社会服务机构等单位依照前款第二项所列范围保存本单位相关档案材料。
-/

/- 第一款直接形成材料的归档范围。直接形成、对国家和社会具有保存价值、属于六项列举之一须同时成立 -/
def article17ArchiveScope (directlyCreated preservationValue
    organizationActivity stateInstitutionActivity grassrootsActivity
    provincialHistory majorProvincialRecord legallyRequired : Bool) : Bool :=
  directlyCreated && preservationValue &&
    (organizationActivity || stateInstitutionActivity || grassrootsActivity ||
      provincialHistory || majorProvincialRecord || legallyRequired)

theorem preservationValue_required_for_article17 (organization stateInstitution
    grassroots history major required : Bool) :
    article17ArchiveScope true false organization stateInstitution grassroots
      history major required = false := rfl

example : article17ArchiveScope true true false false true false false false = true := by
  decide

example : article17ArchiveScope false true false false true false false false = false := by
  decide

example : article17ArchiveScope true true false false false false false false = false := by
  decide

/- 原文
第四十七条　电子档案应当来源可靠、程序规范、要素合规。
电子档案与传统载体档案具有同等效力，可以以电子形式作为凭证使用。
-/

/- 电子档案质量要求。电子档案须同时满足来源可靠、程序规范、要素合规 -/
def article47Compliance (reliableSource regularProcedure conformingElements : Bool) : Bool :=
  reliableSource && regularProcedure && conformingElements

theorem article47Compliance_when_reliable_and_regular (elements : Bool) :
    article47Compliance true true elements = elements := rfl

example : article47Compliance true true true = true := by decide
example : article47Compliance true true false = false := by decide
example : article47Compliance true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省档案条例»
