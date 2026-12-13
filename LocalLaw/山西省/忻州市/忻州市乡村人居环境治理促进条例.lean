import Std

/- 《忻州市乡村人居环境治理促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2021-08-09，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市乡村人居环境治理促进条例»

/- 原文
第十二条　村民委员会应当召集村民会议，将下列事项纳入村规民约：
（一）村民自觉清理并保持自家庭院、门前屋后及周边街巷环境卫生的行为规范；
（二）生活垃圾、农业废弃物的处理和综合利用的行为规范；
（三）维护公共环境卫生、保护古树名木的行为规范；
（四）爱护乡村人居环境治理基础设施的行为规范；
（五）其他与农村人居环境治理有关需要纳入的事项。
-/

/- 村民会议及村规民约。村民委员会应召集村民会议并将条文列举事项纳入村规民约，其他相关事项在确有纳入需要时也须纳入 -/
def villageCovenantCompliant
    (meeting householdSanitation wasteTreatment publicSanitationAndTrees
     infrastructure otherSubjectsRequired otherSubjectsIncluded : Bool) : Bool :=
  meeting && householdSanitation && wasteTreatment && publicSanitationAndTrees &&
    infrastructure && (!otherSubjectsRequired || otherSubjectsIncluded)

theorem requiredAdditionalSubjectOmitted :
    villageCovenantCompliant true true true true true true false = false := by decide

example : villageCovenantCompliant true true true true true false false = true := by decide
example : villageCovenantCompliant false true true true true true true = false := by decide

/- 原文
第十七条　户外广告、牌匾、标牌外观应当图案清晰、完整美观、安全牢固，其设置及语言文字的使用，应当符合有关法律法规的规定。
-/

/- 户外广告牌匾标牌。外观须满足图案清晰、完整美观和安全牢固，设置和语言文字使用分别须符合法律法规 -/
def signCompliant
    (clearDesign intactAndPresentable secure lawfulPlacement lawfulLanguage : Bool) : Bool :=
  clearDesign && intactAndPresentable && secure && lawfulPlacement && lawfulLanguage

theorem noncompliantLanguageFails :
    signCompliant true true true true false = false := by decide

example : signCompliant true true true true true = true := by decide
example : signCompliant true true true false true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市乡村人居环境治理促进条例»
