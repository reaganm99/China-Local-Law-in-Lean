import Std

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市村民自建房用作经营场所质量安全管理条例»

/- 原文
第六条　村民自建房用作经营场所的，房屋所有权人应当委托有资质的鉴定机构按照经营项目要求的房屋质量安全标准进行技术鉴定。
-/

/- 用作经营场所的村民自建房。所有权人须委托有资质的鉴定机构，依经营项目要求的房屋质量安全标准进行技术鉴定。 -/
def assessmentMeetsRequirements
    (ownerCommissioned qualified projectStandards assessed : Bool) : Bool :=
  ownerCommissioned && qualified && projectStandards && assessed

theorem unqualifiedAssessmentInsufficient (a b c : Bool) :
    assessmentMeetsRequirements a false b c = false := by
  cases a <;> rfl

example : assessmentMeetsRequirements true true true true = true := by decide
example : assessmentMeetsRequirements true true false true = false := by decide

/- 原文
第十条　村民自建房出租、出借他人用作经营场所时，房屋所有权人应当将房屋主体承重结构、使用年限和结构改造情况等事项，在房屋租赁、借用合同中注明，或者以其他书面方式告知经营者。
-/

/- 出租或出借村民自建房供他人经营时的告知。所有权人须就主体承重结构、使用年限、结构改造情况等事项，通过合同注明或其他书面方式告知经营者。模型列出明示三类事项，并以参数涵盖其他应告知事项。 -/
def writtenDisclosure
    (structureDisclosed age alterations otherRequiredDetails inContract otherWritten : Bool) : Bool :=
  structureDisclosed && age && alterations && otherRequiredDetails && (inContract || otherWritten)

theorem otherWrittenNoticeSuffices :
    writtenDisclosure true true true true false true = true := by decide

example : writtenDisclosure true true true true true false = true := by decide
example : writtenDisclosure true true false true true false = false := by decide
example : writtenDisclosure true true true true false false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市村民自建房用作经营场所质量安全管理条例»
