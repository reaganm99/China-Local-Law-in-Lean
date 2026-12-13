import Std

/- 《上海市住宅物业管理规定》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
-/

namespace LocalLaw.«上海市».«本级».«上海市住宅物业管理规定»

/- 原文
第十七条　业主大会除履行《中华人民共和国民法典》、国务院《物业管理条例》规定的职责外，还可以决定业主委员会的工作经费、撤销业主小组不适当的决定。
-/

/- 全文。业主大会可决定业委会工作经费或撤销业主小组不当决定。 -/
def ownersMeetingAdditionalPower17 (ownersAssembly committeeOperatingCosts revokesImproperSubgroupDecision : Bool) : Bool := ownersAssembly && (committeeOperatingCosts || revokesImproperSubgroupDecision)
theorem ownersMeetingAdditionalPower17Positive : ownersMeetingAdditionalPower17 true false true = true := rfl
example : ownersMeetingAdditionalPower17 true false true = true := rfl
example : ownersMeetingAdditionalPower17 false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市住宅物业管理规定»
