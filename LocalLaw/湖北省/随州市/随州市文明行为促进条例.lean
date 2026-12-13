import Std

/- 《随州市文明行为促进条例》
随州市人民代表大会常务委员会 · 索引公布日 2022-04-18，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
-/

namespace LocalLaw.«湖北省».«随州市».«随州市文明行为促进条例»

/- 原文
第三十三条　县级以上精神文明建设指导委员会办事机构应当会同有关部门及新闻媒体设立不文明行为曝光平台，对社会反响强烈、群众反映集中的不文明行为依法予以曝光，必要时向其本人和所在单位、村（社区）通报，但涉及国家秘密、商业秘密、个人隐私和未成年个人信息等法律规定不得曝光的信息除外。
-/

/- 曝光平台的信息保护例外。对社会反响强烈、群众反映集中的不文明行为依法予以曝光，但适用法定禁止曝光情形的信息除外。 -/
def disclosureCriteriaMet
    (strongPublicReaction concentratedReports disclosureProhibitedByLaw : Bool) : Bool :=
  strongPublicReaction && concentratedReports && !disclosureProhibitedByLaw

theorem protectedInformationExcludedFromDisclosure :
    disclosureCriteriaMet true true true = false := rfl

example : disclosureCriteriaMet true true false = true := rfl
example : disclosureCriteriaMet false true false = false := rfl
example : disclosureCriteriaMet true false false = false := rfl

end LocalLaw.«湖北省».«随州市».«随州市文明行为促进条例»
