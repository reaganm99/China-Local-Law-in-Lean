import Std

/- 《南宁市居家社区养老服务规定》
南宁市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市居家社区养老服务规定»

/- 原文
第三条　居家社区养老服务以家庭为基础、以社区为依托，以基本公共服务、市场化服务和公益互助服务为支撑，为居家老年人提供就近、便捷的高质量养老服务。
-/

/- 居家社区养老服务的组织基础、支撑及服务目标。将家庭基础、社区依托和三类服务支撑与为居家老年人提供就近便捷高质量服务的目标联合建模。三类支撑指整体服务体系的支撑。 -/
structure HomeCareFramework where
  familyFoundation : Bool
  communitySupport : Bool
  basicPublicServices : Bool
  marketServices : Bool
  publicInterestMutualAid : Bool
  servesOlderPeopleAtHome : Bool
  nearby : Bool
  convenient : Bool
  highQuality : Bool

def meetsHomeCareFramework (framework : HomeCareFramework) : Bool :=
  framework.familyFoundation && framework.communitySupport &&
    framework.basicPublicServices && framework.marketServices &&
    framework.publicInterestMutualAid && framework.servesOlderPeopleAtHome &&
    framework.nearby && framework.convenient && framework.highQuality

theorem homeCareFrameworkRequiresCommunitySupport (supported : Bool) :
    meetsHomeCareFramework ⟨true, supported, true, true, true, true, true, true, true⟩ =
      supported := by
  cases supported <;> rfl

example : meetsHomeCareFramework ⟨true, true, true, true, true, true, true, true, true⟩ =
    true := rfl
example : meetsHomeCareFramework ⟨true, true, true, true, false, true, true, true, true⟩ =
    false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市居家社区养老服务规定»
