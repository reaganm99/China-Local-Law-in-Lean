import Std

/- 《沈阳市志愿服务条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2023-10-29，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市志愿服务条例»

/- 原文
第十七条　志愿服务组织应当依法向社会招募志愿者，通过志愿服务信息平台或者其他方式向社会公告招募信息，公告的内容应当合法、真实、准确、完整，并告知志愿服务过程中可能发生的风险。
-/

/- 志愿服务组织面向社会招募时的公告途径、内容和风险告知。公告可经平台或其他方式，内容须合法、真实、准确、完整，并须告知可能发生的风险。依法招募的其他要求由外部事实输入。 -/
def recruitmentCompliant (lawfulRecruitment platform otherChannel lawful truthful accurate complete riskNotified : Bool) : Bool :=
  lawfulRecruitment && (platform || otherChannel) && lawful && truthful && accurate && complete && riskNotified

theorem recruitment_requires_risk_notice (r p o l t a c : Bool) :
    recruitmentCompliant r p o l t a c false = false := by
  simp [recruitmentCompliant]

example : recruitmentCompliant true false true true true true true true = true := by decide
example : recruitmentCompliant true true false true true false true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市志愿服务条例»
